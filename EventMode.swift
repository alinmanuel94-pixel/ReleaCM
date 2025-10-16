import Foundation

enum EventMode: String, CaseIterable, Codable {
    case symbolFocus
    case raidMadness
    case attackMix

    var displayName: String {
        switch self {
        case .symbolFocus: return "Symbol Focus"
        case .raidMadness: return "Raid Madness"
        case .attackMix:   return "Attack / Mix"
        }
    }
}