//
//  MicrophoneMainButton.swift
//  FinalCardsApp
//
//  Created by reema  on 15/06/1447 AH.
//
import SwiftUI

struct MicrophoneMainButton: View {

    var isRecording: Bool
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(colors: [
                            Color.white.opacity(0.9),
                            Color(red: 191/255, green: 234/255, blue: 242/255)
                        ], startPoint: .top, endPoint: .bottom)
                    )
                    .frame(width: 96, height: 96)

                Image(systemName: "mic.fill")
                    .font(.system(size: 32))
                    .foregroundColor(isRecording ? .red : .black)
            }
        }
        .buttonStyle(.plain)
    }
}

