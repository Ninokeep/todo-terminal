//
//  Todo.swift
//  todos
//
//  Created by Fababy on 29/07/2025.
//
import Foundation

struct Todo {
    var uuid: UUID
    var name: String
    var status: Bool = false
    init(name: String) {
        self.uuid = UUID()
        self.name = name
    }
}
