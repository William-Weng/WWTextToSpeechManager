//
//  WWTextToSpeechManager.swift
//  WWTextToSpeechManager
//
//  Created by William.Weng on 2026/8/17.
//

import AVFoundation

/// 負責將文字轉換成語音播放
@MainActor
final public class WWTextToSpeechManager: NSObject {
    
    public var onStart: ((String) -> Void)?             // 語音開始播放時的回呼
    public var onProgress: ((SpeechProgress) -> Void)?  // 語音即將播放某段文字時的回呼
    public var onPause: ((String) -> Void)?             // 語音暫停時的回呼
    public var onContinue: ((String) -> Void)?          // 語音繼續播放時的回呼
    public var onFinish: ((String) -> Void)?            // 語音播放完成時的回呼
    public var onCancel: ((String) -> Void)?            // 語音播放被取消時的回呼
    
    private let synthesizer = AVSpeechSynthesizer()     // 語音合成器

    private let rate: Float                             // 語音播放速度
    private let pitchMultiplier: Float                  // 語音音調倍率
    private let volume: Float                           // 語音音量
    
    /// 建立文字轉語音管理器
    ///
    /// - Parameters:
    ///   - rate: 語音播放速度，預設為 `0.5`
    ///   - pitchMultiplier: 語音音調倍率，預設為 `1.0`
    ///   - volume: 語音音量，預設為 `1.0`
    ///   - usesCallback: 是否啟用 `AVSpeechSynthesizerDelegate` 回呼
    public init(rate: Float = 0.5, pitchMultiplier: Float = 1.0, volume: Float = 1.0, usesCallback: Bool = false) {
                
        self.rate = rate
        self.pitchMultiplier = pitchMultiplier
        self.volume = volume
        
        super.init()
        synthesizer.delegate = usesCallback ? self : nil
    }
}

// MARK: - 狀態
public extension WWTextToSpeechManager {
    
    /// 目前是否正在播放語音
    var isSpeaking: Bool { synthesizer.isSpeaking }
    
    /// 目前是否處於暫停狀態
    var isPaused: Bool { synthesizer.isPaused }
}

// MARK: - 播放控制
public extension WWTextToSpeechManager {
    
    /// 播放指定文字
    ///
    /// - Parameters:
    ///   - text: 要播放的文字
    ///   - language: 語言識別碼，例如 `en-US`、`zh-TW` 或 `ja-JP`
    func speak(text: String, language: String) {
        
        stop()
        
        let utterance = AVSpeechUtterance(string: text)
        
        utterance.rate = rate
        utterance.pitchMultiplier = pitchMultiplier
        utterance.volume = volume
        
        if let voice = AVSpeechSynthesisVoice(language: language) { utterance.voice = voice }
        synthesizer.speak(utterance)
    }
    
    /// 立即停止播放
    func stop() {
        guard synthesizer.isSpeaking else { return }
        synthesizer.stopSpeaking(at: .immediate)
    }
    
    /// 暫停播放
    func pause() {
        guard synthesizer.isSpeaking else { return }
        synthesizer.pauseSpeaking(at: .immediate)
    }
    
    /// 繼續播放
    func `continue`() {
        guard synthesizer.isPaused else { return }
        synthesizer.continueSpeaking()
    }
}

// MARK: - AVSpeechSynthesizerDelegate
extension WWTextToSpeechManager: AVSpeechSynthesizerDelegate {}
nonisolated
public extension WWTextToSpeechManager {
    
    /// 語音開始播放
    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didStart utterance: AVSpeechUtterance) {
        Task { @MainActor in onStart?(utterance.speechString) }
    }
    
    /// 語音暫停
    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didPause utterance: AVSpeechUtterance) {
        Task { @MainActor in onPause?(utterance.speechString) }
    }
    
    /// 語音繼續播放
    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didContinue utterance: AVSpeechUtterance) {
        Task { @MainActor in onContinue?(utterance.speechString) }
    }
    
    /// 語音播放完成
    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        Task { @MainActor in onFinish?(utterance.speechString) }
    }
    
    /// 語音播放被取消
    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didCancel utterance: AVSpeechUtterance) {
        Task { @MainActor in onCancel?(utterance.speechString) }
    }
    
    /// 語音即將播放某個文字範圍
    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, willSpeakRangeOfSpeechString characterRange: NSRange, utterance: AVSpeechUtterance) {
        
        let fullText = utterance.speechString as NSString
        
        guard NSMaxRange(characterRange) <= fullText.length else { return }
        let currentText = fullText.substring(with: characterRange)
        
        let progress: Double
        
        if fullText.length == 0 {
            progress = 1.0
        } else {
            progress = Double(NSMaxRange(characterRange)) / Double(fullText.length)
        }
        
        let speechProgress = SpeechProgress(range: characterRange, text: currentText, progress: progress, fullText: utterance.speechString)
        Task { @MainActor in onProgress?(speechProgress) }
    }
}
