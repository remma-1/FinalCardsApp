import SwiftUI

struct ContentView: View {
    @StateObject private var recordVM = RecordVoiceViewModel()
    @StateObject private var cardsVM  = CardsViewModel()
    @State private var showAddCard = false

    // شبكة 3 أعمدة
    private let columns = [
        GridItem(.flexible(), spacing: 40),
        GridItem(.flexible(), spacing: 40),
        GridItem(.flexible(), spacing: 40)
    ]
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack {
                Text("اختر من القائمة")
                    .font(.system(size: 40, weight: .medium))
                    .foregroundColor(Color(red: 0/255, green: 28/255, blue: 57/255))
                    .padding(.top, 40)
                
                Spacer()
                
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 40) {
                        ForEach(cardsVM.cards) { card in
                            MainCardView(card: card)
                        }
                    }
                    .padding(.horizontal, 80)
                    .padding(.top, 20)
                    .padding(.bottom, 40)
                }
                
                Spacer()
            }
            
            // زر إضافة بطاقة
            VStack {
                HStack {
                    Spacer()
                    Button {
                        withAnimation(.spring()) {
                            showAddCard = true
                        }
                    } label: {
                        Text("إضافة بطاقة")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.black)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 10)
                            .background(Color.white)
                            .cornerRadius(16)
                            .shadow(radius: 4)
                    }
                    .padding(.top, 40)
                    .padding(.trailing, 40)
                }
                Spacer()
            }
            
            // شاشة إضافة البطاقة
            if showAddCard {
                Color.black.opacity(0.5)
                    .ignoresSafeArea()

                CardView(
                    viewModel: recordVM,
                    onClose: {
                        withAnimation(.spring()) {
                            showAddCard = false
                        }
                    },
                    onSaveCard: { newCard in
                        // هنا تنضاف البطاقة فعليًا لليستة
                        cardsVM.addCard(newCard)
                    }
                )
                .frame(width: 750, height: 560)
                .transition(.scale.combined(with: .opacity))
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
    }
}

#Preview {
    ContentView()
}
