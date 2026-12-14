import ActivityKit
import SwiftUI
import WidgetKit

struct PrayerLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: PrayerActivityAttributes.self) { context in
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text("NEXT PRAYER")
                        .font(.caption.bold())
                        .foregroundStyle(.white.opacity(0.7))

                    Text(context.state.prayerName)
                        .font(.title2.bold())
                        .foregroundStyle(.white)

                    Text(context.attributes.locationName)
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.7))
                }

                Spacer()

                Text(context.state.prayerTime, style: .timer)
                    .font(.title2.monospacedDigit())
                    .foregroundStyle(.yellow)
            }
            .padding()
            .activityBackgroundTint(
                Color(red: 0.035, green: 0.075, blue: 0.14)
            )
            .activitySystemActionForegroundColor(.white)

        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Text(context.state.prayerName)
                }

                DynamicIslandExpandedRegion(.trailing) {
                    Text(context.state.prayerTime, style: .timer)
                }

                DynamicIslandExpandedRegion(.bottom) {
                    Text("Next prayer • \(context.attributes.locationName)")
                }

            } compactLeading: {
                Image(systemName: "moon.stars.fill")

            } compactTrailing: {
                Text(context.state.prayerTime, style: .timer)

            } minimal: {
                Image(systemName: "moon.stars.fill")
            }
        }
    }
}
