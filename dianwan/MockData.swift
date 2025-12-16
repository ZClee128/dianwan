import Foundation

struct MockData {
    static let devices: [Device] = [
        Device(name: "Future Racer Sim", description: "Experience 4D speed, immersive racing driving.", price: 50.0, imageName: "weilaisaiche", tags: ["Racing", "4D", "Hot"], category: "Racing", isHot: true, rating: 4.9, rentals: 2300),
        Device(name: "VR Beat Saber", description: "Wield lightsabers in a virtual world, dance to the rhythm.", price: 40.0, imageName: "vrguangjianjiezou", tags: ["VR", "Music", "Sports"], category: "VR", isHot: true, rating: 4.8, rentals: 1850),
        Device(name: "Retro Arcade Fighter", description: "Relive classic fighting games, feel the impact.", price: 15.0, imageName: "fugujiejigedou", tags: ["Retro", "Fighting", "2P"], category: "Arcade", rating: 4.5, rentals: 890),
        Device(name: "Dance Machine 2077", description: "Latest generation dance machine, neon light show.", price: 30.0, imageName: "tiaowuji", tags: ["Music", "Dance", "Party"], category: "Music", isHot: true, rating: 4.7, rentals: 1200),
        Device(name: "Holo Shooting Range", description: "Holographic projection shooting game without glasses.", price: 60.0, imageName: "quanxishejichang", tags: ["Shooting", "Holo", "Action"], category: "Shooting", isHot: true, rating: 5.0, rentals: 540),
        Device(name: "Claw Machine King", description: "Joy of winning every time, rich variety of dolls.", price: 5.0, imageName: "zhuawawazhiwang", tags: ["Casual", "Collection", "Couple"], category: "Casual", rating: 4.3, rentals: 5600),
        Device(name: "Basketball Machine", description: "Classic shooting game, challenge the high score.", price: 10.0, imageName: "lanqiutoulanji", tags: ["Sports", "Competition"], category: "Sports", rating: 4.6, rentals: 3200),
        Device(name: "Speed Moto", description: "Real leaning cornering experience, fast and furious.", price: 45.0, imageName: "jisumotuo", tags: ["Racing", "Moto"], category: "Racing", rating: 4.7, rentals: 980),
        Device(name: "Zombie Hunter", description: "Light gun shooting, eliminate the zombie tide.", price: 35.0, imageName: "jiangshilieshou", tags: ["Shooting", "Horror", "Co-op"], category: "Shooting", rating: 4.5, rentals: 750),
        Device(name: "Taiko Master", description: "Beat the Taiko drum, feel the festival atmosphere.", price: 20.0, imageName: "taigudaren", tags: ["Music", "Rhythm", "Cute"], category: "Music", rating: 4.8, rentals: 2100),
        Device(name: "Polar Skiing", description: "Indoor ski simulation, cool down your summer.", price: 55.0, imageName: "jidihuaxue", tags: ["Sports", "Skiing", "VR"], category: "Sports", isHot: true, rating: 4.9, rentals: 430),
        Device(name: "Air Hockey", description: "Tabletop competition, reaction speed contest.", price: 15.0, imageName: "kongzhongqugunqiu", tags: ["Competition", "2P"], category: "Casual", rating: 4.4, rentals: 1100),
        Device(name: "Power Hammer", description: "Test your strength, release stress.", price: 5.0, imageName: "qianglizhongchui", tags: ["Strength", "Stress Relief"], category: "Casual", rating: 4.2, rentals: 3400),
        Device(name: "Lucky Wheel", description: "Try your luck, win big prizes.", price: 10.0, imageName: "xingyunzhuanpan", tags: ["Gambling", "Luck"], category: "Casual", rating: 4.0, rentals: 8000),
        Device(name: "Kids Ball Pit", description: "Safe and hygienic children's play area.", price: 30.0, imageName: "ertongbobochi", tags: ["Kids", "Safe"], category: "Kids", rating: 4.7, rentals: 1500),
        Device(name: "Dart Machine", description: "Precision throwing, electronic scoring.", price: 20.0, imageName: "feibiaoji", tags: ["Competition", "Bar Style"], category: "Casual", rating: 4.5, rentals: 670),
        Device(name: "Billiards", description: "Standard American 8-ball, leisure time.", price: 40.0, imageName: "taiqiu", tags: ["Competition", "Leisure"], category: "Sports", rating: 4.6, rentals: 900),
        Device(name: "Retro Pinball", description: "Perfect combination of mechanical and electronic.", price: 15.0, imageName: "fukedanzhutai", tags: ["Retro", "Pinball"], category: "Arcade", rating: 4.4, rentals: 560),
        Device(name: "Fish Hunter", description: "Multiplayer stage, catch deep sea giants.", price: 25.0, imageName: "buyudaren", tags: ["Casual", "Multiplayer"], category: "Arcade", rating: 4.6, rentals: 1300),
        Device(name: "VR Roller Coaster", description: "Thrilling roller coaster experience without leaving home.", price: 45.0, imageName: "vrguoshanche", tags: ["VR", "Thrilling"], category: "VR", isHot: true, rating: 4.9, rentals: 2800)
    ]
}
