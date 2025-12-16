import SwiftUI

struct ContentView: View {
    @StateObject var authService = AuthService()
    
    init() {
        // Customize Tab Bar Appearance
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(Color(hex: "0F0F1E")) // Match Theme.background
        
        let itemAppearance = UITabBarItemAppearance()
        itemAppearance.normal.iconColor = UIColor.gray
        itemAppearance.selected.iconColor = UIColor(red: 233/255, green: 69/255, blue: 96/255, alpha: 1.0) // Theme.primary
        itemAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.gray]
        itemAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor(red: 233/255, green: 69/255, blue: 96/255, alpha: 1.0)]
        
        appearance.stackedLayoutAppearance = itemAppearance
        appearance.inlineLayoutAppearance = itemAppearance
        appearance.compactInlineLayoutAppearance = itemAppearance
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Image(systemName: "gamecontroller.fill")
                    Text("首页")
                }
            
            OrdersView()
                .tabItem {
                    Image(systemName: "list.bullet.rectangle.portrait.fill")
                    Text("订单")
                }
            
            MeView()
                .tabItem {
                    Image(systemName: "person.fill")
                    Text("我的")
                }
        }
        .environmentObject(authService)
        .accentColor(Theme.primary)
        .preferredColorScheme(.dark)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
