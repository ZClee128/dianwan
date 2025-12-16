import SwiftUI

struct OrdersView: View {
    @EnvironmentObject var authService: AuthService
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.edgesIgnoringSafeArea(.all)
                
                if !authService.isLoggedIn {
                    VStack(spacing: 20) {
                        Image(systemName: "lock.circle")
                            .resizable()
                            .frame(width: 80, height: 80)
                            .foregroundColor(.gray)
                        Text("Please Login to View Orders")
                            .foregroundColor(.gray)
                    }
                } else if authService.myOrders.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "cart.badge.minus")
                            .resizable()
                            .frame(width: 80, height: 70)
                            .foregroundColor(.gray)
                        Text("No orders yet, go rent something!")
                            .foregroundColor(.gray)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 15) {
                            ForEach(authService.myOrders) { order in
                                OrderCard(order: order)
                                    .onTapGesture {
                                        if order.status == .pending {
                                            self.selectedOrder = order
                                        }
                                    }
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationBarTitle("My Orders", displayMode: .inline)
            .sheet(item: $selectedOrder) { order in
                PaymentView(order: order)
            }
        }
    }
    
    @State private var selectedOrder: Order?
}

struct OrderCard: View {
    let order: Order
    
    var body: some View {
        NeonCard {
            HStack {
                Image(order.deviceImage)
                    .resizable()
                    .frame(width: 40, height: 40)
                    .foregroundColor(Theme.neonBlue)
                    .padding()
                    .background(Theme.background)
                    .cornerRadius(10)
                
                VStack(alignment: .leading, spacing: 5) {
                    Text(order.deviceName)
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    Text(order.date, style: .date)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                VStack(alignment: .trailing) {
                    Text("¥\(String(format: "%.0f", order.totalPrice))")
                        .bold()
                        .foregroundColor(Theme.primary)
                    
                    Text("\(order.duration)天")
                         .font(.caption)
                         .foregroundColor(.gray)
                    
                    Text(order.status.rawValue)
                        .font(.caption)
                        .padding(5)
                        .background(statusColor(order.status).opacity(0.2))
                        .foregroundColor(statusColor(order.status))
                        .cornerRadius(5)
                    
                    if order.status == .pending {
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
            }
            .padding()
        }
    }
    
    func statusColor(_ status: OrderStatus) -> Color {
        switch status {
        case .active: return Theme.neonGreen
        case .completed: return .gray
        case .cancelled: return .red
        case .pending: return .orange // Warning color for pending
        }
    }
}
