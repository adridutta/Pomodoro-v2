//
//  ContentViewModel.swift
//  Pomodoro v2
//
//  Created by Dutta,Adri on 8/23/25.
//

import SwiftUI
import Combine
import Foundation
import AVFoundation
import UserNotifications
import AVKit

let SELECTION_DESTINATION: Int = 0
let TIMER_DESTINATION = 1



class TimerSelectionViewModel: ObservableObject {

    
    @Published var selectedTime: Int? = nil
    @Published var navDestination: Int = SELECTION_DESTINATION
    // HP: Convert to min/sec
    @Published var count: Int = 0
    var beepCount: Int = 0
    var scheduleStartTime = 0.0
    
    var pipPlayer: AVPlayer?
    var avPlayerViewController: AVPlayerViewController = AVPlayerViewController()
    
    private var player: AVAudioPlayer? = nil
    private var cancellable: AnyCancellable? = nil
    
    init() {
        UIApplication.shared.isIdleTimerDisabled = true
        setupPlayer()
        setupAVPlayerViewController()
    }
    
    func setHomeDestination() {
        navDestination = SELECTION_DESTINATION
    }
    
    func selectTime(time: Int) {
        selectedTime = time
        navDestination = TIMER_DESTINATION
        count = time * 60
        timerCountDown()
    }
    
    func scheduleNotification() {
        scheduleStartTime = Date().timeIntervalSince1970
        
        let content = UNMutableNotificationContent()
        content.title = "Timer"
        content.body = ""
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: Double(count), repeats: false)
        let request = UNNotificationRequest(identifier: "reminder", content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request) { error in }
        //pipPlayer?.play()
    }
    
    func cancelNotification() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["reminder"])
        count -= Int(Date().timeIntervalSince1970 - scheduleStartTime)
        //pipPlayer?.play()
    }
    
    func timerCountDown() {
        let startTime = count
        cancellable = Timer
            .publish(every: 1.0, on: .main, in: .common)
            .autoconnect()
            .scan(startTime) { count, _ in
                max(count - 1, 0)
            }
            .prefix(while:{$0 >= 0})
            .sink { [weak self] value in
                self?.count = value
                self?.beepCount += 1
                if(self?.beepCount == 120) {
                    //self?.playBeep()
                    self?.beepCount = 0
                }
                if(self?.count == 0) {
                    self?.cancellable?.cancel()
                    self?.cancellable = nil
                    self?.navDestination = SELECTION_DESTINATION
                }
            }
    }
    
    func playSound() {
        if let url = Bundle.main.url(forResource: "audio", withExtension: "mp3") {
            do {
                player = try AVAudioPlayer(contentsOf: url)
                player?.prepareToPlay()
                player?.play()
            } catch {}
        }
    }
    
    func playBeep() {
        if let url = Bundle.main.url(forResource: "vid2", withExtension: "mp3") {
            do {
                player = try AVAudioPlayer(contentsOf: url)
                player?.prepareToPlay()
                player?.play()
            } catch {}
        }
    }
    
    func stopSound() {
        player?.stop()
    }
    
    private func setupPlayer() {
        if let url = Bundle.main.url(forResource: "vid2", withExtension: "mp4") {
            do {
                pipPlayer = AVPlayer(url: url)
            }
        }
    }
    
    func playPip() {
        pipPlayer?.play()
    }
    
    private func setupAVPlayerViewController() {
        // Assign AVPlayer to AVPlayerViewController
        avPlayerViewController.player = pipPlayer
    }
}
