const cds = require('@sap/cds')
const { gradeObject } = require('./clean-core-levels')

function calculateObjectGrade(findings) {
  const rows = Array.isArray(findings) ? findings : []
  const cleanCoreGrade = gradeObject(rows)
  const overallStatus = rows.length === 0
    ? 'Clean'
    : rows.some(finding => finding.severity === 'HIGH')
      ? 'Critical'
      : 'Needs work'

  return {
    cleanCoreLevel: cleanCoreGrade.level,
    cleanCoreCrit: cleanCoreGrade.crit,
    overallStatus,
    overallCrit: overallStatus === 'Clean' ? 3 : overallStatus === 'Critical' ? 1 : 2
  }
}

async function recalcObjectGrade(objectName, db) {
  if (typeof objectName !== 'string' || !objectName) {
    throw new TypeError('objectName must be a non-empty string')
  }
  const connection = db || await cds.connect.to('db')
  const { Finding, MockObject } = cds.entities('assessment.mock')
  const findings = await connection.run(
    cds.ql.SELECT.from(Finding)
      .columns('category', 'rule', 'severity')
      .where({ object_name: objectName })
  )
  const grade = calculateObjectGrade(findings)

  await persistObjectGrade(connection, MockObject, objectName, grade)
  return grade
}

async function persistObjectGrade(connection, MockObject, objectName, grade) {
  await connection.run(
    cds.ql.UPDATE(MockObject).where({ name: objectName }).with(grade)
  )
}

async function recalcAllObjectGrades(db) {
  const connection = db || await cds.connect.to('db')
  const { Finding, MockObject } = cds.entities('assessment.mock')
  const objects = await connection.run(
    cds.ql.SELECT.from(MockObject).columns('name')
  )
  if (!objects.length) return

  const names = objects.map(object => object.name)
  const findingsByObject = new Map(names.map(name => [name, []]))
  for (let offset = 0; offset < names.length; offset += 500) {
    const findings = await connection.run(
      cds.ql.SELECT.from(Finding)
        .columns('object_name', 'category', 'rule', 'severity')
        .where({ object_name: { in: names.slice(offset, offset + 500) } })
    )
    for (const finding of findings) {
      findingsByObject.get(finding.object_name)?.push(finding)
    }
  }

  for (const { name } of objects) {
    const grade = calculateObjectGrade(findingsByObject.get(name))
    await persistObjectGrade(connection, MockObject, name, grade)
  }
}

module.exports = {
  calculateObjectGrade,
  recalcAllObjectGrades,
  recalcObjectGrade
}
