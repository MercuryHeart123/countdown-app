import WidgetKit
import SwiftUI

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> SimpleEntry {
        SimpleEntry(date: Date(), countdown: Countdown(title: "My Event", date: Date().addingTimeInterval(3600)))
    }

    func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> ()) {
        let entry = SimpleEntry(date: Date(), countdown: SharedDataManager.shared.getCountdown())
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> ()) {
        var entries: [SimpleEntry] = []
        let countdown = SharedDataManager.shared.getCountdown()

        // Generate a timeline consisting of one entry that refreshes hourly.
        let currentDate = Date()
        for hourOffset in 0 ..< 5 {
            let entryDate = Calendar.current.date(byAdding: .hour, value: hourOffset, to: currentDate)!
            let entry = SimpleEntry(date: entryDate, countdown: countdown)
            entries.append(entry)
        }

        let timeline = Timeline(entries: entries, policy: .atEnd)
        completion(timeline)
    }
}

struct SimpleEntry: TimelineEntry {
    let date: Date
    let countdown: Countdown?
}

struct CountdownWidgetEntryView : View {
    var entry: Provider.Entry

    var body: some View {
        ZStack {
            Color(red: 16/255, green: 28/255, blue: 34/255).edgesIgnoringSafeArea(.all) // background-dark
            VStack {
                if let countdown = entry.countdown {
                    Text("Until")
                        .foregroundColor(.white.opacity(0.7))
                    Text(countdown.title)
                        .font(.headline)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)

                    Text(countdown.date, style: .timer)
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                } else {
                    Text("No Countdown Set")
                        .font(.headline)
                        .foregroundColor(.white)
                    Text("Please set a countdown in the app.")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.7))
                }
            }
            .padding()
        }
    }
}

@main
struct CountdownWidget: Widget {
    let kind: String = "CountdownWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            CountdownWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("My Countdown")
        .description("This is a widget that displays a countdown.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

struct CountdownWidget_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            CountdownWidgetEntryView(entry: SimpleEntry(date: Date(), countdown: Countdown(title: "Preview Event", date: Date().addingTimeInterval(7200))))
                .previewContext(WidgetPreviewContext(family: .systemSmall))

            CountdownWidgetEntryView(entry: SimpleEntry(date: Date(), countdown: nil))
                .previewContext(WidgetPreviewContext(family: .systemSmall))
        }
    }
}
