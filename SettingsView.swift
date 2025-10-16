import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var vm: ReleaCMViewModel
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Event Mode")) {
                    Picker("Mode", selection: $vm.mode) {
                        ForEach(EventMode.allCases, id: \.self) { m in
                            Text(m.displayName).tag(m)
                        }
                    }
                }
                Section(header: Text("Alert Threshold")) {
                    Slider(value: $vm.alertThreshold, in: 0.5...0.95, step: 0.01)
                    HStack {
                        Text("Current")
                        Spacer()
                        Text("\(Int(vm.alertThreshold * 100))%").bold()
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}