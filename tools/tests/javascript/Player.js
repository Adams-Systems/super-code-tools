class Player {
    constructor(firstName, lastName, email, age) {
        this.firstName = firstName
        this.lastName = lastName
        this.email = email
        this.age = age
    }

    getFullName() {
        return `${this.firstName} ${this.lastName}`
    }

    getFirstName() {
        return this.firstName
    }

    getLastName() {
        return this.lastName
    }

    getEmail() {
        return this.email
    }

    getAge() {
        return this.age
    }

    getObjectData() {
        return {
            firstName: this.getFirstName(),
            lastName: this.getLastName(),
            fullName: this.getFullName(),
            age: this.getAge(),
            email: this.getEmail(),
        }
    }
}

const player = new Player('Test', 'Test', 'test@test.com', 29)
console.log(player.getObjectData())
