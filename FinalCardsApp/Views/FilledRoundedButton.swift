//
//  FilledRoundedButton.swift
//  FinalCardsApp
//
//  Created by reema  on 15/06/1447 AH.
//
import SwiftUI

struct FilledRoundedButton: View {

    var title: String
    var isPrimary: Bool
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 20, weight: .medium))
                .foregroundColor(.black)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
                .background(
                    Capsule()
                        .fill(isPrimary ?
                              Color(red: 191/255, green: 234/255, blue: 242/255).opacity(0.8)
                              : Color.white
                        )
                        .overlay(
                            Capsule()
                                .stroke(isPrimary ? Color.clear : Color.gray.opacity(0.25),
                                        lineWidth: isPrimary ? 0 : 1)
                        )
                )
        }
        .buttonStyle(.plain)
    }
}

