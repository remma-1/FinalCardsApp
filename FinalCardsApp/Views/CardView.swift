import SwiftUI
import UIKit

struct CardView: View {
    @ObservedObject var viewModel: RecordVoiceViewModel

    var onClose: () -> Void = {}
    var onSaveCard: (CardData) -> Void = { _ in }

    @State private var showImagePicker = false
    @State private var showSourceDialog = false
    @State private var pickerSourceType: UIImagePickerController.SourceType = .photoLibrary

    @State private var showSavedAlert = false

    var body: some View {

        // 👇 هنا الكارد فقط بدون أي خلفية
        ZStack {
            RoundedRectangle(cornerRadius: 40)
                .fill(Color.white)

            VStack(spacing: 0) {

                Text("إضافة بطاقة")
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(.black.opacity(0.7))
                    .padding(.top, 33)

                AttachImageBox(
                    image: viewModel.state.selectedImage,
                    onTap: { showSourceDialog = true }
                )

                VStack(alignment: .trailing, spacing: 4) {
                    Text("اسم البطاقة")
                        .font(.system(size: 12))
                        .foregroundColor(.gray.opacity(0.7))

                    ZStack(alignment: .trailing) {
                        if viewModel.state.cardName.isEmpty {
                            Text("اسم البطاقة")
                                .font(.system(size: 13))
                                .foregroundColor(.gray.opacity(0.35))
                                .padding(.horizontal, 12)
                        }

                        TextField(
                            "",
                            text: Binding(
                                get: { viewModel.state.cardName },
                                set: { viewModel.send(.updateName($0)) }
                            )
                        )
                        .multilineTextAlignment(.trailing)
                        .padding(.horizontal, 12)
                    }
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.white)
                    )
                }
                .padding(.horizontal, 40)

                Divider()
                    .padding(.horizontal, 60)
                    .padding(.top, 20)

                Text("الرجاء تسجيل صوتك")
                    .font(.system(size: 24, weight: .semibold))
                    .foregroundColor(.black)
                    .padding(.top, 12)

                HStack(spacing: 28) {
                    CircularIconButton(
                        systemName: "trash",
                        iconColor: Color(red: 245/255, green: 84/255, blue: 84/255),
                        backgroundColor: Color(red: 1.0, green: 0.94, blue: 0.95),
                        size: 36
                    ) {
                        viewModel.send(.deleteTapped)
                    }
                    .opacity(viewModel.state.hasRecording ? 1 : 0.3)
                    .disabled(!viewModel.state.hasRecording)

                    MicrophoneMainButton(isRecording: viewModel.state.isRecording) {
                        viewModel.send(.recordTapped)
                    }

                    CircularIconButton(
                        systemName: viewModel.state.isPlaying ? "pause.fill" : "play.fill",
                        iconColor: .black,
                        backgroundColor: Color.white,
                        size: 36
                    ) {
                        viewModel.send(.playTapped)
                    }
                    .opacity(viewModel.state.hasRecording ? 1 : 0.3)
                    .disabled(!viewModel.state.hasRecording)
                }
                .padding(.top, 18)

                RecordingStatusView(
                    isRecording: viewModel.state.isRecording,
                    hasRecording: viewModel.state.hasRecording
                )
                .padding(.top, 4)

                Spacer()

                VStack(spacing: 12) {
                    FilledRoundedButton(
                        title: "حفظ البطاقة",
                        isPrimary: true
                    ) {
                        handleSaveCard()
                    }
                    .frame(width: 280)

                    FilledRoundedButton(
                        title: "إلغاء",
                        isPrimary: false
                    ) {
                        viewModel.send(.cancelTapped)
                        onClose()
                    }
                    .frame(width: 280)
                }
                .padding(.bottom, 32)
            }
        }
        .frame(width: 700, height: 550) // حجم الكارد فقط
        .fixedSize()
        .confirmationDialog("اختيار الصورة", isPresented: $showSourceDialog) {
            Button("اختيار من الألبوم") {
                pickerSourceType = .photoLibrary
                showImagePicker = true
            }
            Button("التقاط من الكاميرا") {
                pickerSourceType = UIImagePickerController.isSourceTypeAvailable(.camera) ? .camera : .photoLibrary
                showImagePicker = true
            }
            Button("إلغاء", role: .cancel) {}
        }
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(sourceType: pickerSourceType) { image in
                viewModel.send(.imageSelected(image))
            }
        }
        .alert("تم حفظ البطاقة", isPresented: $showSavedAlert) {
            Button("حسناً") { onClose() }
        } message: {
            Text("تم حفظ البطاقة بنجاح.")
        }
    }

    private func handleSaveCard() {
        let trimmedName = viewModel.state.cardName.trimmingCharacters(in: .whitespacesAndNewlines)
        let selectedImage = viewModel.state.selectedImage

        guard !trimmedName.isEmpty else { return }

        let newCard = CardData(title: trimmedName, image: selectedImage)

        onSaveCard(newCard)
        viewModel.send(.saveTapped)
        showSavedAlert = true
    }
}
// MARK: - Preview

#Preview {
    // لو عندك BackgroundShapes أو خلفية ثانية حابة تشوفينها مع الكارد حطيها هنا
    ZStack {
        Color(.systemGray5).ignoresSafeArea()   // بس عشان تشوفينه على خلفية قريبة من التصميم

        CardView(viewModel: RecordVoiceViewModel())
            .environment(\.layoutDirection, .rightToLeft) // للاتجاه من اليمين لليسار
    }
}
