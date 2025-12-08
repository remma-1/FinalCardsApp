//
//  CircularIconButton.swift
//  FinalCardsApp
//
//  Created by reema  on 15/06/1447 AH.
//
import SwiftUI

struct CircularIconButton: View {

    var systemName: String
    var iconColor: Color
    var backgroundColor: Color
    var size: CGFloat
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(backgroundColor)
                    .frame(width: size, height: size)

                Image(systemName: systemName)
                    .font(.system(size: size * 0.45))
                    .foregroundColor(iconColor)
            }
        }
        .buttonStyle(.plain)
    }
}

