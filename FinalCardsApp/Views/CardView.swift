import SwiftUI
import UIKit

struct CardView: View {
    @ObservedObject var viewModel: RecordVoiceViewModel

    var onClose: () -> Void = {}
    var onSaveCard: (CardData) -> Void = { _ in }   // 👈 مهم لإرسال البطاقة للشاشة الرئيسية

    @State private var showImagePicker   = false
    @State private var showSourceDialog  = false
    @State private var pickerSourceType: UIImagePickerController.SourceType = .photoLibrary

    @State private var showSavedAlert = false

    var body: some View {
        ZStack {
            // خلفية كاملة بيضاء
            Color.white
                .ignoresSafeArea()

            // الكارد الأبيض
            ZStack {
                RoundedRectangle(cornerRadius: 40)
                    .fill(Color.white)

                VStack(spacing: 0) {

                    Text("إضافة بطاقة")
                        .font(.system(size: 16, weight: .regular))
                        .foregroundColor(.black.opacity(0.7))
                        .padding(.top, 24)

                    Spacer(minLength: 16)

                    // صورة
                    AttachImageBox(
                        image: viewModel.state.selectedImage,
                        onTap: { showSourceDialog = true }
                    )
                    .padding(.top, 8)

                    // اسم البطاقة
                    VStack(alignment: .trailing, spacing: 4) {
                        Text("اسم البطاقة")
                            .font(.system(size: 12))
                            .foregroundColor(.gray.opacity(0.7))

                        ZStack(alignment: .trailing) {
                            if viewModel.state.cardName.isEmpty {
                                Text("اسم البطاقة")
                                    .font(.system(size: 13, weight: .regular))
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
                        .padding(.vertical, 8)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.25), lineWidth: 1)
                        )
                    }
                    .padding(.top, 16)
                    .padding(.horizontal, 120)

                    // خط فاصل
                    Divider()
                        .padding(.horizontal, 120)
                        .padding(.top, 20)

                    // عنوان الصوت
                    Text("الرجاء تسجيل صوتك")
                        .font(.system(size: 24, weight: .semibold))
                        .foregroundColor(.black)
                        .padding(.top, 12)

                    // أزرار الصوت
                    HStack(spacing: 28) {
                        // حذف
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

                        // تسجيل
                        MicrophoneMainButton(isRecording: viewModel.state.isRecording) {
                            viewModel.send(.recordTapped)
                        }

                        // تشغيل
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

                    // أزرار الحفظ / الإلغاء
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
            .frame(width: 750, height: 560)
        }
        // اختيار مصدر الصورة
        .confirmationDialog("اختيار الصورة", isPresented: $showSourceDialog, titleVisibility: .visible) {
            Button("اختيار من الألبوم") {
                pickerSourceType = .photoLibrary
                showImagePicker = true
            }
            Button("التقاط من الكاميرا") {
                if UIImagePickerController.isSourceTypeAvailable(.camera) {
                    pickerSourceType = .camera
                } else {
                    pickerSourceType = .photoLibrary
                }
                showImagePicker = true
            }
            Button("إلغاء", role: .cancel) { }
        }
        // شيت الصورة
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(sourceType: pickerSourceType) { image in
                viewModel.send(.imageSelected(image))
            }
        }
        // تنبيه الحفظ
        .alert("تم حفظ البطاقة", isPresented: $showSavedAlert) {
            Button("حسناً") {
                onClose()
            }
        } message: {
            Text("تم حفظ البطاقة بنجاح.")
        }
    }

    // MARK: - حفظ البطاقة وإرسالها
    private func handleSaveCard() {
        // لو لسه يسجل، أوقفي التسجيل أول
        if viewModel.state.isRecording {
            viewModel.send(.recordTapped)
        }

        let trimmedName = viewModel.state.cardName
            .trimmingCharacters(in: .whitespacesAndNewlines)
        let selectedImage = viewModel.state.selectedImage

        guard !trimmedName.isEmpty else { return }

        let newCard = CardData(
            title: trimmedName,
            image: selectedImage,
            audioURL: viewModel.state.recordingURL   // 👈 أهم سطر
        )

        onSaveCard(newCard)
        viewModel.send(.saveTapped)
        showSavedAlert = true
    }
}
