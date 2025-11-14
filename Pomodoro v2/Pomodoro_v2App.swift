//
//  Pomodoro_v2App.swift
//  Pomodoro v2
//
//  Created by Dutta,Adri on 8/23/25.
//

import Foundation
import SwiftUI
import UserNotifications

@main
struct Pomodoro_v2App: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @StateObject var viewModel = TimerSelectionViewModel()
    private let notificationHandler = NotificationHandler()

    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: viewModel).onAppear {
                notificationHandler.tapHandler = {
                    viewModel.playSound()
                    viewModel.setHomeDestination()
                }
                UNUserNotificationCenter.current().requestAuthorization(options:[.alert, .sound, .badge]) { granted, error in}
            }
        }
    }
}

class NotificationHandler: NSObject, UNUserNotificationCenterDelegate {
    var tapHandler: (() -> Void)?
    
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                didReceive response: UNNotificationResponse,
                                withCompletionHandler completionHandler: @escaping () -> Void) {
        tapHandler?()
        completionHandler()
    }
}
