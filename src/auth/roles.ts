export const demoRoles = ['Developer', 'Admin'] as const

export type DemoRole = (typeof demoRoles)[number]
