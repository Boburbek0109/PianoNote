//
//  NoteView.swift
//  PianoNote
//
//  Created by Bobur Sobirjanov on 10/7/25.
//

import SwiftUI
import AVFoundation

struct NoteView: View{
    var body: some View{
        ZStack{
            LinearGradient(colors: [.teal, .cyan, .green], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack(spacing: 30){
                ForEach(0..<7, id: \.self) { i in
                    ButtonView(width: 350 - CGFloat(i * 20), note: "note\(i + 1)")
                }
            }
        }
        .font(.title)
    }
}


#Preview {
    NoteView()
}



class AudioManager {
    static let shared = AudioManager()
    var player: AVAudioPlayer!
    
    func playSound(sounds: String) {
        guard let url = Bundle.main.url(forResource: sounds, withExtension: ".wav")
        else {
            return
        }
        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.play()
        }catch let error {
            print("error\(error)")
        }
    }
}
