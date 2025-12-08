import SwiftUI

struct StartScreen: View {
    var body: some View {
        NavigationStack {
            ZStack {
                BackgroundShapes()
                    .ignoresSafeArea()

                VStack {
                    Spacer()

                    Image("Logo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 260, height: 260)

                    Spacer()

                    NavigationLink {
                        MainScreen()
                    } label: {
                        Text("ابدأ")
                            .font(.system(size: 24, weight: .medium))
                            .foregroundColor(.darkBlue)
                            .padding(.horizontal, 80)
                            .padding(.vertical, 14)
                            .background(Color.lightBlue)
                            .cornerRadius(24)
                    }

                    Spacer(minLength: 100)
                }
            }
        }
    }
}

#Preview {
    StartScreen()
}
