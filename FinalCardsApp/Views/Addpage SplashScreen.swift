import SwiftUI

/// شاشة البداية مع زر "ابدأ"
struct IntroSplashScreen: View {
    /// ينادينا زر "ابدأ" لما تضغطين عليه
    var onStart: () -> Void

    var body: some View {
        ZStack {
            // الخلفية البيج مع الأشكال (لو عندك BackgroundShapes مشتغل)
            BackgroundShapes()
                .ignoresSafeArea()

            VStack(spacing: 40) {
                // اللوقو في النص – غيّري "logo" لاسم الصورة اللي عندك في Assets
                Image("Logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 260, height: 260)

                Button {
                    // 👈 ما في أي تايمر، فقط لما تضغطين الزر
                    onStart()
                } label: {
                    Text("ابدأ")
                        .font(.custom("Rubik-Medium", size: 26)) // أو .system(size: 26, weight: .medium)
                        .foregroundColor(.darkBlue)
                        .padding(.horizontal, 80)
                        .padding(.vertical, 16)
                        .background(Color.lightBlue)
                        .cornerRadius(24)
                        .shadow(color: Color.black.opacity(0.15),
                                radius: 8, x: 0, y: 4)
                }
                .buttonStyle(.plain)
            }
        }
    }
}

#Preview {
    IntroSplashScreen(onStart: {})
}
