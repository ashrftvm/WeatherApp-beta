//
//  ContentView.swift
//  WeatherApp-beta
//
//  Created by Asharaf Ali on 15/09/2025.
//

import SwiftUI

struct ContentView: View {
    @Environment(\.colorScheme) var colorScheme
    @State private var isDaytime: Bool
    
    init(){
        _isDaytime = State(initialValue: ColorScheme.light == .light)
    }
    var body: some View {
        ZStack{
            BackgroundView(isDaytime: isDaytime)
            VStack{
                Text("Dubai, UAE")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                Image(systemName: isDaytime ? "sun.max.fill" : "moon.stars.fill")
                    .resizable()
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(isDaytime ? .yellow : .yellow, .orange)
                    .frame(width: 120, height: 120)
                Text("32°C")
                    .font(.system(size: 92))
                    .foregroundStyle(.white)
                HStack{
                    Text("H: 38°")
                        .foregroundStyle(.white)
                    Text("L: 21°")
                        .foregroundStyle(.white)
                }
                
                Spacer()
                
                VStack(spacing: 20){
                    Text("Clear Conditions tonight throughout the day till tomorrow morning.")
                        .foregroundStyle(.white)
                        .lineLimit(nil)
                        .padding(.top, 20)
                    Divider().foregroundStyle(.white)
                    HStack(spacing: 20){
                        IndividualDayView(dayValue: "Now", iconName: "sun.max.fill", temperature: "32")
                        IndividualDayView(dayValue: "17", iconName: "cloud.snow.fill", temperature: "10")
                        IndividualDayView(dayValue: "18", iconName: "sun.min.fill", temperature: "25")
                        IndividualDayView(dayValue: "19", iconName: "cloud.rain.fill", temperature: "16")
                        IndividualDayView(dayValue: "20", iconName: "sun.haze.fill", temperature: "32")
                        IndividualDayView(dayValue: "21", iconName: "sun.max.fill", temperature: "40")
                        IndividualDayView(dayValue: "22", iconName: "sun.max.fill", temperature: "45")
                        
                    }
                    .padding(.bottom, 20)
                }
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 15))
                .padding(.horizontal, 5)
                
                Spacer()
                
                Button(action: {
                    isDaytime.toggle()
                }) {
                    Label(isDaytime ? "Switch to Night Mode" : "Switch to Day Mode", systemImage: isDaytime ? "moon.stars.fill" : "sun.min.fill")
                }
                .buttonStyle(.bordered)
                .controlSize(.large)
                .tint(.white)
            }
            .onChange(of: colorScheme){ _, newScheme in
                isDaytime = (newScheme == .light)
            }
        }
    }
}

#Preview {
    ContentView()
}

struct BackgroundView: View {
    let isDaytime: Bool
    
    var body: some View {
        LinearGradient(colors: isDaytime ? [.indigo, .blue] : [.indigo, .black],
                       startPoint: .topLeading,
                       endPoint: .bottomTrailing)
            .ignoresSafeArea()
    }
}

struct IndividualDayView: View {
    let dayValue: String
    let iconName: String
    let temperature: String
    
    var body: some View {
        VStack{
            Text(dayValue)
                .font(.headline)
                .foregroundStyle(.white)
            Image(systemName: iconName)
                .resizable()
                .symbolRenderingMode(.palette)
                .foregroundStyle(.yellow, .white)
                .frame(width: 32, height: 32)
            Text("\(temperature)°C")
                .font(.subheadline)
                .foregroundStyle(.white)
        }
    }
}
