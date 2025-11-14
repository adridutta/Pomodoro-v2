//
//  ContentView.swift
//  Pomodoro v2
//
//  Created by Dutta,Adri on 8/23/25.
//

import SwiftUI
import AVKit
import AVFoundation


struct ContentView: View {
    @StateObject var viewModel = TimerSelectionViewModel()
    
    var body: some View {
        
        VStack {
            if(viewModel.navDestination == SELECTION_DESTINATION) {
                TimerSelection(viewModel: viewModel)
            }
            else {
                TimerView(viewModel: viewModel)
                VideoPlayerView(player: viewModel.avPlayerViewController).onAppear {
                    try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback)
                    try? AVAudioSession.sharedInstance().setActive(true)
                    viewModel.playPip()
                }.edgesIgnoringSafeArea(.all)
            }
        }
    }
}

struct VideoPlayerView: UIViewControllerRepresentable {
    let player: AVPlayerViewController
    
    
    func makeUIViewController(context: Context) -> AVPlayerViewController {
        let controller = AVPlayerViewController()
        controller.player = player.player
        controller.allowsPictureInPicturePlayback = true
        controller.canStartPictureInPictureAutomaticallyFromInline = true
        
        if let playerNotNull = controller.player {
            NotificationCenter.default.addObserver(context.coordinator,
                                                   selector: #selector(Coordinator.playerDidFinishPlaying),
                                                   name: .AVPlayerItemDidPlayToEndTime,
                                                   object: playerNotNull.currentItem)
        }
        
        return player
    }
    
    func updateUIViewController(_ uiViewController: UIViewControllerType, context: Context) {
        
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(player: player.player!)
    }
    
}

class Coordinator: NSObject {
    var player: AVPlayer
    init(player: AVPlayer) {self.player = player}
    
    @objc func playerDidFinishPlaying() {
        player.seek(to: .zero)
        player.play()
    }
}

#Preview {
    ContentView()
}
