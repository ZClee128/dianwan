import SwiftUI
import CoreImage.CIFilterBuiltins

struct PaymentView: View {
    let order: Order
    
    @EnvironmentObject var authService: AuthService
    @Environment(\.presentationMode) var presentationMode
    @State private var showSuccess = false
    
    let context = CIContext()
    let filter = CIFilter.qrCodeGenerator()
    
    func generateQRCode(from string: String) -> UIImage {
        filter.message = Data(string.utf8)
        
        if let outputImage = filter.outputImage {
            if let cgimg = context.createCGImage(outputImage, from: outputImage.extent) {
                return UIImage(cgImage: cgimg)
            }
        }
        
        return UIImage(systemName: "xmark.circle") ?? UIImage()
    }
    
    var body: some View {
        ZStack {
            Theme.background.edgesIgnoringSafeArea(.all)
            
            if showSuccess {
                VStack(spacing: 20) {
                    Image(systemName: "checkmark.circle.fill")
                        .resizable()
                        .frame(width: 100, height: 100)
                        .foregroundColor(Theme.neonGreen)
                        .neonGlow(color: Theme.neonGreen)
                    
                    Text("Payment Successful!")
                        .font(.title)
                        .bold()
                        .foregroundColor(.white)
                    
                    Text("Order Activated")
                        .foregroundColor(.gray)
                    
                    Button("Start Using") {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .padding()
                    .background(Theme.primary)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                .transition(.scale)
            } else {
                VStack(spacing: 30) {
                    Text("Pending Payment")
                        .font(.title)
                        .bold()
                        .foregroundColor(.white)
                        .padding(.top)
                    
                    Text("Please scan the QR code to pay")
                        .foregroundColor(.gray)
                    
                    // QR Code Area
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white)
                            .frame(width: 250, height: 250)
                            .neonGlow(color: Theme.primary)
                        
                        Image(uiImage: generateQRCode(from: order.id.uuidString))
                            .resizable()
                            .interpolation(.none)
                            .frame(width: 200, height: 200)
                            .onTapGesture {
                                // Manual trigger for testing
                                authService.markOrderAsPaid(orderId: order.id)
                                withAnimation {
                                    showSuccess = true
                                }
                            }
                    }
                    
                    VStack(spacing: 10) {
                        Text("Order ID")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text(order.id.uuidString.prefix(8).uppercased())
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding(.bottom, 5)
                            
                        Text("Total Amount")
                            .foregroundColor(.gray)
                        Text("¥\(String(format: "%.1f", order.totalPrice))")
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(Theme.primary)
                    }
                    
                    NeonCard {
                        HStack {
                            Image(order.deviceImage)
                                .resizable()
                                .frame(width: 40, height: 40)
                                .foregroundColor(Theme.neonBlue)
                            Text(order.deviceName)
                                .foregroundColor(.white)
                            Spacer()
                            Text("\(order.duration)天")
                                .foregroundColor(.gray)
                        }
                        .padding()
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                }
            }
        }
    }
}
