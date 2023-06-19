import { ProfileType, UserType } from './Types'
import { User } from './User'

export class MyPLayer {
    user: User

    constructor(parameters: UserType) {
        this.user = new User(parameters)
    }

    getProfile(): ProfileType {
        return {
            user: this.user,
            subscriptions: ['sub_a', 'sub_b', 'sub_c'],
        }
    }
}
