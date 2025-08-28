import UIKit
import SwiftUI

struct AdvancedWindmillView: View {
    @State private var rotationAngle: Double = 0.0
    
    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                Color.blue
                    .frame(maxHeight: .infinity)
                Color.yellow
                    .frame(maxHeight: .infinity)
            }
            .edgesIgnoringSafeArea(.all)
            
            Circle()
                .fill(
                    RadialGradient(
                        gradient: Gradient(colors: [Color.yellow.opacity(0.8), Color.orange.opacity(0.3), Color.clear]),
                        center: .center,
                        startRadius: 5,
                        endRadius: 150
                    )
                )
                .frame(width: 300, height: 300)
                .offset(x: UIScreen.main.bounds.width / 3, y: -UIScreen.main.bounds.height / 3)
                .blur(radius: 20)
                .opacity(0.7)
            
            VStack {
                Spacer()
                
                Rectangle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.gray.opacity(0.8), Color.gray.opacity(0.6)]),
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 30, height: 200)
                
                Rectangle()
                    .fill(Color.gray)
                    .frame(width: 80, height: 20)
            }
            .padding(.bottom, 20)
            
            AdvancedWindmillBlades()
                .offset(y: -100)
                .rotationEffect(.degrees(rotationAngle))
                .animation(
                    .linear(duration: 5)
                    .repeatForever(autoreverses: false),
                    value: rotationAngle
                )
        }
        .onAppear {
            self.rotationAngle = 360.0
        }
    }
}

struct AdvancedWindmillBlades: View {
    var body: some View {
        ZStack {
            Circle()
                .fill(Color.black.opacity(0.8))
                .frame(width: 15, height: 15)
            
            ForEach(0..<3) { index in
                Capsule()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [Color.white.opacity(0.9), Color.gray.opacity(0.7)]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 25, height: 120)
                    .offset(y: -60)
                    .rotationEffect(.degrees(Double(index) * 120))
            }
        }
    }
}

struct AdvancedWindmillView_Previews: PreviewProvider {
    static var previews: some View {
        AdvancedWindmillView()
    }
}
