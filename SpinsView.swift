import SwiftUI

struct SpinsView: View {
    @EnvironmentObject var vm: ReleaCMViewModel
    
    var body: some View {
        List(vm.history.suffix(300).reversed(), id: \.id) { e in
            HStack {
                Text("#\(e.index)").monospaced().foregroundColor(.secondary)
                Spacer()
                Text(e.outcome.rawValue).bold()
                if e.midCount == 2 { Text("2×").foregroundColor(.orange) }
                if e.midCount == 3 { Text("3×").foregroundColor(.red) }
            }
            .padding(.vertical, 4)
        }
        .navigationTitle("Spins")
    }
}