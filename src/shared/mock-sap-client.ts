import cds from '@sap/cds'
import type {
  MockDependency,
  MockObject,
  MockUsage,
  ObjectVersion,
  SapSystemClient
} from './sap-system-client'

const model = 'assessment.mock'

export class MockSapClient implements SapSystemClient {
  async listObjects(packageName?: string): Promise<MockObject[]> {
    const { MockObject } = cds.entities(model)
    let query = cds.ql.SELECT.from(MockObject)
    if (packageName !== undefined) {
      query = query.where({ packageName })
    }
    return cds.db.run(query)
  }

  async getSource(objectName: string): Promise<ObjectVersion> {
    const { MockObject, ObjectVersion } = cds.entities(model)
    const object = await cds.db.run(
      cds.ql.SELECT.one.from(MockObject).where({ name: objectName })
    )
    if (!object) {
      throw new Error(`Mock object not found: ${objectName}`)
    }

    const version = await cds.db.run(
      cds.ql.SELECT.one.from(ObjectVersion).where({
        objectName,
        versionNo: object.currentVersion
      })
    )
    if (!version) {
      throw new Error(`Current source version not found for: ${objectName}`)
    }
    return version
  }

  async getUsage(objectName: string): Promise<MockUsage | undefined> {
    const { MockUsage } = cds.entities(model)
    return cds.db.run(
      cds.ql.SELECT.one.from(MockUsage).where({ objectName })
    )
  }

  async getDependencies(objectName: string): Promise<MockDependency[]> {
    const { MockDependency } = cds.entities(model)
    return cds.db.run(
      cds.ql.SELECT.from(MockDependency).where({ objectName })
    )
  }
}
