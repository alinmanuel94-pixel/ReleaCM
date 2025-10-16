import SwiftUI

struct ContentView: View {
    @EnvironmentObject var vm: ReleaCMViewModel

    var body: some View {
        TabView {
            DashboardView()
                .tabItem { Label("Dashboard", systemImage: "waveform.path.ecg") }
            SpinsView()
                .tabItem { Label("Spins", systemImage: "list.bullet.rectangle") }
            SettingsView()
                .tabItem { Label("Settings", systemImage: "gearshape") }
        }
    }
}

struct DashboardView: View {
    @EnvironmentObject var vm: ReleaCMViewModel
    var body: some View {
        VStack(spacing: 16) {
            Text("Relea CM").font(.largeTitle).bold()
            Text("Event: \(vm.mode.displayName)")
            VStack(alignment: .leading, spacing: 8) {
                Text("P(3× in ≤3 spins): \(Int(vm.prediction * 100))%")
                ProgressView(value: vm.prediction)
            }
            .padding().background(.ultraThinMaterial).cornerRadius(12)
            HStack(spacing: 12) {
                Button("Add Spin Sample") { vm.addMockSpin() }
                    .buttonStyle(.borderedProminent)
                Button("Reset") { vm.reset() }
                    .buttonStyle(.bordered)
            }
            Spacer()
        }
        .padding()
        .onAppear {
            NotificationManager.shared.request()
        }
    }
}

struct SpinsView: View {
    @EnvironmentObject var vm: ReleaCMViewModel
    var body: some View {
        List(vm.history.suffix(200).reversed(), id: \.id) { e in
            HStack {
                Text("#\(e.index)").monospaced()
                Spacer()
                Text(e.outcome.rawValue).bold()
                if e.midCount == 2 { Text("2×").foregroundColor(.orange) }
                if e.midCount == 3 { Text("3×").foregroundColor(.red) }
            }
        }
    }
}

struct SettingsView: View {
    @EnvironmentObject var vm: ReleaCMViewModel
    var body: some View {
        Form {
            Picker("Event Mode", selection: $vm.mode) {
                ForEach(EventMode.allCases, id: \.self) { m in
                    Text(m.displayName).tag(m)
                }
            }
            Slider(value: $vm.alertThreshold, in: 0.5...0.95, step: 0.01) {
                Text("Alert Threshold")
            }
            Text("Current threshold: \(Int(vm.alertThreshold*100))%")
        }
    }
}