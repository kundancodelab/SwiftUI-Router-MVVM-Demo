//
//  LearningCpatter01App.swift
//  LearningCpatter01
//
//  Created by User on 28/09/25.
//

import SwiftUI

@main
struct LearningCpatter01App: App {
    @ObservedObject var router = Router()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.navPath) {
                StartView()
                    .navigationDestination(for: Destination.self) { destination in
                        router.destination(for: destination)
                    }
            }
            .environmentObject(router)
        }
    }
}

