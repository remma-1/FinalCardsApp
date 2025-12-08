import SwiftUI

struct BubbleView: View {
    let text: String
    var onRemove: () -> Void

    init(text: String, onRemove: @escaping () -> Void) {
        self.text = text
        self.onRemove = onRemove
    }

    var body: some View {
        HStack(spacing: 8) {
            Text(text)
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(.white)

            Button(action: onRemove) {
                Image(systemName: "xmark")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.white)
                    .padding(6)
                    .background(Color.black.opacity(0.2))
                    .clipShape(Circle())
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
        .background(Color.lightBlue)
        .clipShape(Capsule())
    }
}

#Preview {
    VStack(spacing: 20) {
        BubbleView(text: "Noora") {}
        BubbleView(text: "Sample") {}
    }
    .padding()
    .background(Color.background.ignoresSafeArea())
}
