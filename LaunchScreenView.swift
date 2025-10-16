import SwiftUI

struct LaunchScreenView: View {
    @State private var appear = false
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.indigo, .black]),
                           startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack(spacing: 16) {
                Image(systemName: "sparkles")
                    .font(.system(size: 64, weight: .semibold))
                    .foregroundColor(.white)
                    .scaleEffect(appear ? 1 : 0.7)
                    .opacity(appear ? 1 : 0.5)
                    .animation(.easeOut(duration: 0.8), value: appear)
                
                Text("Relea CM")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .opacity(appear ? 1 : 0.0)
                    .animation(.easeOut(duration: 0.8).delay(0.1), value: appear)
                
                Text("Predictor & Alerts")
                    .foregroundColor(.white.opacity(0.9))
                    .opacity(appear ? 1 : 0.0)
                    .animation(.easeOut(duration: 0.8).delay(0.2), value: appear)
                
                ProgressView()
                    .progressViewStyle(.circular)
                    .tint(.white)
                    .scaleEffect(1.2)
                    .padding(.top, 12)
                    .opacity(appear ? 1 : 0.0)
                    .animation(.easeOut(duration: 0.8).delay(0.3), value: appear)
            }
            .padding()
        }
        .onAppear { appear = true }
    }
}