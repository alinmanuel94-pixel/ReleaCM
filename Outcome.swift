import Foundation

enum Outcome: String, CaseIterable, Codable {
    case coin = "Coin"
    case chest = "Chest"
    case spin = "Spin"
    case raid = "Raid"
    case attack = "Attack"
    case shield = "Shield"
    case symbol = "Symbol"
}