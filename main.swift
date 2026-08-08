import Foundation

var isRunning = true

print("openOS v0.0.4 Updated")

print("Please, enter your Name:")

struct User {
    var name: String
    var theme: Int

    init(name: String, theme: Int) {
        self.name = name
        self.theme = theme
    }

    mutating func changeName(_ name: String) -> String {
        print("Enter new name:")
        self.name = readLine()!

        return name
    }

    mutating func changeTheme(_ theme: Int) -> Int {
        print("Enter new index:")
        self.theme = readLine()!

        return theme
    }
}

var user = User(name: changeName(), theme: changeTheme())
let userName = String(readLine()!)

print("User: \(userName)")

print("Login completed successfully")

func printError() {
    print("Unknown command!")
}

func mainMenu() {
    print("1. Applications")
    print("2. Games")
    print("3. Settings")
    print("4. Information")
    print("5. Shutdown")

    var mainMenuArray = [
    "Applications", 
    "Games",
    "Settings", 
    "Information",
    "Shutdown"
    ]
}

mainMenu()

print("Choose an action:")

func numberHasChosen() -> Int {
    if let choice = Int(readLine()!) {
    return choice
    }

    return 0
}

let result = numberHasChosen()

func showApp() -> Int {
    print("Applications")
    print("1. Calculator")
    print("2. Notes")
    print("3. Password Generator")
    print("4. Back")

    var inApp = [
    "Calculator",
    "Notes",
    "Password Generator",
    ]
    
    if let choice = Int(readLine()!) {
        while choice == 4 {
            return choice
        }
    }

    return 0
}

func calculator() {
    print("Calculator opened")

    return
}

func notes() {
    print("Notes opened")

    return
}

func passwordGen() {
    print("Password Generator opened")

    var passwordIsTrue = true

    print("Choose the password length:")
    print("1. 4 characters")
    print("2. 5 characters")
    print("3. 6 characters")
    print("4. 7 characters")
    print("5. 8 characters")
    print("6. Back to the main menu")

    while passwordIsTrue {
        guard let index = Int(readLine()!) else {
            continue
        }

        var randomNumber: Int? = nil

        switch index {
            case 1:
            randomNumber = Int.random(in: 1000...9999)
            print(randomNumber)
            case 2:
            randomNumber = Int.random(in: 10000...99999)
            print(randomNumber)
            case 3:
            randomNumber = Int.random(in: 100000...999999)
            print(randomNumber)
            case 4:
            randomNumber = Int.random(in: 1000000...9999999)
            print(randomNumber)
            case 5:
            randomNumber = Int.random(in: 10000000...99999999)
            print(randomNumber)
            case 6:
            passwordIsTrue = false
        
            return

            default:
            printError()
        }
    }
}


let resultApp = showApp()

func showGames() -> Int {
    print("Games")
    print("1. Guess The Number")
    print("2. Dice")
    print("3. Rock Paper Scissors")
    print("4. Back")

    var inGames = [
    "Guess The Number",
    "Dice",
    "Rock Paper Scissors",
    ]

    if let choice = Int(readLine()!) {
        while choice == 4 {
            return choice
        }
    }

    return 0
}

func guessTheNum() {
    print("Guess The Number opened")
    print("All the time you guess the number in the range from 1 to 10")
    print("To exit type 20")

    var wins = 0

    var guessTheNumIsTrue = true

    while guessTheNumIsTrue {
        print("Wins: \(wins)")

        let randomNumber = Int.random(in: 1...10)

        print("The number was guessed. Choose your number:")
        guard let userNumber = Int(readLine()!) else {
            printError()
            continue
        }

        if userNumber >= 1 && userNumber <= 10 {
            if userNumber == randomNumber {
                print("You have guessed the number!")

                wins += 1

                print("Wins: \(wins)")
            } else {
                print("Oops! Try again")
            }
        } else if (userNumber < 1 && userNumber > 10) && userNumber != 20 {
            printError()
        } else if userNumber == 20 {
            guessTheNumIsTrue = false

            return
        }
    }
}

func dice() {
    print("Dice opened")

    var diceIsTrue = true

    while diceIsTrue {
       print("Choose dice type:")
       print("1. D6 (1-6)")
       print("2. D12 (1-12)")
       print("3. D20 (1-20)")
       print("4. Exit")

        guard let numberType = Int(readLine()!) else {
           printError()
           continue
        }

        switch numberType {
            case 1:
            let diceRandom = Int.random(in: 1...6)
            print("Rolling...")
            print("You rolled: \(diceRandom)")
            
            case 2: 
            let diceRandom = Int.random(in: 1...12)
            print("Rolling...")
            print("You rolled: \(diceRandom)")
            
            case 3:
            let diceRandom = Int.random(in: 1...20)
            print("Rolling...")
            print("You rolled: \(diceRandom)")

            case 4: 
            diceIstrue = false

            return

            default:
            printError()
        }
    }
}

func rockPaperScissors() {
    print("Rock Paper Scissors opened")

    var wins = 0

    var rockPaperIsTrue = true

    while rockPaperIsTrue {
        print("Choose your item:")
        print("1. Rock")
        print("2. Paper")
        print("3. Scissors")
        print("4. Exit")

        var rockPaperScissors = [
            "Rock", 
            "Paper",
            "Scissors"
        ]

        let aiItem = Int.random(in: 1...3)

        guard let itemNumber = Int(readLine()!) else {
            printError()
            continue
        }

        print("Bot item: \(rockPaperScissors[aiItem - 1])")
        print("Your item: \(rockPaperScissors[itemNumber - 1])")

        let aiNum = aiItem
        let userNum = itemNumber

        let tuple = (aiNum, userNum)
        
        if tuple == (1, 2) {
            print("You win!")

            wins += 1
        } else if tuple == (1, 3) {
            print("You lost...")
        } else if tuple == (2, 1) {
            print("You lost...")
        } else if tuple == (2, 3) {
            print("You win!")

            wins += 1
        } else if tuple == (3, 1) {
            print("You win!")

            wins += 1
        } else if tuple == (3, 2) {
            print("You lost...")
        } else if aiNum == userNum {
            print("Draw")
        } else if userNum == 4 {
            rockPaperIsTrue = false

            return
        } else {
            printError()
        }
    }
}

let resultGames = showGames()

func showSettings() -> Int {
    print("Settings")
    print("1. Change Username")
    print("2. Change Theme")
    print("3. Reset Data")
    print("4. Back")

    var inSettings = [
    "Change Username", 
    "Change Theme",
    "Reset Data",
    ]

    if let choice = Int(readLine()!) {
        while choice == 4 {
            return choice
        }
    }

    return 0
}

func changeUser() {
    user.changeName()

    print("Name was changed")

    return
}

func changeTheme() {
    let themes = [
        "Standart",
        "Fresh",
        "Racing",
        "Quiet"
    ]

    print("Themes")
    print("1. Standart")
    print("2. Fresh")
    print("3. Racing")
    print("4. Quiet")

    user.changeTheme()

    print("Theme was changed on: \(themes[user.changeTheme - 1])")

    return
}

func resetDataButton() {
    print("Are you sure?")
    print("1. Yes / 2. No")

    let resetDataArray = [
        "Yes",
        "No"
    ]
    
    let index = Int(readLine()!)
    
    if resetDataArray[index - 1] = "Yes" {
        print("The data was reset")
    } else {
        print("You have moved to the main menu")

        return
    }
}

let resultSettings = showSettings()

func showInfo() {
    print("openOS")
    print("Version: 0.0.4 Updated")
    print("Developer: Vyacheslav Luzan")
    print("Number Of Games: \(inGames.count)")
    print("Number Of Applications: \(inApp.count)")

    return
}

func activateShutdownButton() {
    print("Are you sure?")
    print("1. Yes / 2. No")

    let shutdownArray = [
        "Yes",
        "No"
    ]
    
    let index = Int(readLine()!)
    
    if shutdownArray[index - 1] = "Yes" {
        print("System Shutdown...")

        isRunning = false
    } else {
        print("You have moved to the main menu")

        return
    }
}

while isRunning {
    mainMenu()
    print("Choose an action:")

    let result = numberHasChosen()
    
    switch result {
        case 1:
        showApp()
    
        switch resultApp {
            case 1:
            calculator()
            case 2:
            notes()
            case 3:
            passwordGen()

            default:
            printError()
        }
        case 2:
        showGames()

        switch resultGames {
            case 1:
            guessTheNum()
            case 2:
            dice()
            case 3:
            rockPaperScissors()

            default:
            printError()
        }
        case 3:
        showSettings()

        switch resultSettings {
            case 1:
            changeUser()
            case 2:
            changeTheme()
            case 3: 
            resetDataButton()
        
            default: 
            printError()
        }
        case 4: 
        showInfo()
        case 5:
        activateShutdownButton()

        default:
        printError()
    }
}
