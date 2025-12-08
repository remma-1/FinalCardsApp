//
//  SentenceCardScreen.swift
//  add page
//
//  Created by reema  on 08/06/1447 AH.
//
import SwiftUI

struct SentenceCardScreen: View {
    @StateObject var viewModel = RecordVoiceViewModel()
    let sentence: String
    
    var body: some View {
        VStack {
            Text("اختر ضميرًا من القائمة")
                .font(.system(size: 32, weight: .medium))
                .foregroundColor(Color(red: 0/255, green: 28/255, blue: 57/255))
                .opacity(0.2)
                .padding(.top, 40)
            
            Spacer()
            
            SentenceCardView(
                viewModel: viewModel,
                sentence: sentence
            )
            .padding(.horizontal, 80)
            
            Spacer()
        }
        .environment(\.layoutDirection, .rightToLeft)
    }
}

#Preview {
    SentenceCardScreen(sentence: "جملة تجريبية")
}
