import ActivityKit
import Foundation

struct PrayerActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var prayerName: String
        var prayerTime: Date
    }

    var locationName: String
}
