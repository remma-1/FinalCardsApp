import SwiftUI
import Combine
import AVFoundation

final class CardsViewModel: ObservableObject {

    @Published var cards: [CardData] = [
        // هنا الكروت الجاهزة الافتراضية (تفاحة، مويا، ...).
        // تقدرين تخلينها فاضية وتضيفين لاحقاً من شاشة الإضافة.
    ]

    private var audioPlayer: AVAudioPlayer?

    func addCard(_ card: CardData) {
        cards.append(card)
    }

    func play(card: CardData) {
        guard let url = card.audioURL else {
            print("لا يوجد تسجيل لهذا الكرت")
            return
        }

        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.prepareToPlay()
            audioPlayer?.play()
        } catch {
            print("خطأ في تشغيل الصوت: \(error.localizedDescription)")
        }
    }
}
