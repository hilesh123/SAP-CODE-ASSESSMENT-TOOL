export interface MockObject {
  name: string
  objectType: string
  packageName: string
  currentVersion: number
}

export interface ObjectVersion {
  objectName: string
  versionNo: number
  source: string
  sourceHash: string
  changedBy: string
  reason: string
  createdAt: string
}

export interface MockUsage {
  objectName: string
  runs90d: number
  lastUsed: string | null
}

export interface MockDependency {
  objectName: string
  dependsOn: string
  dependencyType: string
}

export interface SapSystemClient {
  listObjects(packageName?: string): Promise<MockObject[]>
  getSource(objectName: string): Promise<ObjectVersion>
  getUsage(objectName: string): Promise<MockUsage | undefined>
  getDependencies(objectName: string): Promise<MockDependency[]>
}
