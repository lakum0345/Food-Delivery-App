

import SwiftUI

@main
struct FoodApp: App {
    
    @StateObject private var coordinator: Coordinator = Coordinator()
    
    var body: some Scene {
        WindowGroup {
            SplashView()
                .environmentObject(self.coordinator)
        }
    }  
}
