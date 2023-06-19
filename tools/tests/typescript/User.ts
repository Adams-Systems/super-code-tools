import { UserType } from './Types'
import { UserInterface } from './UserInterface'

export class User implements UserInterface {
    user: UserType

    constructor(user: UserType) {
        this.user = user
    }

    getFullName(): string {
        return `${this.user.firstname} ${this.user.lastname}`
    }

    getObjectData(): UserType {
        return {
            firstname: this.user.firstname,
            lastname: this.user.lastname,
            age: this.user.age,
            email: this.user.email,
        }
    }
}
