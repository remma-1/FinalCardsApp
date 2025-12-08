//
//  AttachImageBox.swift
//  FinalCardsApp
//
//  Created by reema  on 15/06/1447 AH.
//
import SwiftUI

struct AttachImageBox: View {

    var image: UIImage?
    var onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            ZStack {
                RoundedRectangle(cornerRadius: 32)
                    .stroke(style: StrokeStyle(lineWidth: 2, dash: [7]))
                    .foregroundColor(Color(red: 175/255, green: 242/255, blue: 254/255))
                    .background(
                        RoundedRectangle(cornerRadius: 32)
                            .fill(Color(red: 191/255, green: 234/255, blue: 242/255).opacity(0.18))
                    )
                    .frame(width: 280, height: 240)

                if let image = image {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 260, height: 220)
                        .clipped()
                        .cornerRadius(24)
                } else {
                    VStack(spacing: 10) {
                        Image(systemName: "icloud.and.arrow.up")
                            .font(.system(size: 60))
                            .foregroundColor(Color(red: 175/255, green: 242/255, blue: 254/255))

                        Text("إرفاق/التقاط صورة")
                            .font(.system(size: 17))
                            .foregroundColor(Color(red: 175/255, green: 242/255, blue: 254/255))
                    }
                }
            }
        }
        .buttonStyle(.plain)
    }
}

