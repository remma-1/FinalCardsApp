import SwiftUI

struct BubbleView: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(size: 20))
            .foregroundColor(.black)
            .padding(.horizontal, 24)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.white)
                    .shadow(color: Color.black.opacity(0.12),
                            radius: 8, x: 0, y: 4)
            )
    }
}

#Preview {
    BubbleView(text: "مثال")
}
