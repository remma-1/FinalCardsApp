//
//  RecordingStatusView.swift
//  FinalCardsApp
//
//  Created by reema on 10/06/1447 AH.
//

import SwiftUI

struct RecordingStatusView: View {

    let isRecording: Bool
    let hasRecording: Bool

    var body: some View {
        Group {
            if isRecording {
                HStack(spacing: 6) {
                    Circle()
                        .fill(Color.red)
                        .frame(width: 10, height: 10)
                        .scaleEffect(1.2)
                        .animation(
                            .easeInOut(duration: 0.8)
                                .repeatForever(autoreverses: true),
                            value: isRecording
                        )

                    Text("جاري التسجيل…")
                        .foregroundColor(.red)
                        .font(.system(size: 14, weight: .medium))
                }
            } else if hasRecording {
                HStack(spacing: 6) {
                    Image(systemName: "waveform.circle.fill")
                        .foregroundColor(.green)

                    Text("تم تسجيل مقطع صوتي")
                        .foregroundColor(.green)
                        .font(.system(size: 14, weight: .medium))
                }
            } else {
                EmptyView()
            }
        }
    }
}
