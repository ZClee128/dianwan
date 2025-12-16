import Foundation

struct User: Codable, Identifiable {
    var id: String
    var username: String
    var avatar: String // Image system name or asset name
}

struct Device: Identifiable, Codable {
    var id: UUID = UUID()
    var name: String
    var description: String
    var price: Double // Hourly rate or Fixed price
    var imageName: String // System Image for now
    var tags: [String]
    var category: String
    var isHot: Bool = false
    var rating: Double = 4.5
    var rentals: Int = 100
}

struct Order: Identifiable, Codable {
    var id: UUID = UUID()
    var deviceId: UUID
    var deviceName: String
    var deviceImage: String
    var dailyPrice: Double
    var duration: Int // 7, 15, or 30
    var totalPrice: Double
    var date: Date
    var status: OrderStatus
}

enum OrderStatus: String, Codable {
    case pending = "Pending"
    case active = "Active"
    case completed = "Returned"
    case cancelled = "Cancelled"
}
