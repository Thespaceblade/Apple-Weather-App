import SwiftUI

struct ContentView: View {

    struct Hour: Identifiable {
        let id = UUID()
        let label: String
        let temp: Int
        let symbol: String
    }
    struct Day: Identifiable {
        let id = UUID()
        let name: String
        let low: Int
        let high: Int
        let symbol: String
    }

    private let location = "Chapel Hill, NC"
    private let currentTemp = 72
    private let currentCond = "Partly Cloudy"
    private let currentSymbol = "cloud.sun.fill"

    private let hours: [Hour] = [
        .init(label: "Now", temp: 72, symbol: "cloud.sun.fill"),
        .init(label: "2 PM", temp: 73, symbol: "sun.max.fill"),
        .init(label: "3 PM", temp: 74, symbol: "sun.max.fill"),
        .init(label: "4 PM", temp: 73, symbol: "cloud.sun.fill"),
        .init(label: "5 PM", temp: 71, symbol: "cloud.fill"),
        .init(label: "6 PM", temp: 69, symbol: "cloud.drizzle.fill"),
        .init(label: "7 PM", temp: 66, symbol: "cloud.rain.fill")
    ]

    private let days: [Day] = [
        .init(name: "Tue", low: 58, high: 76, symbol: "cloud.sun.fill"),
        .init(name: "Wed", low: 56, high: 74, symbol: "cloud.fill"),
        .init(name: "Thu", low: 55, high: 73, symbol: "cloud.drizzle.fill"),
        .init(name: "Fri", low: 57, high: 77, symbol: "sun.max.fill"),
        .init(name: "Sat", low: 59, high: 78, symbol: "sun.max.fill"),
        .init(name: "Sun", low: 60, high: 79, symbol: "cloud.sun.fill"),
        .init(name: "Mon", low: 58, high: 75, symbol: "cloud.fill")
    ]

    var body: some View {
        ZStack {
            // Simple background
            LinearGradient(colors: [.indigo.opacity(0.9), .blue.opacity(0.9)],
                           startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 16) {

                    // Current weather card
                    VStack(alignment: .leading, spacing: 8) {
                        Text(location)
                            .font(.title2).bold()
                            .foregroundStyle(.white)

                        HStack(alignment: .firstTextBaseline, spacing: 12) {
                            Image(systemName: currentSymbol)
                                .font(.system(size: 40, weight: .semibold))
                                .symbolRenderingMode(.palette)
                                .foregroundStyle(.white, .blue.opacity(0.7))

                            Text("\(currentTemp)°")
                                .font(.system(size: 64, weight: .bold))
                                .foregroundStyle(.white)

                            Spacer()
                        }

                        Text(currentCond)
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.9))
                    }
                    .padding(20)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20))
                    .overlay(RoundedRectangle(cornerRadius: 20).stroke(.white.opacity(0.1)))
                    .shadow(radius: 10)

                    // Hourly forecast (horizontal scroll)
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Hourly Forecast")
                            .font(.headline)
                            .foregroundStyle(.white)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(hours) { h in
                                    HourCell(hour: h)
                                }
                            }
                            .padding(.horizontal, 4)
                        }
                    }
                    .padding(16)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.08)))

                    // 10-Day forecast
                    VStack(alignment: .leading, spacing: 10) {
                        Text("10-Day Forecast")
                            .font(.headline)
                            .foregroundStyle(.white)

                        VStack(spacing: 8) {
                            ForEach(days) { d in
                                DayRow(day: d)
                            }
                        }
                    }
                    .padding(16)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))
                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.08)))
                }
                .padding(20)
            }
        }
        .preferredColorScheme(.dark)
    }


    private struct HourCell: View {
        let hour: ContentView.Hour
        var body: some View {
            VStack(spacing: 8) {
                Text(hour.label)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.9))

                Image(systemName: hour.symbol)
                    .imageScale(.large)
                    .foregroundStyle(.white)

                Text("\(hour.temp)°")
                    .font(.subheadline).bold()
                    .foregroundStyle(.white)
            }
            .padding(.vertical, 10)
            .padding(.horizontal, 12)
            .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 14))
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(.white.opacity(0.08)))
        }
    }

    private struct DayRow: View {
        let day: ContentView.Day
        var body: some View {
            HStack {
                Text(day.name)
                    .frame(width: 54, alignment: .leading)
                Image(systemName: day.symbol)
                    .frame(width: 24)
                Spacer()
                Text("\(day.low)°")
                    .foregroundStyle(.white.opacity(0.8))
                Text("\(day.high)°")
                    .bold()
            }
            .font(.subheadline)
            .foregroundStyle(.white)
            .padding(.vertical, 6)
        }
    }
}

// Optional preview
#Preview {
    ContentView()
}
