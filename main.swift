import Foundation

print("KorOS v0.0.3")

print("Please, enter your Name:")

var userName = String(readLine()!) 

print("User: \(userName)")

print("Login completed successfully")

var isRunning = true

func mainMenu() {
    print("1. Applications")
    print("2. Games")
    print("3. Settings")
    print("4. Information")
    print("5. Shutdown")
}

mainMenu()

print("Choose an action:")

var menuArray = [
    "Applications", 
    "Games",
    "Settings", 
    "Information",
    "Shutdown"
]

var inApp = [
    "Calculator",
    "Notes",
    "Password Generator",
]

var inGames = [
    "Guess The Number",
    "Dice",
    "Rock Paper Scissors",
]

var inSettings = [
    "Change Username", 
    "Change Theme",
    "Reset Data",
]

func numberHasChosen() -> Int {
    if var choice = Int(readLine()!) {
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
    
    if let choice = Int(readLine()!) {
        while choice == 4 {
            return 
        }
    }
}

let resultApp = showApp()

func calculator() {
    print("Calculator opened")
}

func notes() {
    print("Notes opened")
}

func passwordGen() {
    print("Password Generator opened")
}

func showGames() -> Int {
    print("Games")
    print("1. Guess The Number")
    print("2. Dice")
    print("3. Rock Paper Scissors")
    print("4. Back")

    if let choice = Int(readLine()!) {
        while choice == 4 {
            return 
        }
    }
}

let resultGames = showGames()

func guessTheNum() {
    print("Guess The Number opened")
}

func dice() {
    print("Dice opened")
}

func rockPaperScissors() {
    print("Rock Paper Scissors opened")
}

func showSettings() -> Int {
    print("Settings")
    print("1. Change Username")
    print("2. Change Theme")
    print("3. Reset Data")
    print("4. Back")

    if let choice = Int(readLine()!) {
        while choice == 4 {
            return 
        }
    }
}

let resultSettings = showSettings()

func changeUser() {
    print("Enter new name:")

    userName = String(readLine()!)

    print("Name was changed")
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

    let index = Int(readLine()!)

    print("Theme was changed on: \(themes[index])")
}

func resetDataButton() {
    print("Data was reset")
}

func showInfo() {
    let developerName = String(readLine()!) 

    print("KorOS")
    print("Version: 0.0.3")
    print("Developer: \(developerName)")
    print("Number Of Games: \(inGames.count)")
    print("Number Of Applications: \(inApp.count)")
}

func activateShutdownButton() {
    print("System Shutdown...")

    isRunning = false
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
        print("Unknown command!") 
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
        print("Unknown command!")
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
    }
    case 4: 
    showInfo()
    case 5:
    activateShutdownButton()

    default:
    print("Unknown command!")
    }
}