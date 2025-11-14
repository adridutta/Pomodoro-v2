//
//  AppDelegate.swift
//  Pomodoro v2
//
//  Created by Dutta,Adri on 11/7/25.
//

import UIKit
import AVFoundation

class AppDelegate: NSObject, UIApplicationDelegate {
    
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        UIApplication.shared.setMinimumBackgroundFetchInterval(60)
        configureAudioSession()
        return true
    }
    
    func configureLifeOrDeath() {
        var morningNoti = DateComponents()
        morningNoti.hour = 8
        morningNoti.minute = 0
        scheduleLifeOrDeath(time: morningNoti)
        
        var afternoonNoti = DateComponents()
        morningNoti.hour = 5
        morningNoti.minute = 0
        scheduleLifeOrDeath(time: afternoonNoti)
    }
    
    func configureAudioSession() {
        do {
            try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback)
            try? AVAudioSession.sharedInstance().setActive(true)
        }
    }
    
    func scheduleLifeOrDeath(time: DateComponents) {
        
        let content = UNMutableNotificationContent()
        content.title = "LIFE OR DEATH: ASK GPT FOR HELP"
        content.body = "Type HELP on GPT"
        content.sound = UNNotificationSound(named: UNNotificationSoundName("noti_sound.wav"))
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: time, repeats: true)
        let request = UNNotificationRequest(identifier: "reminder", content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request) { error in }
        //pipPlayer?.play()
    }
    
//    func application(_ application: UIApplication, performFetchWithCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
//        playSound()
//        completionHandler(.newData)
//    }
//    
//    func playSound() {
//        var player: AVAudioPlayer? = nil
//        if let url = Bundle.main.url(forResource: "vid2", withExtension: "mp3") {
//            do {
//                player = try AVAudioPlayer(contentsOf: url)
//                player?.prepareToPlay()
//                player?.play()
//            } catch {}
//        }
//    }
    
}
