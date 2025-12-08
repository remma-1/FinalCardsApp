import SwiftUI

struct SentenceCardView: View {
    @ObservedObject var viewModel: RecordVoiceViewModel
    let sentence: String
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 40)
                
            
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.25),
                        radius: 16, x: 0, y: 8)
                
            
            VStack(spacing: 0) {
                // العنوان أعلى الكارد
                Text("الجملة")
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(.black.opacity(0.7))
                    .padding(.top, 24)
                
                Spacer(minLength: 32)
                
                // نص الجملة في المنتصف
                Text(sentence)
                    .font(.system(size: 28, weight: .regular))
                    .foregroundColor(.black)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 80)
                
                Spacer(minLength: 32)
                
                // زر تشغيل الصوت (سماعة)
                Button {
                    viewModel.send(.playTapped)
                } label: {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [
                                        Color.white.opacity(0.9),
                                        Color(red: 191/255, green: 234/255, blue: 242/255)
                                    ],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .frame(width: 80, height: 80)
                            .shadow(color: Color.black.opacity(0.15),
                                    radius: 10, x: 0, y: 4)
                        
                        Image(systemName: "speaker.wave.2.fill")
                            .font(.system(size: 30))
                            .foregroundColor(.black)
                    }
                }
                .buttonStyle(.plain)
                .padding(.top, 8)
                
                Spacer()
                
                // زر رجوع
                FilledRoundedButton(
                    title: "رجوع",
                    isPrimary: true
                ) {
                    dismiss()
                }
                .frame(width: 280)
                .padding(.bottom, 32)
            }
        }
        .frame(maxWidth: 700, maxHeight: 520)
    }
}

#Preview {
    SentenceCardView(
        viewModel: RecordVoiceViewModel(),
        sentence: "أنا أحب التفاحة"
    )
}
