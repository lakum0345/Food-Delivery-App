
import SwiftUI

struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var showPassword: Bool = false
        
    @EnvironmentObject private var coordinator: Coordinator

    var body: some View {
            VStack(alignment: .leading, spacing: 24) {

                greetingView()
                textFieldsView()
                loginButtonView()
                Spacer()
                BottomView()
            }
            .padding(.horizontal, 24)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.white)

    }
    
    /// This method contains two text with greeting messages
    @ViewBuilder func greetingView() -> some View {
        // Greeting
        VStack(alignment: .leading, spacing: 4) {
            Text("Welcome back! Glad")
            Text("to see you, Again!")
        }
        .font(.system(size: 28, weight: .bold))
        .foregroundColor(.black)
        .padding(.top, 8)
    }
    
    /// This method contains two textFields and forgot password button
    @ViewBuilder func textFieldsView() -> some View {
        
        // Email Field
        VStack(spacing: 16) {
            TextField("Enter your email", text: $email)
                .textFieldStyle(PlainTextFieldStyle())
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .keyboardType(.emailAddress)
                .autocapitalization(.none)

            // Password Field
            HStack {
                if showPassword {
                    TextField("Enter your password", text: $password)
                        .textFieldStyle(PlainTextFieldStyle())
                } else {
                    SecureField("Enter your password", text: $password)
                        .textFieldStyle(PlainTextFieldStyle())
                }

                Button(action: {
                    withAnimation { showPassword.toggle() }
                }) {
                    Image(systemName: showPassword ? "eye.slash" : "eye")
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)

            // Forgot Password
            HStack {
                Spacer()
                Button("Forgot Password?") {
                    // Action
                }
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.gray)
            }
        }
    }
    
    /// This method contains Login Button
    ///
    /// Action: Clicking on login button user navigates to home page
    @ViewBuilder func loginButtonView() -> some View {
        // Login Button
        Button(action: {            
            coordinator.push(.tabview)
        }) {
            Text("Login")
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.black)
                .cornerRadius(12)
        }
        .padding(.top, 8)
    }
    
    /// This method contains Text with button(Register Now)
    @ViewBuilder func BottomView() -> some View {
        // Register Prompt
        HStack(spacing: 4) {
            Text("Don’t have an account?")
                .foregroundColor(.gray)
            Button("Register Now") {
                // Navigate to Register
            }
            .foregroundColor(.blue)
        }
        .font(.system(size: 14))
        .frame(maxWidth: .infinity, alignment: .center)
        .padding(.bottom)
    }
}


#Preview {
    LoginView()
}
