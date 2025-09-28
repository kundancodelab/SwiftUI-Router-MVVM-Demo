//
//  ForestView.swift
//  LearningCpatter01
//
//  Created by User on 28/09/25.
//

import SwiftUI

struct ForestView: View {
    @EnvironmentObject var router: Router
    
    var body: some View {
        VStack(spacing: 20) {
            Text("🌲 Dark Forest")
                .font(.title)
            
            Text("It's spooky here... but no treasure.")
                .foregroundColor(.secondary)
            
            // Journey context
            Text("Journey: \(router.navPath.count) locations visited")
                .font(.caption)
                .foregroundColor(.gray)
            
            VStack(spacing: 10) {
                Button("🏖️ Continue to Beach") {
                    router.navigate(to: .beach)
                }
                
                Button("🔙 Go Back") {
                    router.navigateBack()
                }
                
                Button("🏠 Back to Start") {
                    router.navigateToRoot()
                }
            }
        }
        .padding()
        .navigationTitle("Forest Adventure")
    }
}

















