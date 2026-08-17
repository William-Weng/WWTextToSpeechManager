//
//  ViewController.swift
//  Example
//
//  Created by William.Weng on 2025/10/29.
//

import UIKit
import WWTextToSpeechManager

final class ViewController: UIViewController {

    private let tts = WWTextToSpeechManager()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tts.speak(text: "Hello, World", language: "en-US")
    }
}
