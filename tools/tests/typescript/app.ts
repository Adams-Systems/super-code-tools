import { MyPLayer } from './MyPlayer'

const userData = {
    firstname: 'Test',
    lastname: 'Test',
    age: 19,
    email: 'test@test.com',
}

const myPlayer = new MyPLayer(userData)

console.log(myPlayer.getProfile())
