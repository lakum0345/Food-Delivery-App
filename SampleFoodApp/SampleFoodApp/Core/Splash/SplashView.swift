//
//  SplashView.swift
//  Shopping
//
//  Created by Berkay Sancar on 27.07.2024.
//

import SwiftUI

struct SplashView: View {
    
    @EnvironmentObject private var coordinator: Coordinator
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            VStack {
                Spacer()
                Image(systemName: "fork.knife.circle.fill")
                    .foregroundStyle(.indigo)
                    .font(.system(size: 240))
                
                Spacer()
                Text("© Randy's Store, 2024 ©")
                    .font(.callout)
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    coordinator.push(.login)
                }
            }
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .login:
                    LoginView()
                        .navigationBarBackButtonHidden()
                case .signup:
                    Text("signup")
                case .tabview:
                    MainTabView()
                }
            }
        }
    }
}

#Preview {
    SplashView()
        .environmentObject(Coordinator())
}
