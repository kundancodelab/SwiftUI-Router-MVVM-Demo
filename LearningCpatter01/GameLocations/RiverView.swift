//
//  RiverView.swift
//  LearningCpatter01
//
//  Created by User on 28/09/25.
//

import SwiftUI

struct RiverView: View {
    @EnvironmentObject var router: Router
    
    var body: some View {
        VStack(spacing: 20) {
            Text("🌊 River")
                .font(.title)
            Text("You found some gold coins! 🪙")
            
            Text("Journey: \(router.navPath.count) locations visited")
                .font(.caption)
                .foregroundColor(.gray)
            
            VStack(spacing: 10) {
                Button("🕳️ Explore Cave") {
                    router.navigate(to: .cave)
                }
                
                Button("🌲 Search for Lost Friends in Forest") {
                    router.navigteBack(to: .forest)
                }
                
                Button("🔙 Go Back") {
                    router.navigateBack()
                }
                
                Button("💎 Quick Treasure Hunt") {
                    router.navigate(to: .treasure)
                }
            }
        }
        .padding()
        .navigationTitle("River Exploration")
    }
}
