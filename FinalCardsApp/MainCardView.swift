//
//  MainCardView.swift
//  FinalCardsApp
//
//  Created by reema  on 17/06/1447 AH.
//

import SwiftUI

struct MainCardView: View {
    let card: CardData

    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                RoundedRectangle(cornerRadius: 40)
                    .fill(Color.white)
                    .shadow(color: Color.black.opacity(0.25),
                            radius: 8, x: 0, y: 6)

                if let uiImage = card.image {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                        .padding(24)
                }

                // ممكن تحطين بلِيس هولدر هنا لو ما فيه صورة
            }
            .frame(width: 260, height: 260)

            Text(card.title)     // 👈 لازم يعرض العنوان
                .font(.system(size: 26, weight: .medium))
                .foregroundColor(.white)
        }
    }
}

