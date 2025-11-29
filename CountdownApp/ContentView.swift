import SwiftUI
import WidgetKit

struct ContentView: View {
    @Environment(\.dismiss) var dismiss
    @State private var title: String = ""
    @State private var date: Date = Date()

    var body: some View {
        ZStack {
            Color(red: 16/255, green: 28/255, blue: 34/255).edgesIgnoringSafeArea(.all) // background-dark

            VStack {
                // Header
                HStack {
                    Button("Cancel") {
                        dismiss()
                    }
                        .foregroundColor(Color(red: 19/255, green: 164/255, blue: 236/255)) // primary color
                    Spacer()
                    Text("New Countdown").font(.headline)
                    Spacer()
                    Button("Save") {
                        saveCountdown()
                        dismiss()
                    }
                    .foregroundColor(Color(red: 19/255, green: 164/255, blue: 236/255)) // primary color
                    .font(.headline.bold())
                }
                .padding()
                .foregroundColor(.white)

                ScrollView {
                    VStack(spacing: 20) {
                        // Preview
                        VStack {
                            Text("Until")
                                .foregroundColor(.white.opacity(0.7))
                            Text(title.isEmpty ? "Event Title" : title)
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .foregroundColor(.white)

                            Text(date, style: .relative)
                                .foregroundColor(.white)
                                .padding(.top, 5)

                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.white.opacity(0.05))
                        .cornerRadius(12)

                        // Form
                        VStack(alignment: .leading, spacing: 15) {
                            Text("EVENT")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.7))

                            TextField("Trip to Japan", text: $title)
                                .padding()
                                .background(Color.white.opacity(0.05))
                                .cornerRadius(8)
                                .foregroundColor(.white)

                            Text("DATE & TIME")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.7))

                            DatePicker(
                                "Select Date",
                                selection: $date,
                                displayedComponents: [.date, .hourAndMinute]
                            )
                            .datePickerStyle(.graphical)
                            .padding()
                            .background(Color.white.opacity(0.05))
                            .cornerRadius(8)
                            .colorScheme(.dark)
                        }

                    }
                    .padding()
                }

                Spacer()

                Button(action: {
                    saveCountdown()
                    dismiss()
                }) {
                    Text("Save Countdown")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 19/255, green: 164/255, blue: 236/255))
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding()
            }
        }
        .onAppear {
            if let countdown = SharedDataManager.shared.getCountdown() {
                self.title = countdown.title
                self.date = countdown.date
            }
        }
    }

    private func saveCountdown() {
        let countdown = Countdown(title: title, date: date)
        SharedDataManager.shared.saveCountdown(countdown)
        WidgetCenter.shared.reloadAllTimelines()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
