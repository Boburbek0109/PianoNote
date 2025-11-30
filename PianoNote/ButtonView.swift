//
//  ButtonView.swift
//  PianoNote
//
//  Created by Bobur Sobirjanov on 10/8/25.
//

import SwiftUI
import Foundation

struct ButtonView: View{
    let width: CGFloat
    let note: String
    
    var body: some View{
        Button {
            AudioManager.shared.playSound(sounds: note)
        }label: {
            Text(note)
                .padding()
                .frame(width: width, height: 60)
                .glassEffect(.clear)
        }
    }
}
