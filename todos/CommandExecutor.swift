//
//  CommandExecutor.swift
//  todos
//
//  Created by Fababy on 30/07/2025.
//

struct CommandExecutor {
    private func insert(todos: inout [Todo]) {
        print("Insert a name")
        if let input = readLine(), !input.isEmpty {
            todos.append(Todo(name: input))
        } else {
            print("the variable cannot be empty !")
        }
    }

    func exec(commandType: CommandType, todos: inout [Todo]) {
        switch commandType {
        case .display:
            printTodos(&todos)
        case .update:
            print("enter the id of the task to update")
            guard let inputId = readLine() else {
                return
            }
            for index in todos.indices {
                if todos[index].uuid.uuidString == inputId {
                    print("bingp")
                    print("Enter a name...")
                    guard let inputNewTodoName = readLine() else {
                        return
                    }

                    print("Is done ? ")
                    print("Yes / No ")

                    guard let inputIsDoneTodo = readLine(), inputIsDoneTodo == "Yes" || inputIsDoneTodo == "No" else {
                        print("You must write Yes or No")
                        return
                    }
                    todos[index].name = inputNewTodoName
                    todos[index].status = inputIsDoneTodo == "Yes"
                }
            }
        case .insert:
            insert(todos: &todos)
            printTodos(&todos)
        case .remove:
            print("enter the id of the task to remove")
            guard let inputId = readLine() else {
                return
            }
            for index in todos.indices {
                if todos[index].uuid.uuidString == inputId {
                    todos.remove(at: index)
                    print("Todo removed ! ")
                    return
                }
            }
            printTodos(&todos)
        }
    }

    private func printTodos(_ todos: inout [Todo]) {
        for element in todos {
            print("UUID: \(element.uuid) - Name: \(element.name) - status : [\(element.status ? "X" : "")]")
        }
    }
}
