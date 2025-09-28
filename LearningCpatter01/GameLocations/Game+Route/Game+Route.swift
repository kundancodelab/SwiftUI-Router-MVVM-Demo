//
//  Game+Route.swift
//  LearningCpatter01
//
//  Created by User on 28/09/25.
//

import Foundation
import SwiftUI
extension Router {
    @ViewBuilder
    func destination(for location: Destination) -> some View {
         switch location {
         case .start:
             StartView()
         case .forest:
             ForestView()
         case .cave:
             CaveView()
         case .beach:
             BeachView()
         case .river:
             RiverView()
         case .treasure:
             TreasureFoundView()
         }
     }
   
}
