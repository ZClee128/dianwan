import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authService: AuthService
    @Environment(\.presentationMode) var presentationMode
    
    @State private var email = ""
    @State private var verificationCode = ""
    @State private var isAnimating = false
    @State private var showError = false
    
    // Timer state
    @State private var timeRemaining = 0
    @State private var timerActive = false
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        ZStack {
            Theme.background.edgesIgnoringSafeArea(.all)
            
            // Background Effects
            Circle()
                .fill(Theme.neonBlue)
                .frame(width: 200, height: 200)
                .blur(radius: 60)
                .offset(x: -100, y: -200)
            
            Circle()
                .fill(Theme.neonPurple)
                .frame(width: 200, height: 200)
                .blur(radius: 60)
                .offset(x: 100, y: 200)
            
            VStack(spacing: 30) {
                Spacer()
                
                Text("Tide Arcade")
                    .font(.system(size: 50, weight: .heavy, design: .rounded))
                    .foregroundColor(.white)
                    .neonGlow(color: Theme.neonBlue)
                
                Text("Ready Player One?")
                    .font(.title3)
                    .foregroundColor(.gray)
                
                VStack(spacing: 20) {
                    TextField("Email Address", text: $email)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                        .padding()
                        .background(Theme.surface)
                        .cornerRadius(10)
                        .foregroundColor(.white)
                        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Theme.neonBlue.opacity(0.5), lineWidth: 1))
                    
                    HStack {
                        TextField("Code", text: $verificationCode)
                            .keyboardType(.numberPad)
                            .padding()
                            .background(Theme.surface)
                            .cornerRadius(10)
                            .foregroundColor(.white)
                            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Theme.neonBlue.opacity(0.5), lineWidth: 1))
                        
                        Button(action: {
                            sendCode()
                        }) {
                            Text(timerActive ? "\(timeRemaining)s" : "Get Code")
                                .font(.system(size: 14, weight: .bold))
                                .frame(width: 100)
                                .padding(.vertical, 15)
                                .background(timerActive ? Color.gray : Theme.neonPurple)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                        .disabled(timerActive || email.isEmpty)
                    }
                }
                .padding(.horizontal)
                
//                if showError {
//                    Text("Invalid Code (Test Code: 123456)")
//                        .foregroundColor(.red)
//                        .font(.caption)
//                }
                
                GradientButton(title: "Login / Start", icon: "gamecontroller.fill") {
                    let success = authService.login(email: email.isEmpty ? "test@dianwan.com" : email, code: verificationCode)
                    if success {
                        presentationMode.wrappedValue.dismiss()
                    } else {
                        showError = true
                    }
                }
                .padding(.horizontal)
                .scaleEffect(isAnimating ? 1.05 : 1.0)
                .animation(Animation.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: isAnimating)
                
//                Text("Test Account: test@dianwan.com / Code: 123456")
//                    .font(.caption)
//                    .foregroundColor(.gray)
//                    .padding(.top)
                
                Spacer()
            }
            .padding()
        }
        .onAppear {
            isAnimating = true
        }
        .onReceive(timer) { _ in
            if timerActive {
                if timeRemaining > 0 {
                    timeRemaining -= 1
                } else {
                    timerActive = false
                }
            }
        }
    }
    
    func sendCode() {
        // Simulate sending code
        _ = authService.sendVerificationCode(email: email)
        timeRemaining = 60
        timerActive = true
    }
}
