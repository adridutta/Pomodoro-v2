//
//  Timer.swift
//  Pomodoro v2
//
//  Created by Dutta,Adri on 8/23/25.
//

import SwiftUI

struct TimerView: View {
    @Environment(\.scenePhase) private var scenePhase
    @StateObject var viewModel = TimerSelectionViewModel()
    
    var body: some View {
        VStack {
            Text(String(viewModel.count))
                .onAppear{viewModel.stopSound()}
            
        }.onChange(of: scenePhase) { oldPhase, newPhase in
            switch(newPhase) {
            case .active:
                viewModel.cancelNotification()
            case .inactive: fallthrough
            case .background:
                viewModel.scheduleNotification()
            default: viewModel.cancelNotification()
            }
        }
    }
}
