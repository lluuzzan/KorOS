import Foundation

var isRunning = true

//MARK: openOS structure
struct OpenOS {
    static let version = "0.0.6"
    static let developer = "Vyacheslav Luzan"

    static var systemInfo: String { 
        "openOS v\(version) - Developer: \(developer)"
    }

    static func showInfo() {
        OpenOS.systemInfo
        print("Number Of Applications: \(applications.count)")
        print("Number Of Games: \(games.count)")

        return
    }
}

OpenOS.systemInfo

print("Please, enter your Name:")

//MARK: user class
class User { 
    var name: String
    var theme: Int

    init(name: String) {
        self.name = name
        self.theme = theme
    }

    func changeName() -> String {
        print("Enter new name:")
        self.name = readLine()!

        print("Name was changed")

        return name
    }

    func changeTheme() {
        print("Themes")
        print("1. Default")
        print("2. Fresh")
        print("3. Racing")
        print("4. Quiet")

        var themes = ["Default", "Fresh", "Racing", "Quiet"]

        print("Enter new index:")

        guard let input = readLine(),
        self.theme = Int(input) else {
            printError()
            continue
        }

        print("Theme was changed on: \(themes[theme - 1])")

        return
    }
}

class Admin: User {
    let accessLevel: String

    init(accessLevel: String, name: String) {
        self.accessLevel = accessLevel

        super.init(name: name) 
    }

    override func changeName() -> String {
        super.changeName()

        print("Admin name was changed")

        return name
    }

    override func changeTheme() {
        super.changeTheme()

        print("Admin theme was changed")

        return
    }
}

class Guest: User {
    let accessLevel: String

    init(accessLevel: String, name: String) {
        self.accessLevel = accessLevel 

        super.init(name: name)
    }

    override func changeTheme() {
        super.changeTheme()

        print("Guest theme was changed")

        return 
    }
}

let userName = String(readLine()!)
var password: Int? = nil
var admin = Admin(name: "Vyacheslav Luzan", theme: "Default", accessLevel: "Administrator")
var guest = Guest(name: "Guest", theme: "Default", accessLevel: "Guest")

if userName == "Vyacheslav Luzan" {
    password = 8452970

    print("Please, enter password:")

    guard let input = readLine(),
    let passwordEnter = Int(input) else {
        printError()
        continue
    }

    if password == 8452970 {
        print("User: \(admin.name) - \(admin.accessLevel)")
        print("Theme: \(admin.theme)")

        continue
    }
} else {
    print("User: \(guest.name) - \(guest.accessLevel)")
    print("Theme: \(guest.theme)")
}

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
    guard let input = readLine(),
    let choice = Int(input) else {
        printError()
        return 0
    }

    return choice
}

let result = numberHasChosen()

//MARK: main menu applications
func showApp() -> Int { 
    print("Applications")
    print("1. Calculator")
    print("2. Notes")
    print("3. Password Generator")
    print("4. Back")
    
    guard let input = readLine(),
    let choice = Int(input) else {
        printError()
        return 0
    }

    return choice
}

var applications = ["Calculator", "Notes", "Password Generator"]

func calculator() { 
    print("Calculator opened")

    var calculatorIsTrue = true

    struct Calculator {
        var firstNumber: Double
        var secondNumber: Double

        var sum: Double {
            firstNumber + secondNumber
        }
        var sub: Double {
            firstNumber - secondNumber
        }
        var mul: Double {
            firstNumber * secondNumber
        }
        var div: Double {
            firstNumber / secondNumber
        }
    }

    while calculatorIsTrue {
        print("Do you want to exit?")
        print("1. Yes")
        print("2. No")

        guard let input = readLine(),
        let exitChoice = Double(input) else {
            printError()
            continue
        }

        if exitChoice == 1 {
            calculatorIsTrue = false

            return
        } else if exitChoice == 2 {
            continue
        } else {
            printError()
            continue
        }

        print("Choose action:")
        print("1. Amount")
        print("2. Subtraction")
        print("3. Multiplication")
        print("4. Division")

        guard let input2 = readLine(),
        let choice = Double(input2) else {
            printError()
            continue
        }

        print("Enter first number and second number:")
        let calculator = Calculator(firstNumber: Double(readLine()!), secondNumber: Double(readLine()!))

        switch choice {
            case 1:
            print(calculator.sum)
            case 2:
            print(calculator.sub)
            case 3:
            print(calculator.mul)
            case 4:
            print(calculator.div)

            default:
            printError()
        } 
    } 
} 

func notes() { 
    print("Notes opened")

    var notesIsTrue = true
    var addNotes: [String] = []

    while notesIsTrue {
        print("Do you want to exit?")
        print("1. Yes")
        print("2. No")

        guard let input = readLine(),
        let exitChoice = Double(input) else {
            printError()
            continue
        }

        if exitChoice == 1 {
            calculatorIsTrue = false

            return
        } else if exitChoice == 2 {
            continue
        } else {
            printError()
            continue
        }

        guard let input2 = readLine(), 
        var newNotes = String(input2) else {
        printError()
        continue
        }

        addNotes.append(newNotes)
    }
}

func passwordGen() {
    print("Password Generator opened")

    var passwordIsTrue = true

    while passwordIsTrue {
        print("Do you want to exit?")
        print("1. Yes")
        print("2. No")

        guard let input = readLine(),
        let exitChoice = Double(input) else {
            printError()
            continue
        }

        if exitChoice == 1 {
            calculatorIsTrue = false

            return
        } else if exitChoice == 2 {
            continue
        } else {
            printError()
            continue
        }

        print("Choose the password length:")
        print("1. 4 characters")
        print("2. 5 characters")
        print("3. 6 characters")
        print("4. 7 characters")
        print("5. 8 characters")

        guard let input2 = readLine(), 
        let index = Int(input2) else {
            continue
        }

        switch index {
            case 1:
            let randomNumber = Int.random(in: 1000...9999)
            print(randomNumber)
            case 2:
            let randomNumber = Int.random(in: 10000...99999)
            print(randomNumber)
            case 3:
            let randomNumber = Int.random(in: 100000...999999)
            print(randomNumber)
            case 4:
            let randomNumber = Int.random(in: 1000000...9999999)
            print(randomNumber)
            case 5:
            let randomNumber = Int.random(in: 10000000...99999999)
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

    guard let input = readLine(),
    let choice = Int(input) else {
        printError()
        return 0
    }

    return choice
}

var games = ["Guess The Number", "Dice", "Rock Paper Scissors"]

func guessTheNum() { 
    print("Guess The Number opened")
    print("Choose level:")
    print("1. Easy (from 1 to 10)")
    print("2. Hard (from 1 to 20)")

    var easyWins = 0
    var hardWins = 0

    var guessTheNumIsTrue = true

    while guessTheNumIsTrue {
        print("Do you want to exit?")
        print("1. Yes")
        print("2. No")

        guard let input = readLine(),
        let exitChoice = Double(input) else {
            printError()
            continue
        }

        if exitChoice == 1 {
            calculatorIsTrue = false

            return
        } else if exitChoice == 2 {
            continue
        } else {
            printError()
            continue
        }

        print("Wins: \(easyWins + hardWins)")

        guard let input2 = readLine(), 
        let level = Int(input2) else {
            printError()
            continue
        }
        
        switch level {
            case 1:
            let randomNumber = Int.random(in: 1...10)

            print("The number was guessed. Choose your number:")
            guard let input3 = readLine(), 
            let userNumber = Int(input3) else {
                printError()
                continue
            }

            if userNumber >= 1 && userNumber <= 10 {
                if userNumber == randomNumber {
                    print("You have guessed the number!")

                    easyWins += 1

                    print("Easy wins: \(easyWins)")
                } else {
                    print("Oops! Try again")
                }
            } else {
                printError()
                continue
            }
            case 2:
            let randomNumber = Int.random(in: 1...20)

            print("The number was guessed. Choose your number:")
            guard let input3 = readLine(), 
            let userNumber = Int(input3) else {
                printError()
                continue
            }

            if userNumber >= 1 && userNumber <= 20 {
                if userNumber == randomNumber {
                    print("You have guessed the number!")

                    hardWins += 1

                    print("Hard wins: \(hardWins)")
                } else {
                    print("Oops! Try again")
                }
            } else {
                printError()
                continue
            }

            default:
            printError()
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

        guard let input = readLine(), 
        let numberType = Int(input) else {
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

        guard let input = readLine(), 
        let itemNumber = Int(input) else {
            printError()
            continue
        }

        print("Bot item: \(rockPaperScissors[aiItem - 1])")
        print("Your item: \(rockPaperScissors[itemNumber - 1])")

        let aiNum = aiItem
        let userNum = itemNumber

        let choice = (aiNum, userNum)

        switch choice { 
            case (1, 2):
            print("You win!")

            wins += 1
            case (1, 3):
            print("You lost...")
            case (2, 1):
            print("You lost...")
            case (2, 3):
            print("You win!")

            wins += 1
            case (3, 1):
            print("You win!")

            wins += 1
            case (3, 2):
            print("You lost...")
            
            default:
            if aiNum = userNum {
                print("Draw")
            } else if userNum == 4 {
                rockPaperScissors = false

                return
            } else {
                printError()
                continue
            }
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

    guard let input = readLine(),
    let choice = Int(input) else {
        printError()
        return 0
    }

    return choice
}

func resetDataButton() { 
    print("Are you sure?")
    print("1. Yes")
    print("2. No")

    let resetDataArray = [true, false]
    
    let index = Int(readLine()!)
    
    if resetDataArray[index - 1] = true {
        print("The data was reset")
    } else if resetDataArray[index - 1] = false {
        print("You have moved to the main menu")
    } else {
        printError()
    }

    return
}

let resultSettings = showSettings()

//MARK: main menu shutdown button
func activateShutdownButton() { 
    print("Are you sure?")
    print("1. Yes")
    print("2. No")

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

        return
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
            if userName == "Vyacheslav Luzan" {
                admin.changeName()
                continue
            } else {
                guest.changeName()
                continue
            }
            case 2:
            if userName == "Vyacheslav Luzan" {
                admin.changeTheme()
                continue
            } else {
                guest.changeTheme()
                continue
            }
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