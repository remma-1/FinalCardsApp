import SwiftUI

struct CardData: Identifiable, Equatable {
    let id: UUID
    var title: String
    var image: UIImage?
    var audioURL: URL?

    init(
        id: UUID = UUID(),
        title: String,
        image: UIImage? = nil,
        audioURL: URL? = nil
    ) {
        self.id = id
        self.title = title
        self.image = image
        self.audioURL = audioURL
    }
}
