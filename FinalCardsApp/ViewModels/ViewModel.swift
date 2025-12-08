//
//  ViewModel.swift
//  accApps
//
//
import SwiftUI
import Combine

enum CardType {
    case noun, name, verb
}

struct SelectedCard: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let type: CardType
}

class ViewModel: ObservableObject {
    
    // لاستخدامه في الشاشات مثل SconedMainScreen
    @Published var selectedName: String? = nil
    
    // الاختيارات المتعددة
    @Published var selectedNouns: [String] = []
    @Published var selectedNames: [String] = []
    @Published var selectedVerbs: [String] = []
    
    // بطاقات الجملة
    @Published var selectedCards: [SelectedCard] = []
    @Published var generatedSentence: String = ""
    
    // إضافة بطاقة عشوائية في مكان عشوائي
    func addCard(_ title: String, type: CardType) {
        let card = SelectedCard(title: title, type: type)
        let randomIndex = Int.random(in: 0...selectedCards.count)
        selectedCards.insert(card, at: randomIndex)
        
        // تحديث selectedName للشاشات القديمة
        selectedName = title
    }

    // إزالة بطاقة
    func removeCard(_ card: SelectedCard) {
        selectedCards.removeAll { $0.id == card.id }
        
        if selectedName == card.title {
            selectedName = nil
        }
    }
    
    // إنشاء الجملة
    func generateSentence() {
        generatedSentence = selectedCards.map { $0.title }.joined(separator: " ")
    }
}

