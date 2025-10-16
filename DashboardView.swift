import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var vm: ReleaCMViewModel
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.black.opacity(0.9), .blue.opacity(0.3)]),
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Relea CM")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .shadow(radius: 4)
                
                Text("Event: \(vm.mode.displayName)")
                    .foregroundColor(.white.opacity(0.9))
                
                VStack(alignment: .leading, spacing: 10) {
                    Text("P(3× in ≤3 spins): \(Int(vm.prediction * 100))%")
                        .font(.title3).bold().foregroundColor(.white)
                    ProgressView(value: vm.prediction)
                        .progressViewStyle(.linear)
                }
                .padding()
                .background(.ultraThinMaterial)
                .cornerRadius(16)
                
                HStack(spacing: 12) {
                    Button {
                        vm.addMockSpin()
                    } label: {
                        Label("Add Spin Sample", systemImage: "plus.circle.fill")
                    }
                    .buttonStyle(.borderedProminent)
                    
                    Button {
                        vm.reset()
                    } label: {
                        Label("Reset", systemImage: "arrow.counterclockwise")
                    }
                    .buttonStyle(.bordered)
                }
                
                Spacer()
            }
            .padding()
        }
        .onAppear {
            NotificationManager.shared.request()
        }
    }
}