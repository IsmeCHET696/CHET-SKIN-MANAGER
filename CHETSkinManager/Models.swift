import Foundation

struct Skin: Identifiable, Codable {
    let id: String
    let hero: String
    let name: String
    let rarity: String
    let imageName: String
}

struct SkinPackage: Identifiable {
    let id = UUID()
    let name: String
    let version: String
    let size: String
    var isInstalled: Bool
}

let sampleSkins: [Skin] = [
    .init(id: "001", hero: "Alucard", name: "Obsidian Blade", rarity: "Epic", imageName: ""),
    .init(id: "002", hero: "Miya", name: "Moonlight Archer", rarity: "Legend", imageName: ""),
    .init(id: "003", hero: "Gusion", name: "Cosmic Gleam", rarity: "Legend", imageName: ""),
    .init(id: "004", hero: "Layla", name: "Blue Specter", rarity: "Special", imageName: ""),
    .init(id: "005", hero: "Lancelot", name: "Floral Knight", rarity: "Epic", imageName: "")
]
