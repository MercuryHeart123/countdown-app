import Foundation

struct Countdown: Codable {
    var title: String
    var date: Date
}

public class SharedDataManager {

    public static let shared = SharedDataManager()

    private let userDefaults: UserDefaults?
    private let countdownKey = "countdownData"
    private let appGroupID = "group.com.yourname.countdown"

    private init() {
        userDefaults = UserDefaults(suiteName: appGroupID)
    }

    public func saveCountdown(_ countdown: Countdown) {
        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(countdown) {
            userDefaults?.set(encoded, forKey: countdownKey)
        }
    }

    public func getCountdown() -> Countdown? {
        if let savedData = userDefaults?.data(forKey: countdownKey) {
            let decoder = JSONDecoder()
            if let loadedCountdown = try? decoder.decode(Countdown.self, from: savedData) {
                return loadedCountdown
            }
        }
        return nil
    }

    public func clearCountdown() {
        userDefaults?.removeObject(forKey: countdownKey)
    }
}
