const cds = require('@sap/cds')
const seedMockData = require('./srv/shared/seed-mock-data')
const registerHealthEndpoint = require('./srv/shared/health-endpoint')

cds.on('bootstrap', registerHealthEndpoint)

cds.on('served', async () => {
  await seedMockData()
})

module.exports = cds.server
