import SwiftUI

struct MovingCircle: View {
    let color: Color
    let size: CGFloat
    let blur: CGFloat
    let animationDuration: Double
    let interval: Double
    
    @State private var xProgress = Double.random(in: 0...1)
    @State private var yProgress = Double.random(in: 0...1)
    
    var body: some View {
        GeometryReader { geo in
            color
                .frame(width: size, height: size)
                .clipShape(.circle)
                .blur(radius: blur)
                .position(
                    x: geo.size.width * xProgress,
                    y: geo.size.height * yProgress
                )
                .blendMode(.difference)
                .onAppear {
                    moveRandomly()
                }
        }
    }
    
    private func moveRandomly() {
        Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { _ in
            withAnimation(.easeInOut(duration: animationDuration)) {
                xProgress = Double.random(in: 0...1)
                yProgress = Double.random(in: 0...1)
            }
        }
    }
}
