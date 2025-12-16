import SwiftUI

struct Theme {
    static let background = Color(hex: "0F0F1E") // Deep dark blue/black
    static let surface = Color(hex: "1A1A2E") // Slightly lighter dark
    static let primary = Color(hex: "E94560") // Neon Red/Pink
    static let secondary = Color(hex: "0F3460") // Dark Blue
    static let accent = Color(hex: "16213E") // Navy
    static let neonBlue = Color(hex: "4CC9F0")
    static let neonPurple = Color(hex: "7209B7")
    static let neonGreen = Color(hex: "39FF14")
    
    static let gradientPrimary = LinearGradient(
        gradient: Gradient(colors: [Color(hex: "F72585"), Color(hex: "7209B7")]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let gradientDark = LinearGradient(
        gradient: Gradient(colors: [Color(hex: "16213E"), Color(hex: "0F3460")]),
        startPoint: .top,
        endPoint: .bottom
    )
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

struct NeonGlow: ViewModifier {
    var color: Color
    var radius: CGFloat = 10
    
    func body(content: Content) -> some View {
        content
            .shadow(color: color.opacity(0.6), radius: radius, x: 0, y: 0)
            .shadow(color: color.opacity(0.3), radius: radius * 2, x: 0, y: 0)
    }
}

extension View {
    func neonGlow(color: Color = Theme.neonBlue, radius: CGFloat = 10) -> some View {
        self.modifier(NeonGlow(color: color, radius: radius))
    }
    
    func mainBackground() -> some View {
        self.background(Theme.background)
    }
}
