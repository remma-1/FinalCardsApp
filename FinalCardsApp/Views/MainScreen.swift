import SwiftUI

struct MainScreen: View {
    @State private var isPageLocked = false
    @StateObject private var recordVM = RecordVoiceViewModel()
    @StateObject private var cardsVM  = CardsViewModel()
    @State private var showAddCard = false

    // شبكة 3 أعمدة للكروت
    private let columns = [
        GridItem(.flexible(), spacing: 40),
        GridItem(.flexible(), spacing: 40),
        GridItem(.flexible(), spacing: 40)
    ]

    var body: some View {
        ZStack {
            // 👈 نفس خلفية Splash / Sign-in
            BackgroundShapes()
                .ignoresSafeArea()

            // طبقة فوق الخلفية علشان العناصر
            VStack {
                Text("اختر من القائمة")
                    .font(.system(size: 40, weight: .medium))
                    .foregroundColor(.darkBlue)
                    .multilineTextAlignment(.center)
                    .padding(.top, 40)

                Spacer()

                ScrollView {
                    LazyVGrid(columns: columns, spacing: 40) {
                        ForEach(cardsVM.cards) { card in
                            MainCardView(card: card) {
                                // تشغيل الصوت عند الضغط على البطاقة
                                cardsVM.play(card: card)
                            }
                        }
                    }
                    .padding(.horizontal, 80)
                    .padding(.top, 20)
                    .padding(.bottom, 40)
                }

                Spacer()
            }

            // زر المنيو (٣ نقاط) أعلى يمين – نفس الألوان القديمة
            VStack {
                HStack {
                    Spacer()

                    Menu {
                        // إضافة بطاقة
                        Button {
                            withAnimation(.spring()) {
                                showAddCard = true
                            }
                        } label: {
                            Label("إضافة بطاقة", systemImage: "plus")
                        }

                        Divider()

                        // قفل / إلغاء قفل الصفحة
                        Button {
                            isPageLocked.toggle()
                        } label: {
                            Label(
                                isPageLocked ? "إلغاء قفل الصفحة" : "قفل الصفحة",
                                systemImage: isPageLocked ? "lock.open" : "lock"
                            )
                        }
                    } label: {
                        Image(systemName: "ellipsis")
                            .rotationEffect(.degrees(180))
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.darkBlue)
                            .padding(10)
                            .background(Color.lightBlue)
                            .clipShape(Circle())
                    }
                    .padding(.top, 40)
                    .padding(.trailing, 40)
                }
                Spacer()
            }

            // شاشة إضافة بطاقة (CardView) كطبقة فوق
            if showAddCard {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()

                CardView(
                    viewModel: recordVM,
                    onClose: {
                        withAnimation(.spring()) {
                            showAddCard = false
                        }
                    },
                    onSaveCard: { newCard in
                        cardsVM.addCard(newCard)
                    }
                )
                .frame(width: 750, height: 560)
                .transition(.scale.combined(with: .opacity))
            }
        }
    }
}

#Preview {
    MainScreen()
}
