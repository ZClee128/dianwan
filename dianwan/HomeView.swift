import SwiftUI

struct HomeView: View {
    @State private var selectedCategory: String = "All"
    
    // Data filtering
    var featuredDevices: [Device] {
        return MockData.devices.filter { $0.isHot }
    }
    
    var filteredDevices: [Device] {
        if selectedCategory == "All" {
            return MockData.devices
        }
        return MockData.devices.filter { $0.category == selectedCategory }
    }
    
    let categories = ["All", "Racing", "VR", "Arcade", "Shooting", "Music", "Casual", "Sports", "Kids"]
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.background.edgesIgnoringSafeArea(.all)
                
                // Animated Background
                AnimatedBackground()
                
                // Main Scrollable Content
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 25) {
                        // 1. Header
                        HStack {
                            Text("Tide Arcade")
                                .font(.system(size: 28, weight: .heavy, design: .rounded))
                                .foregroundColor(.white)
                                .neonGlow(color: Theme.neonBlue)
                            Spacer()
                            Image(systemName: "gamecontroller.fill")
                                .font(.title)
                                .foregroundColor(Theme.primary)
                        }
                        .padding(.horizontal, 20)
                        .padding(.top, 20)
                        
                        // 2. Categories
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(categories, id: \.self) { category in
                                    Button(action: {
                                        withAnimation {
                                            selectedCategory = category
                                        }
                                    }) {
                                        Text(category)
                                            .font(.system(size: 14, weight: .bold))
                                            .padding(.horizontal, 18)
                                            .padding(.vertical, 10)
                                            .background(selectedCategory == category ? Theme.primary : Theme.surface)
                                            .foregroundColor(selectedCategory == category ? .white : .gray)
                                            .cornerRadius(20)
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 20)
                                                    .stroke(selectedCategory == category ? Color.white.opacity(0.3) : Color.clear, lineWidth: 1)
                                            )
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                        
                        // 3. Featured Section (Visible only in "All" or if matched)
                        if selectedCategory == "All" {
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Popular 🔥")
                                    .font(.title3)
                                    .bold()
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 20)
                                
                                SizedCarousel(filteredDevices: featuredDevices)
                                    .frame(height: 380) // Slightly smaller than before
                            }
                        }
                        
                        // 4. Main Grid Section
                        VStack(alignment: .leading, spacing: 15) {
                            Text("All Equipment")
                                .font(.title3)
                                .bold()
                                .foregroundColor(.white)
                                .padding(.horizontal, 20)
                            
                            LazyVGrid(columns: [GridItem(.flexible(), spacing: 15), GridItem(.flexible(), spacing: 15)], spacing: 15) {
                                ForEach(filteredDevices) { device in
                                    NavigationLink(destination: DeviceDetailView(device: device)) {
                                        RichDeviceCard(device: device)
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                        
                        Spacer().frame(height: 100)
                    }
                    .frame(maxWidth: UIScreen.main.bounds.width)
                }
            }
            .navigationBarHidden(true)
        }
    }
}

// Compact Rich Card for Grid
struct RichDeviceCard: View {
    let device: Device
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Image Area
            ZStack(alignment: .topTrailing) {
                Image(device.imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: (UIScreen.main.bounds.width - 55) / 2, height: 120)
                    .clipped()
                    .background(Color.black)
                
                if device.isHot {
                    Text("HOT")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 3)
                        .background(Theme.primary)
                        .cornerRadius(4)
                        .padding(5)
                }
            }
            
            // Content Area
            VStack(alignment: .leading, spacing: 8) {
                Text(device.name)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.white)
                    .lineLimit(1)
                
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.caption2)
                        .foregroundColor(.yellow)
                    Text("\(String(format: "%.1f", device.rating))")
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    Text("•")
                        .foregroundColor(.gray)
                        .font(.caption2)
                    
                    Text("\(device.rentals)+ Rented")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                HStack {
                    Text("¥\(String(format: "%.0f", device.price))/Day")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(Theme.neonBlue)
                    
                    Spacer()
                }
            }
            .padding(10)
            .background(Theme.surface)
        }
        .cornerRadius(15)
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.3), radius: 5, x: 0, y: 5)
    }
}

// Mini 3D Carousel for Featured
struct SizedCarousel: View {
    let filteredDevices: [Device]
    
    var body: some View {
        GeometryReader { geometry in
            let sideSpacing = (geometry.size.width - 250) / 2
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 15) {
                    Spacer().frame(width: sideSpacing)
                    
                    ForEach(filteredDevices) { device in
                        GeometryReader { innerGeo in
                            let midX = innerGeo.frame(in: .global).midX
                            let screenMidX = UIScreen.main.bounds.width / 2
                            let distance = abs(midX - screenMidX)
                            let scale = max(0.9, 1 - (distance / 600))
                            let rotation = (midX - screenMidX) / 15
                            
                            NavigationLink(destination: DeviceDetailView(device: device)) {
                                FeaturedCard(device: device)
                            }
                            .scaleEffect(scale)
                            .rotation3DEffect(.degrees(Double(rotation)), axis: (x: 0, y: 1, z: 0))
                            .opacity(Double(max(0.7, 1 - (distance / 800))))
                        }
                        .frame(width: 250, height: 350)
                    }
                    
                    Spacer().frame(width: sideSpacing)
                }
            }
        }
    }
}

struct FeaturedCard: View {
    let device: Device
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Image(device.imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 250, height: 350)
                .clipped()
                .overlay(
                    LinearGradient(gradient: Gradient(colors: [.clear, .black.opacity(0.8)]), startPoint: .top, endPoint: .bottom)
                )
            
            VStack(alignment: .leading, spacing: 5) {
                Text(device.name)
                    .font(.title3)
                    .bold()
                    .foregroundColor(.white)
                
                Text(device.category)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Theme.neonBlue)
                    .foregroundColor(.white)
                    .cornerRadius(5)
            }
            .padding()
        }
        .cornerRadius(20)
        .shadow(color: Theme.neonBlue.opacity(0.5), radius: 10, x: 0, y: 5)
    }
}

struct AnimatedBackground: View {
    @State private var animate = false
    
    var body: some View {
        ZStack {
            Theme.background
            
            ForEach(0..<3) { i in
                Circle()
                    .fill(i % 2 == 0 ? Theme.neonPurple.opacity(0.1) : Theme.neonBlue.opacity(0.1))
                    .frame(width: CGFloat(300 + i * 100), height: CGFloat(300 + i * 100))
                    .offset(x: animate ? CGFloat(i * 50) : CGFloat(-i * 50), y: animate ? CGFloat(i * 30) : CGFloat(-i * 30))
                    .blur(radius: 50)
                    .animation(Animation.easeInOut(duration: Double(4 + i)).repeatForever(autoreverses: true), value: animate)
            }
        }
        .onAppear {
            animate = true
        }
        .edgesIgnoringSafeArea(.all)
    }
}
