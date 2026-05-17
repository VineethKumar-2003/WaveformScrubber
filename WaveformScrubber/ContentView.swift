//
//  ContentView.swift
//  WaveformScrubber
//
//  Created by Vineeth Kumar G on 05/03/26.
//

import SwiftUI

struct ContentView: View {
    @State private var progress: CGFloat = 0.5
    var body: some View {
        NavigationStack {
            List {
                if let audioURL {
                    Section("Audio.wav") {
                        WaveformScrubber(url: audioURL, progress: $progress) { info in
                            print(info.duration)
                        } onGestureActive: { status in
                            
                        }
                        .frame(height: 60)
                    }
                }
                
                Slider(value: $progress)
            }
            .navigationTitle("Waveform Scrubber")
        }
    }
    
    var audioURL: URL? {
        Bundle.main.url(forResource: "Audio", withExtension: "wav")
    }
}

#Preview {
    ContentView()
}
