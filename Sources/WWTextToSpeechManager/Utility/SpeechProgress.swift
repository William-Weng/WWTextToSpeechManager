//
//  SpeechProgress.swift
//  WWTextToSpeechManager
//
//  Created by William.Weng on 2026/8/17.
//

import Foundation

/// 語音播放進度資訊
public struct SpeechProgress {
    
    public let range: NSRange       // 目前即將播放的文字範圍
    public let text: String         // 目前即將播放的文字
    public let progress: Double     // 目前播放進度，範圍為 0.0...1.0
    public let fullText: String     // 原始語音文字
}
