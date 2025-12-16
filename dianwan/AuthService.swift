import SwiftUI
import Combine

class AuthService: ObservableObject {
    @Published var isLoggedIn: Bool = false
    @Published var currentUser: User?
    @Published var myOrders: [Order] = []
    
    private let userKey = "currentUser"
    private let ordersKey = "myOrders"
    
    init() {
        loadUser()
        loadOrders()
    }
    
    func sendVerificationCode(email: String) -> Bool {
        // Mock sending code - strictly speaking this should call a backend
        // For demo, we assume code "123456" is always valid or sent
        print("Sending code to \(email)...")
        return true
    }
    
    func login(email: String, code: String) -> Bool {
        // Mock Verification
        if code == "123456" {
            let username = email.components(separatedBy: "@").first ?? "Player"
            let user = User(id: "user_001", username: username, avatar: "person.crop.circle.fill")
            self.currentUser = user
            self.isLoggedIn = true
            saveUser(user)
            return true
        }
        return false
    }
    
    func logout() {
        self.currentUser = nil
        self.isLoggedIn = false
        UserDefaults.standard.removeObject(forKey: userKey)
    }
    
    func createPendingOrder(device: Device, duration: Int) -> Order {
        let totalPrice = device.price * Double(duration)
        let newOrder = Order(
            deviceId: device.id,
            deviceName: device.name,
            deviceImage: device.imageName,
            dailyPrice: device.price,
            duration: duration,
            totalPrice: totalPrice,
            date: Date(),
            status: .pending
        )
        myOrders.insert(newOrder, at: 0)
        saveOrders()
        return newOrder
    }
    
    func markOrderAsPaid(orderId: UUID) {
        if let index = myOrders.firstIndex(where: { $0.id == orderId }) {
            myOrders[index].status = .active
            saveOrders()
        }
    }
    
    // Persistence
    private func saveUser(_ user: User) {
        if let encoded = try? JSONEncoder().encode(user) {
            UserDefaults.standard.set(encoded, forKey: userKey)
        }
    }
    
    private func loadUser() {
        if let data = UserDefaults.standard.data(forKey: userKey),
           let user = try? JSONDecoder().decode(User.self, from: data) {
            self.currentUser = user
            self.isLoggedIn = true
        }
    }
    
    private func saveOrders() {
        if let encoded = try? JSONEncoder().encode(myOrders) {
            UserDefaults.standard.set(encoded, forKey: ordersKey)
        }
    }
    
    private func loadOrders() {
        if let data = UserDefaults.standard.data(forKey: ordersKey),
           let orders = try? JSONDecoder().decode([Order].self, from: data) {
            self.myOrders = orders
        }
    }
}
