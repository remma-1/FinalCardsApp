import SwiftUI

struct SplashScreen: View {
    @State private var goToStart = false

    var body: some View {
        ZStack {
            BackgroundShapes()
                .ignoresSafeArea()

            Image("Logo")
                .resizable()
                .scaledToFit()
                .frame(width: 260, height: 260)

            // الانتقال
            NavigationLink("", destination: StartScreen(), isActive: $goToStart)
                .hidden()
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                goToStart = true
            }
        }
    }
}

#Preview {
    SplashScreen()
}
