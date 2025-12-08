//
//   RecordVoiceViewModel.swift
//  FinalCardsApp
//
//  Created by reema  on 15/06/1447 AH.
import SwiftUI
import Combine

final class RecordVoiceViewModel: ObservableObject {

    @Published private(set) var state = RecordVoiceState()
    private let audioService = AudioRecorderService()

    // MARK: - Intent Handling
    func send(_ intent: RecordVoiceIntent) {
        switch intent {
        case .updateName(let newName):
            state.cardName = newName

        case .recordTapped:
            handleRecordTapped()

        case .playTapped:
            handlePlayTapped()

        case .deleteTapped:
            handleDeleteTapped()

        case .saveTapped:
            handleSaveTapped()

        case .cancelTapped:
            handleCancelTapped()

        case .imageSelected(let image):
            state.selectedImage = image
        }
    }

    // MARK: - Recording
    private func handleRecordTapped() {
        if state.isRecording {
            // إيقاف التسجيل
            audioService.stopRecording()
            state.isRecording = false
            state.hasRecording = true
        } else {
            // طلب الإذن من المستخدم
            audioService.requestPermission { [weak self] granted in
                guard let self = self else { return }
                if granted {
                    do {
                        try self.audioService.startRecording()
                        self.state.isRecording = true
                        self.state.hasRecording = true
                    } catch {
                        print("Error: Failed to start recording →", error)
                    }
                } else {
                    print("Microphone permission denied")
                }
            }
        }
    }


    // MARK: - Playback
    private func handlePlayTapped() {
        guard state.hasRecording else { return }

        if state.isPlaying {
            audioService.stopPlayback()
            state.isPlaying = false
        } else {
            do {
                try audioService.startPlayback { [weak self] in
                    self?.state.isPlaying = false
                }
                state.isPlaying = true
            } catch {
                print("Error: Failed to play →", error)
            }
        }
    }


    // MARK: - Delete Recording
    private func handleDeleteTapped() {
        audioService.deleteRecording()
        state.isRecording = false
        state.isPlaying = false
        state.hasRecording = false
        state.selectedImage = nil
        state.cardName = ""
    }


    // MARK: - Save Card
    private func handleSaveTapped() {
        print("🎉 Saved card:")
        print("Name:", state.cardName)
        print("Has recording:", state.hasRecording)
        print("Has image:", state.selectedImage != nil)
    }


    // MARK: - Cancel
    private func handleCancelTapped() {
        state = RecordVoiceState()
    }
}

