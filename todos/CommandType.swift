//
//  Command.swift
//  todos
//
//  Created by Fababy on 29/07/2025.
//

enum CommandType: Int, CaseIterable {
    case display = 1
    case update
    case insert
    case remove

    static var description: String {
        """
        1) Display all data
        2) Update data by UUID
        3) Insert a data
        4) Remove a data by UUID
        """
    }
}
