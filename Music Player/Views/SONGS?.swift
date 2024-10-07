//
//  SONGS?.swift
//  Music Player
//
//  Created by Kai Becker on 07.10.24.
//
import AVFoundation
import Foundation

var audioPlayer: AVAudioPlayer?

func playSound(path: String) {

    let url = URL(fileURLWithPath: path)

    do {

        audioPlayer = try AVAudioPlayer(contentsOf: url)

        audioPlayer?.play()
    }

    catch {
        print("Fehler beim Abspielen des Sounds: \(error) --\(error.localizedDescription)")
    }
    
}

/*
 https://music.apple.com/us/album/lea/1310067089?i=1310067434&uo=4
 */
let TESTMARKUSLOVE: String = " https://music.apple.com/us/album/lea/1310067089?i=1310067434&uo=4"
