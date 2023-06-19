import { User } from './User'

export type UserType = {
    firstname: string
    lastname: string
    email: string
    age: number
}

export type ProfileType = {
    user: User
    subscriptions: Array<string>
}
