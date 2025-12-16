import SwiftUI

struct DeviceDetailView: View {
    let device: Device
    @EnvironmentObject var authService: AuthService
    @State private var showLogin = false
    @State private var showPayment = false
    @State private var selectedDuration = 7 // Default 7 days
    
    let durations = [7, 15, 30]
    
    var totalPrice: Double {
        return device.price * Double(selectedDuration)
    }
    
    var body: some View {
        ZStack {
            Theme.background.edgesIgnoringSafeArea(.all)
            
            VStack {
                // Header Image
                ZStack(alignment: .bottomLeading) {
                    Rectangle()
                        .fill(LinearGradient(gradient: Gradient(colors: [Theme.secondary, Theme.background]), startPoint: .top, endPoint: .bottom))
                        .frame(height: 300)
                    
                    Image(device.imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(height: 300)
                        .frame(maxWidth: .infinity)
                        .clipped()
                    
                    LinearGradient(gradient: Gradient(colors: [.clear, Theme.background]), startPoint: .top, endPoint: .bottom)
                        .frame(height: 100)
                }
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        HStack {
                            Text(device.name)
                                .font(.largeTitle)
                                .bold()
                                .foregroundColor(.white)
                            Spacer()
                            Text("¥\(String(format: "%.1f", device.price))/Day")
                                .font(.title2)
                                .bold()
                                .foregroundColor(Theme.primary)
                        }
                        
                        Divider().background(Color.gray.opacity(0.3))
                        
                        // Duration Selection
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Duration Selection")
                                .font(.headline)
                                .foregroundColor(.gray)
                            
                        HStack(spacing: 15) {
                            ForEach(durations, id: \.self) { days in
                                Button(action: {
                                    withAnimation(.easeInOut(duration: 0.2)) {
                                        selectedDuration = days
                                    }
                                }) {
                                    ZStack(alignment: .topTrailing) {
                                        // Button Base
                                        Text("\(days) Days")
                                            .font(.system(size: 16, weight: .bold))
                                            .frame(maxWidth: .infinity)
                                            .frame(height: 50)
                                            .background(
                                                ZStack {
                                                    if selectedDuration == days {
                                                        RoundedRectangle(cornerRadius: 12)
                                                            .fill(Theme.neonBlue.opacity(0.2))
                                                        RoundedRectangle(cornerRadius: 12)
                                                            .stroke(Theme.neonBlue, lineWidth: 2)
                                                            .shadow(color: Theme.neonBlue, radius: 8)
                                                    } else {
                                                        RoundedRectangle(cornerRadius: 12)
                                                            .fill(Theme.surface)
                                                            .overlay(
                                                                RoundedRectangle(cornerRadius: 12)
                                                                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
                                                            )
                                                    }
                                                }
                                            )
                                            .foregroundColor(selectedDuration == days ? .white : .gray)
                                        
                                        // Badge (Floating)
                                        if days == 30 {
                                            Text("Value")
                                                .font(.system(size: 10, weight: .bold))
                                                .padding(.horizontal, 6)
                                                .padding(.vertical, 3)
                                                .background(LinearGradient(gradient: Gradient(colors: [Theme.primary, Theme.neonPurple]), startPoint: .leading, endPoint: .trailing))
                                                .foregroundColor(.white)
                                                .cornerRadius(8)
                                                .offset(x: 5, y: -8)
                                                .shadow(color: Theme.primary.opacity(0.5), radius: 3)
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.top, 5) // Room for the badge
                        }
                        
                        Divider().background(Color.gray.opacity(0.3))
                        
                        Text("Device Details")
                            .font(.headline)
                            .foregroundColor(.gray)
                        
                        Text(device.description)
                            .foregroundColor(.white)
                            .lineSpacing(5)
                        
                        HStack {
                            ForEach(device.tags, id: \.self) { tag in
                                Text("# \(tag)")
                                    .font(.caption)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 5)
                                    .background(Theme.surface)
                                    .cornerRadius(10)
                                    .foregroundColor(Theme.neonPurple)
                                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Theme.neonPurple, lineWidth: 1))
                            }
                        }
                    }
                    .padding()
                }
                
                Spacer()
                
                // Price & Button
                HStack {
                    VStack(alignment: .leading) {
                        Text("Total Price")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text("¥\(String(format: "%.0f", device.price * Double(selectedDuration)))")
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(Theme.primary)
                            .neonGlow(color: Theme.primary)
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        if !authService.isLoggedIn {
                            showLogin = true
                        } else {
                            // Create Pending Order and Go to Payment
                            let order = authService.createPendingOrder(device: device, duration: selectedDuration)
                            self.currentOrder = order
                            self.showPayment = true
                        }
                    }) {
                        Text("Rent Now")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding(.horizontal, 30)
                            .padding(.vertical, 15)
                            .background(Theme.gradientPrimary)
                            .cornerRadius(25)
                            .shadow(color: Theme.primary.opacity(0.5), radius: 10)
                    }
                }
                .padding(.top)
                Spacer()
                    .frame(height: 20)
//                // Rules
//                VStack(alignment: .leading, spacing: 10) {
//                    Text("Rental Rules")
//                        .font(.headline)
//                        .foregroundColor(.white)
//                    
//                    HStack(spacing: 20) {
//                        Label("Free Shipping", systemImage: "shippingbox.fill")
//                        Label("Insurance", systemImage: "shield.fill")
//                        Label("Sanitized", systemImage: "sparkles")
//                    }
//                    .font(.caption)
//                    .foregroundColor(.gray)
//                }
//                .padding(.top, 20)
            }
            .background(Theme.surface.opacity(0.9))
        }
        .sheet(isPresented: $showLogin) {
            LoginView()
        }
        .sheet(isPresented: $showPayment) {
            if let order = currentOrder {
                PaymentView(order: order)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
    
    @State private var currentOrder: Order?
}
