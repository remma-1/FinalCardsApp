import SwiftUI
import Combine

final class CardsViewModel: ObservableObject {
    @Published var cards: [CardData] = []

    init() {
        // بطاقات جاهزة (زي التفاحة وغيره) لو حابة تبدأي بشي ثابت
        if let apple = UIImage(named: "apple"),
           let water = UIImage(named: "water"),
           let park = UIImage(named: "park"),
           let toilet = UIImage(named: "toilet") {
            cards = [
                CardData(title: "تفاحة", image: apple),
                CardData(title: "مويه",  image: water),
                CardData(title: "حديقة", image: park),
                CardData(title: "حمام",  image: toilet)
            ]
        }
    }

    func addCard(_ card: CardData) {
        cards.append(card)
    }
}
