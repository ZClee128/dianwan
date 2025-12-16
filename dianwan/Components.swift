import SwiftUI

struct GradientButton: View {
    var title: String
    var icon: String? = nil
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                if let icon = icon {
                    Image(systemName: icon)
                }
                Text(title)
                    .fontWeight(.bold)
            }
            .font(.headline)
            .foregroundColor(.white)
            .padding()
            .frame(maxWidth: .infinity)
            .background(Theme.gradientPrimary)
            .cornerRadius(15)
            .neonGlow(color: Theme.primary)
        }
    }
}

struct NeonCard<Content: View>: View {
    var content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .background(Theme.surface)
            .cornerRadius(20)
            .shadow(color: Color.black.opacity(0.4), radius: 5, x: 0, y: 5)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(LinearGradient(gradient: Gradient(colors: [Theme.neonBlue.opacity(0.5), Theme.neonPurple.opacity(0.5)]), startPoint: .topLeading, endPoint: .bottomTrailing), lineWidth: 1)
            )
    }
}
