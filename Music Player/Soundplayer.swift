//
//  Soundplayer.swift
//  Music Player
//
//  Created by Kai Becker on 08.10.24.
//
import SwiftData
import Foundation
import AVFoundation

class SoundManager {
    var audioPlayer: AVPlayer?
    
    func playSound(sound: String){
        if let url = URL(string: sound) {
            self.audioPlayer = AVPlayer(url: url)
        }
    }
}
