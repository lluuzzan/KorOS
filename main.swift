import Foundation

var isRunning = true

//MARK: openOS structure
struct OpenOS {
    static let version = "0.0.4 Updated (v2)"
    static let developer = "Vyacheslav Luzan"

    static func versionOS() {
        print("openOS v\(version)")
    }

    static func developerOS() {
        print("Developer: \(developer)")
    }

    static func showInfo() {
        OpenOS.versionOS()
        OpenOS.developerOS()
        print("Number Of Applications: \(applications.count)")
        print("Number Of Games: \(games.count)")

        return
    }
}

OpenOS.versionOS()
OpenOS.developerOS()

print("Please, enter your Name:")

//MARK: user structure
struct User {
    var name: String
    static var theme: Int

    init(name: String, theme: Int) {
        self.name = name
        self.theme = 0
    }

    mutating func changeName() -> String {
        print("Enter new name:")
        self.name = readLine()!

        print("Name was changed")

        return name
    }

    static func changeTheme() {
        print("Themes")
        print("1. Default")
        print("2. Fresh")
        print("3. Racing")
        print("4. Quiet")

        var themes = ["Default", "Fresh", "Racing", "Quiet"]

        print("Enter new index:")
        User.theme = readLine()!

        print("Theme was changed on: \(themes[User.theme - 1])")

        return
    }
}

let userName = String(readLine()!)
let themeDefault = "Default"
var user = User(name: userName)

print("User: \(userName)")
print("Theme: \(themeDefault)")

print("Login completed successfully")

func printError() {
    print("Unknown command!")
}

//MARK: main menu
func mainMenu() {
    print("1. Applications")
    print("2. Games")
    print("3. Settings")
    print("4. Information")
    print("5. Shutdown")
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

//MARK: main menu applications
func showApp() -> Int {
    print("Applications")
    print("1. Calculator")
    print("2. Notes")
    print("3. Password Generator")
    print("4. Back")
    
    if let choice = Int(readLine()!) {
        while choice == 4 {
            return choice
        }
    }

    return 0
}

var applications = ["Calculator", "Notes", "Password Generator"]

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

//MARK: main menu games
func showGames() -> Int {
    print("Games")
    print("1. Guess The Number")
    print("2. Dice")
    print("3. Rock Paper Scissors")
    print("4. Back")

    if let choice = Int(readLine()!) {
        while choice == 4 {
            return choice
        }
    }

    return 0
}

var games = ["Guess The Number", "Dice", "Rock Paper Scissors"]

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

        var rockPaperScissors = ["Rock", "Paper", "Scisssors"]

        let aiItem = Int.random(in: 1...3)

        guard let itemNumber = Int(readLine()!) else {
            printError()
            continue
        }

        print("Bot item: \(rockPaperScissors[aiItem - 1])")
        print("Your item: \(rockPaperScissors[itemNumber - 1])")

        let aiNum = aiItem
        let userNum = itemNumber

        let choice = (aiNum, userNum)
        
        if choice == (1, 2) {
            print("You win!")

            wins += 1
        } else if choice == (1, 3) {
            print("You lost...")
        } else if choice == (2, 1) {
            print("You lost...")
        } else if choice == (2, 3) {
            print("You win!")

            wins += 1
        } else if choice == (3, 1) {
            print("You win!")

            wins += 1
        } else if choice == (3, 2) {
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

//MARK: main menu settings
func showSettings() -> Int {
    print("Settings")
    print("1. Change Username")
    print("2. Change Theme")
    print("3. Reset Data")
    print("4. Back")

    if let choice = Int(readLine()!) {
        while choice == 4 {
            return choice
        }
    }

    return 0
}

func resetDataButton() {
    print("Are you sure?")
    print("1. Yes / 2. No")

    let resetDataArray = [true, false]
    
    let index = Int(readLine()!)
    
    if resetDataArray[index - 1] = true {
        print("The data was reset")
    } else if resetDataArray[index - 1] = false {
        print("You have moved to the main menu")

        return
    } else {
        printError()
    }
}

let resultSettings = showSettings()

//MARK: main menu shutdown button
func activateShutdownButton() {
    print("Are you sure?")
    print("1. Yes / 2. No")

    let shutdownArray = [true, false]
    
    let index = Int(readLine()!)
    
    if shutdownArray[index - 1] = true {
        print("System Shutdown...")

        isRunning = false
    } else if shutdownArray[index - 1] = false {
        print("You have moved to the main menu")

        return
    } else {
        printError()
    }
}

//MARK: main menu loop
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
            user.changeName()
            case 2:
            User.changeTheme()
            case 3: 
            resetDataButton()
        
            default: 
            printError()
        }
        case 4: 
        OpenOS.showInfo()
        case 5:
        activateShutdownButton()

        default:
        printError()
    }
}