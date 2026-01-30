//
//  ToDoDayApp.swift
//  ToDoDay
//
//  Created by Andrew on 1/26/26.
//

import SwiftUI

@main
struct ToDoDayApp: App {
    @StateObject private var store = ToDoStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
