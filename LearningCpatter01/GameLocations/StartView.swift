//
//  StartView.swift
//  LearningCpatter01
//
//  Created by User on 28/09/25.
//

import Foundation
import SwiftUI
struct StartView: View {
    @EnvironmentObject var router: Router
    
    var body: some View {
        VStack {
            Text("🗺️ Treasure Hunt!")
                .font(.title)
            Text("Where do you want to search?")
            
            Button("🌲 Search the Forest") {
                router.navigate(to: .forest)
            }
            .padding()
            
            Button("🕳️ Explore the Cave") {
                router.navigate(to: .cave)
            }
            .padding()
            
            Button("🏖️ Check the Beach") {
                router.navigate(to: .beach)
            }
            .padding()
            
            Button("🌊 Explore the River") {
                router.navigate(to: .river)
            }
            .padding()
        }
        .navigationTitle("Treasure Hunt")
        .navigationBarBackButtonHidden(true)
    }
}


