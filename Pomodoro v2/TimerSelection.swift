//
//  TimerSelection.swift
//  Pomodoro v2
//
//  Created by Dutta,Adri on 8/23/25.
//

import SwiftUI

struct TimerSelection: View {
    
    @StateObject var viewModel = TimerSelectionViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            Text(String("Walk....Represent the people who sacrificed to bring you here...."))
            Text(String("Pilot's last fight blackhawk down"))
            Text(String("Task list")).onAppear{viewModel.playSound()}

            Button(action: {viewModel.selectTime(time: 5)}) {
                Text("5:00")
                    .font(.title)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .cornerRadius(10)
            }
            Button(action: {viewModel.selectTime(time: 25)}) {
                Text("25:00")
                    .font(.title)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .cornerRadius(10)
                    
            }
            Button(action: {viewModel.selectTime(time: 50)}) {
                Text("50:00")
                    .font(.title)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .cornerRadius(10)
                    
            }
        }
    }
}
