//
//  AudioRecorderService.swift
//  FinalCardsApp
//
//  Created by reema  on 15/06/1447 AH.
//
import AVFoundation

final class AudioRecorderService: NSObject, AVAudioPlayerDelegate {

    private var audioRecorder: AVAudioRecorder?
    private var audioPlayer: AVAudioPlayer?
    private var audioFilename: URL?
    private var onPlaybackFinish: (() -> Void)?

    override init() {
        super.init()
        setupAudioFileURL()
    }

    private func setupAudioFileURL() {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        audioFilename = docs.appendingPathComponent("cardRecording.m4a")
    }

    func requestPermission(completion: @escaping (Bool) -> Void) {
        AVAudioSession.sharedInstance().requestRecordPermission { granted in
            DispatchQueue.main.async { completion(granted) }
        }
    }

    func startRecording() throws {
        guard let url = audioFilename else { return }
        let session = AVAudioSession.sharedInstance()

        try session.setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker])
        try session.setActive(true)

        let settings: [String: Any] = [
            AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
            AVSampleRateKey: 12000,
            AVNumberOfChannelsKey: 1,
            AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
        ]

        audioRecorder = try AVAudioRecorder(url: url, settings: settings)
        audioRecorder?.record()
    }

    func stopRecording() {
        audioRecorder?.stop()
        audioRecorder = nil
    }

    func startPlayback(onFinish: @escaping () -> Void) throws {
        guard let url = audioFilename else { return }
        let session = AVAudioSession.sharedInstance()

        try session.setCategory(.playback, mode: .default, options: [.defaultToSpeaker])
        try session.setActive(true)

        audioPlayer = try AVAudioPlayer(contentsOf: url)
        audioPlayer?.delegate = self
        audioPlayer?.prepareToPlay()
        audioPlayer?.play()

        onPlaybackFinish = onFinish
    }

    func stopPlayback() {
        audioPlayer?.stop()
        audioPlayer = nil
    }

    func deleteRecording() {
        stopRecording()
        stopPlayback()
        if let url = audioFilename {
            try? FileManager.default.removeItem(at: url)
        }
    }

    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        DispatchQueue.main.async { self.onPlaybackFinish?() }
    }
}
