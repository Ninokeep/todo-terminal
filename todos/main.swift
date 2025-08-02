//
//  main.swift
//  todos
//
//  Created by Fababy on 29/07/2025.
//

import Foundation

var todos: [Todo] = []
print("Select a command ...")

func exec() -> String? {
    guard let input = readLine(), input != "Q", let _ = Int(input) else {
        return nil
    }
    return input
}

func main() {
    while true {
        print(CommandType.description)
        guard let result = exec() else {
            continue
        }
        guard let inputResultToInt = Int(result) else {
            continue
        }
        if let commandType = CommandType(rawValue: inputResultToInt) {
            let command = CommandExecutor()
            command.exec(commandType: commandType, todos: &todos)

        } else {}
    }
}

main()
