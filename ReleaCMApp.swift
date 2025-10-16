import SwiftUI

@main
struct ReleaCMApp: App {
    @StateObject var vm = ReleaCMViewModel()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(vm)
        }
    }
}