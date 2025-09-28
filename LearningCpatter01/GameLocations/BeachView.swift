//
//  BeachView.swift
//  LearningCpatter01
//
//  Created by User on 28/09/25.
//

import SwiftUI

struct BeachView: View {
    @EnvironmentObject var router: Router
    
    var body: some View {
        VStack(spacing: 20) {
            Text("🏖️ Sunny Beach")
                .font(.title)
            Text("You found a treasure chest! 🎁")
            
            Text("Journey: \(router.navPath.count) locations visited")
                .font(.caption)
                .foregroundColor(.gray)
            
            VStack(spacing: 10) {
                Button("🌊 Explore River") {
                    router.navigate(to: .river)
                }
                
                Button("🔙 Go Back") {
                    router.navigateBack()
                }
                
                Button("🗺️ Back to Start") {
                    router.navigateToRoot()
                }
            }
        }
        .padding()
        .navigationTitle("Beach Discovery")
    }
}


