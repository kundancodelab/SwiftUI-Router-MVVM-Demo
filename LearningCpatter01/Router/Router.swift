import SwiftUI


enum Destination: Hashable, Codable {
    case start
    case forest
    case cave
    case beach
    case river
    case treasure
}

enum  RottFlow : Codable , Hashable {
    case auth
    case dashboard
}

final class Router: ObservableObject {
    @Published var navPath = NavigationPath()
    @Published var stacks :[Destination] = []
    @Published var root:RootFlow = .auth
  
    func navigate(to destination:Destination ) {
        navPath.append(destination)
        stacks.append(destination)
        print(navPath)
    }
    
    func navigateBack(){
        navPath.removeLast()
        stacks.removeLast()
        print(navPath)
    }
    
    func navigateToRoot(){
        navPath.removeLast(navPath.count)
        stacks.removeAll()
        print(navPath)
    }
    
    
    func navigteBack(to target:Destination){
        guard !stacks.isEmpty else { return }
        while stacks.last != target {
            navPath.removeLast()
            stacks.removeLast()
        }
        print(navPath)
        
    }
    
    func setRoot (root:RootFlow){
        self.root = root
        navigateToRoot()
    }
    
   
}
