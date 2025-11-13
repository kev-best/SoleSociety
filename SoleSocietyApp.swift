//
//  SoleSocietyApp.swift
//  SoleSociety
//

import SwiftUI

@main
struct SoleSocietyApp: App {
    @StateObject private var authManager = AuthManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authManager)
        }
    }
}

