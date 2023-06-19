import { UserType } from './Types'

export interface UserInterface {
    user: UserType
    getFullName(): string
    getObjectData(): UserType
}
