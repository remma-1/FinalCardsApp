import SwiftUI

struct RecordVoiceState {
    var cardName: String = ""
    var isRecording: Bool = false
    var isPlaying: Bool = false
    var hasRecording: Bool = false

    var selectedImage: UIImage? = nil

    // رابط ملف التسجيل الحالي
    var recordingURL: URL? = nil
}
