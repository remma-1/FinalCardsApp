import SwiftUI

struct MainCardView: View {
    let card: CardData
    var onTap: () -> Void = {}

    var body: some View {
        ZStack {
            // الإطار الخارجي الأخضر
            RoundedRectangle(cornerRadius: 36)
                .fill(Color.clear)
                .overlay(
                    RoundedRectangle(cornerRadius: 36)
                        .stroke(
                            Color(red: 204/255, green: 235/255, blue: 184/255),
                            lineWidth: 4
                        )
                )

            // الكارد الأبيض الداخلي
            RoundedRectangle(cornerRadius: 32)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.12),
                        radius: 10, x: 0, y: 6)
                .padding(6)

            VStack(spacing: 8) {
                if let uiImage = card.image {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .padding(.horizontal, 32)
                        .padding(.top, 24)
                } else {
                    Color.clear
                        .frame(height: 140)
                }

                Spacer(minLength: 8)

                Text(card.title)
                    .font(.system(size: 22, weight: .regular))
                    .foregroundColor(.black)
                    .lineLimit(1)
                    .padding(.bottom, 18)
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .contentShape(Rectangle())
        .onTapGesture {
            onTap()
        }
    }
}

#Preview {
    MainCardView(
        card: CardData(
            title: "تفاحة",
            image: UIImage(named: "apple")
        )
    )
}
