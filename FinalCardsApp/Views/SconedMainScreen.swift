import SwiftUI

// الشاشة الرئيسية الثانية
struct SconedMainScreen: View {
    @State private var isPageLocked = false
    @StateObject var viewModel = ViewModel()

    var body: some View {
        NavigationStack {
            ZStack {
                Color.AppPalette.background
                    .ignoresSafeArea()

                // العنوان في الأعلى
                VStack {
                    Text("اختر من القائمة")
                        .font(.custom("Rubik-Medium", size: 61))
                        .foregroundColor(Color.AppPalette.darkBlue)
                        .multilineTextAlignment(.center)
                        .padding(.top, 40)

                    Spacer()
                }
                .frame(maxWidth: .infinity,
                       maxHeight: .infinity,
                       alignment: .top)
                .padding(.horizontal, 80)

                // المحتوى الرئيسي
                VStack {
                    // زر المنيو
                    HStack {
                        Spacer()

                        Menu {
                            Button {
                                // لاحقاً: افتحي شيت إضافة بطاقة
                            } label: {
                                Label("إضافة بطاقة", systemImage: "plus")
                            }

                            Divider()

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
                                .foregroundColor(Color.AppPalette.darkBlue)
                                .padding(10)
                                .background(Color.AppPalette.lightBlue)
                                .clipShape(Circle())
                        }
                    }
                    .padding(40)

                    // قائمة الأسماء
                    NameList(viewModel: viewModel)

                    // الذهاب لقائمة الأفعال
                    NavigationLink("التالي") {
                        VerbList(viewModel: viewModel)
                    }
                    .padding(.top, 20)

                    Spacer()
                }
                .padding()
            }
            .navigationBarBackButtonHidden(true)
        }
    }
}

// MARK: - قائمة الأسماء

struct NameList: View {
    @ObservedObject var viewModel: ViewModel

    let names = ["Noora", "Jana", "Fatima", "Sara"]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                if let selected = viewModel.selectedName {
                    BubbleView(text: selected) {
                        viewModel.selectedName = nil
                    }
                } else {
                    Text("اختر اسم…")
                        .foregroundColor(.gray)
                        .padding(.leading, 16)
                }
                Spacer()
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color("Background"))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.3))
            )

            ForEach(names, id: \.self) { name in
                Button {
                    viewModel.selectedName = name
                } label: {
                    Text(name)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .background(Color.AppPalette.lightBlue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
        }
    }
}

// MARK: - قائمة الأفعال

struct VerbList: View {
    @ObservedObject var viewModel: ViewModel

    let verbs = ["Eat", "Walk", "Drink"]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                if let selected = viewModel.selectedName {
                    BubbleView(text: selected) {
                        viewModel.selectedName = nil
                    }
                } else {
                    Text("اختر فعل…")
                        .foregroundColor(.gray)
                        .padding(.leading, 16)
                }
                Spacer()
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color("Background"))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.3))
            )

            ForEach(verbs, id: \.self) { verb in
                Button {
                    // مبدئياً نستخدم selectedName كما هو متاح
                    viewModel.selectedName = verb
                } label: {
                    Text(verb)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .background(Color.AppPalette.lightBlue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }

            Spacer()
        }
        .padding()
        .navigationTitle("الأفعال")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct SconedMainHost: View {
    @StateObject var sentenceViewModel = ViewModel()          // ViewModel حق الجملة
    @State private var showAddCardSheet = false               // عشان نفتح كارد الإضافة
    
    var body: some View {
        NavigationStack {
            VStack {
                // ... محتوى الشاشة ...

                Button("إضافة بطاقة جديدة") {
                    showAddCardSheet = true
                }
                .padding()

                // مثال عرض الجملة المولدة
                Text(sentenceViewModel.generatedSentence)
                    .padding()
            }
            .sheet(isPresented: $showAddCardSheet) {
                CardView(
                    viewModel: RecordVoiceViewModel()
                )
            }
        }
    }
}
#Preview {
    SconedMainScreen()
}
