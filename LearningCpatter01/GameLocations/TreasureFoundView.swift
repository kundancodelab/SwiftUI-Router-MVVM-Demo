//
//  TreasureFoundView.swift
//  LearningCpatter01
//
//  Created by User on 28/09/25.
//

import SwiftUI


struct TreasureFoundView: View {
    @EnvironmentObject var router: Router
    
    var body: some View {
        VStack {
            Text("💰 TREASURE FOUND!")
                .font(.largeTitle)
            Text("You win! 🎉")
            
            Button("🔄 Play Again") {
                router.navigateToRoot()
            }
            .padding()
        }
        .navigationTitle("Treasure!")
    }
}
