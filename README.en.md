[English](./README.en.md) | [正體中文](./README.md)

# [WWTextToSpeechManager](https://swiftpackageindex.com/William-Weng)

[![Swift-5.10](https://img.shields.io/badge/Swift-5.10-orange.svg)](https://developer.apple.com/swift/)
[![iOS-17.0](https://img.shields.io/badge/iOS-17.0-pink.svg?style=flat)](https://developer.apple.com/swift/)
![SPM](https://img.shields.io/badge/SPM-supported-brightgreen.svg)
![TAG](https://img.shields.io/github/v/tag/William-Weng/WWTextToSpeechManager)
[![LICENSE](https://img.shields.io/badge/LICENSE-MIT-yellow.svg?style=flat)](https://developer.apple.com/swift/)

`WWTextToSpeechManager` is a lightweight Swift text-to-speech utility that uses Apple's `AVSpeechSynthesizer` to convert text into spoken audio, making it ideal for iOS applications.

It supports multiple languages, playback controls, and optional speech event callbacks, allowing you to monitor when speech starts, pauses, resumes, finishes, or gets canceled, as well as tracking the currently spoken text range. This class is isolated with `@MainActor`, making it safe and ready for SwiftUI and Swift 6 concurrency checks.

## ✨ Features

- Convert text into spoken audio playback.
- Select voices using BCP 47 language tags, such as `en-US`, `zh-TW`, or `ja-JP`.
- Customize speech rate, pitch, and volume.
- Support for start, pause, resume, and stop controls.
- Check current status (whether audio is currently playing or paused).
- Optional enablement of speech event callbacks.
- Track the text range currently being spoken.
- Safe integration with the main thread UI.

## 📦 Installation

### Swift Package Manager

```bash
swift package add https://github.com/William-Weng/WWTextToSpeechManager.git
```

Or inside Xcode:

```
File → Add Packages → https://github.com/William-Weng/WWTextToSpeechManager.git
```

## 📌 Public Properties

| Property | Type | Description |
| --- | --- | --- |
| `range` | `SpeechProgress` | The `NSRange` of the text currently being spoken. |
| `text` | `SpeechProgress` | The text content contained within the current range. |
| `progress` | `SpeechProgress` | Estimated progress value between `0.0` and `1.0`. |
| `fullText` | `SpeechProgress` | The full text content of the speech. |

## 💡 Public APIs

| API | Type | Description |
| --- | --- | --- |
| `init(rate:pitchMultiplier:volume:usesCallback:)` | `WWTextToSpeechManager` | Initializes the text-to-speech manager. |

## 🏗️ Public Callbacks

| Callback | Description |
| --- | --- |
| `onStart: ((String) -> Void)?` | Triggered when speech playback starts. |
| `onProgress: ((SpeechProgress) -> Void)?` | Triggered when speech is about to speak a specific text segment. |
| `onPause: ((String) -> Void)?` | Triggered when speech playback is paused. |
| `onContinue: ((String) -> Void)?` | Triggered when speech playback resumes. |
| `onFinish: ((String) -> Void)?` | Triggered when speech playback finishes successfully. |
| `onCancel: ((String) -> Void)?` | Triggered when speech playback is canceled. |

## 🧪 Full Example

```swift
import UIKit
import WWTextToSpeechManager

final class ViewController: UIViewController {

    private let tts = WWTextToSpeechManager()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tts.speak(text: "Hello, World", language: "en-US")
    }
}
```
