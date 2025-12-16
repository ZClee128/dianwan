import SwiftUI

struct MeView: View {
    @EnvironmentObject var authService: AuthService
    @State private var showLogin = false
    @State private var showPrivacy = false
    @State private var showContact = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.edgesIgnoringSafeArea(.all)
                
                ScrollView {
                    VStack(spacing: 30) {
                        // Header
                        if let user = authService.currentUser {
                            VStack {
                                Image(systemName: user.avatar)
                                    .resizable()
                                    .frame(width: 80, height: 80)
                                    .padding(20)
                                    .background(Theme.surface)
                                    .clipShape(Circle())
                                    .overlay(Circle().stroke(Theme.gradientPrimary, lineWidth: 3))
                                    .shadow(color: Theme.neonPurple, radius: 10)
                                
                                Text(user.username)
                                    .font(.title2)
                                    .bold()
                                    .foregroundColor(.white)
                            }
                            .padding(.top, 50)
                        } else {
                            Button(action: { showLogin = true }) {
                                VStack {
                                    Image(systemName: "person.circle.fill")
                                        .resizable()
                                        .frame(width: 80, height: 80)
                                        .foregroundColor(.gray)
                                        .padding(20)
                                        .overlay(Circle().stroke(Theme.neonBlue, lineWidth: 2))
                                    
                                    Text("Login to Start")
                                        .font(.title2)
                                        .bold()
                                        .foregroundColor(Theme.neonBlue)
                                }
                                .padding(.top, 50)
                            }
                        }
                        
                        // Options
                        VStack(spacing: 20) {
                            SettingRow(icon: "doc.text.fill", title: "Privacy Policy") {
                                showPrivacy = true
                            }
                            
                            SettingRow(icon: "envelope.fill", title: "Contact Us") {
                                // Email logic
                                let email = "pangjs6729@163.com"
                                if let url = URL(string: "mailto:\(email)") {
                                    UIApplication.shared.open(url)
                                }
                            }
                            
                            if authService.isLoggedIn {
                                SettingRow(icon: "arrow.right.square.fill", title: "Logout", color: .orange) {
                                    authService.logout()
                                }
                                
                                SettingRow(icon: "trash.fill", title: "Delete Account", color: .red) {
                                    authService.logout()
                                }
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showLogin) {
                LoginView()
            }
            .sheet(isPresented: $showPrivacy) {
                SafariView(url: URL(string: "https://www.privacypolicies.com/live/ae95a38e-84ec-4972-9ff2-ac48de3fba1f")!)
            }
            .alert(isPresented: $showContact) {
                Alert(title: Text("Contact Us"), message: Text("Please email: pangjs6729@163.com"), dismissButton: .default(Text("OK")))
            }
        }
    }
}

struct SettingRow: View {
    var icon: String
    var title: String
    var color: Color = Theme.neonBlue
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            NeonCard {
                HStack {
                    Image(systemName: icon)
                        .foregroundColor(color)
                    Text(title)
                        .foregroundColor(.white)
                    Spacer()
                    Image(systemName: "chevron.right")
                        .foregroundColor(.gray)
                }
                .padding()
            }
        }
    }
}

import SafariServices

struct SafariView: UIViewControllerRepresentable {
    let url: URL

    func makeUIViewController(context: UIViewControllerRepresentableContext<SafariView>) -> SFSafariViewController {
        return SFSafariViewController(url: url)
    }

    func updateUIViewController(_ uiViewController: SFSafariViewController, context: UIViewControllerRepresentableContext<SafariView>) {

    }
}
