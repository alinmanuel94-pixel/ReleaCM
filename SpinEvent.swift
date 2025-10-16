import Foundation

struct SpinEvent: Codable, Identifiable {
    let id = UUID()
    let index: Int
    let outcome: Outcome
    let row1: [Outcome]
    let row2: [Outcome] // middle (important)
    let row3: [Outcome]

    var midCount: Int {
        row2.filter { $0 == outcome }.count
    }
    var is3x: Bool { midCount == 3 }
    var is2x: Bool { midCount == 2 }
    var teasing: Int {
        let s1 = row1.filter { $0 == outcome }.count
        let s3 = row3.filter { $0 == outcome }.count
        return (is3x ? 0 : (s1 + s3))
    }
}