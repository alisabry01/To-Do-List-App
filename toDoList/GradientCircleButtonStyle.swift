import SwiftUI

public struct GradientCircleButtonStyle: ButtonStyle {
    private let diameter: CGFloat
    
    public init(diameter: CGFloat) {
        self.diameter = diameter
    }
    
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(.white)
            .frame(width: diameter, height: diameter)
            .background {
                LinearGradient(colors: [.green, .mint], startPoint: .top, endPoint: .bottom)
            }
            .clipShape(Circle())
            .shadow(color: Color.black.opacity(0.15), radius: 3, x: 0, y: 2)
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .opacity(configuration.isPressed ? 0.85 : 1.0)
    }
}

#Preview {
    Button {
        // Action here
    } label: {
        Image(systemName: "plus")
            .font(.title)
    }
    .buttonStyle(GradientCircleButtonStyle(diameter: 50))
}
