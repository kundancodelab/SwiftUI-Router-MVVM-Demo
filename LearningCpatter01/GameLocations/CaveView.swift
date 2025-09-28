//
//  CaveView.swift
//  LearningCpatter01
//
//  Created by User on 28/09/25.
//

import SwiftUI

struct CaveView: View {
    @EnvironmentObject var router: Router
    
    var body: some View {
        VStack(spacing: 20) {
            Text("🕳️ Dark Cave")
                .font(.title)
            Text("It's too dark to see anything!")
            
            Text("Journey: \(router.navPath.count) locations visited")
                .font(.caption)
                .foregroundColor(.gray)
            
            VStack(spacing: 10) {
                Button("🏖️ Go to Beach") {
                    router.navigteBack(to: .beach)
                }
                
                Button("🌲 Search Forest for Team") {
                    router.navigteBack(to: .forest)
                }
                
                Button("💰 Try to Find Treasure") {
                    router.navigate(to: .treasure)
                }
                
                Button("🔙 Go Back") {
                    router.navigateBack()
                }
                
                Button("🚨 EMERGENCY: Back to Start") {
                    router.navigateToRoot()
                }
                .foregroundColor(.red)
            }
        }
        .padding()
        .navigationTitle("Cave Exploration")
    }
}

