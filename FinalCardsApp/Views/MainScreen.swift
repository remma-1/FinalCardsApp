import SwiftUI

struct MainScreen: View {
    @State private var isPageLocked = false
    @State private var isArabic = true          // لتبديل اللغة
    @State private var showAddCardSheet = false // لفتح كارد الإضافة

    // ViewModel لتسجيل الصوت داخل CardView
    @StateObject private var recordVoiceViewModel = RecordVoiceViewModel()

    // MARK: - نصوص حسب اللغة
    private var titleText: String {
        isArabic ? "اختر من القائمة" : "Choose a Card"
    }

    private var addCardText: String {
        isArabic ? "إضافة بطاقة" : "Add a card"
    }

    private var lockButtonText: String {
        if isArabic {
            return isPageLocked ? "إلغاء قفل الصفحة" : "قفل الصفحة"
        } else {
            return isPageLocked ? "Unlock Page" : "Lock Page"
        }
    }

    private var languageToggleText: String {
        isArabic ? "English" : "العربية"
    }

    var body: some View {
        NavigationStack {
            ZStack {
                // الخلفية من الـ Assets
                Color.background
                    .ignoresSafeArea()
                
                // العنوان
                VStack {
                    Text(titleText)
                        .font(.custom("Rubik-Medium", size: 61))
                        .foregroundColor(.darkBlue)
                        .multilineTextAlignment(.center)
                        .padding(.top, 40)
                    
                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .padding(.horizontal, 80)
                
                // زر المنيو الزجاجي (٣ نقاط) + خياراته
                VStack {
                    HStack {
                        Spacer()
                        
                        Menu {
                            // ✅ خيار إضافة بطاقة: يفتح CardView
                            Button {
                                showAddCardSheet = true
                            } label: {
                                Label(addCardText, systemImage: "plus")
                            }
                            
                            Divider()
                            
                            // خيار قفل الصفحة
                            Button {
                                isPageLocked.toggle()
                            } label: {
                                Label(
                                    lockButtonText,
                                    systemImage: isPageLocked ? "lock.open" : "lock"
                                )
                            }
                            
                            Divider()
                            
                            // تبديل اللغة
                            Button {
                                isArabic.toggle()
                            } label: {
                                Label(languageToggleText, systemImage: "globe")
                            }
                            
                        } label: {
                            // شكل زر الـ ٣ نقاط (اللي يفتح المنيو)
                            Image(systemName: "ellipsis")
                                .rotationEffect(.degrees(180))
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.darkBlue)
                                .padding(10)
                                .background(Color.lightBlue)
                                .clipShape(Circle())
                        }
                    }
                    .padding(.top, 40)
                    .padding(.trailing, 40)
                    
                    Spacer()
                }
            }
        }
        .navigationBarBackButtonHidden(true)
                .environment(\.layoutDirection, isArabic ? .rightToLeft : .leftToRight)

                // MARK: - هنا فتح الكارد بدون أي خلفية رمادية
                .sheet(isPresented: $showAddCardSheet) {
                    ZStack {
                        Color.clear.ignoresSafeArea()   // ❌ بدون أي حدود أو لون رمادي

                        CardView(viewModel: recordVoiceViewModel)
                            .padding(.horizontal, 60)
                    }
                }
            }
        }

        #Preview {
            MainScreen()
        }
