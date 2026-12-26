import SwiftUI
import WidgetKit

/// iOS home-screen widget. Renders the snapshot the app wrote to the App Group
/// and sends every tap through the `pandoo://` handler, so the app stays the
/// only writer of list data.
///
/// Compiled into the `PandooWidget` app extension target; see ARCHITECTURE.md,
/// "Home-screen widgets".
struct PandooWidgetEntry: TimelineEntry {
  let date: Date
  let snapshot: WidgetSnapshot?
}

struct PandooWidgetProvider: TimelineProvider {
  func placeholder(in context: Context) -> PandooWidgetEntry {
    PandooWidgetEntry(date: Date(), snapshot: nil)
  }

  func getSnapshot(in context: Context, completion: @escaping (PandooWidgetEntry) -> Void) {
    completion(PandooWidgetEntry(date: Date(), snapshot: WidgetSnapshot.read()))
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<PandooWidgetEntry>) -> Void) {
    let entry = PandooWidgetEntry(date: Date(), snapshot: WidgetSnapshot.read())
    // The app calls WidgetCenter.reloadAllTimelines() on every write, which is
    // the real refresh path. This fallback only covers an app that stays
    // closed; WidgetKit throttles reloads, so 30 minutes is a floor.
    let next = Date().addingTimeInterval(30 * 60)
    completion(Timeline(entries: [entry], policy: .after(next)))
  }
}

struct PandooWidgetEntryView: View {
  let entry: PandooWidgetEntry

  var body: some View {
    VStack(alignment: .leading, spacing: 4) {
      if let snapshot = entry.snapshot {
        if let openUrl = URL(string: snapshot.openUri) {
          Link(destination: openUrl) {
            Text(snapshot.title)
              .font(.headline)
              .lineLimit(1)
          }
        } else {
          Text(snapshot.title)
            .font(.headline)
            .lineLimit(1)
        }
        if snapshot.items.isEmpty {
          Text("widget_empty_body")
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        ForEach(snapshot.items) { item in
          if let completeUrl = URL(string: item.completeUri) {
            Link(destination: completeUrl) {
              itemRow(item)
            }
          } else {
            itemRow(item)
          }
        }
      } else {
        Text("widget_empty_title").font(.headline)
        Text("widget_empty_body")
          .font(.caption)
          .foregroundStyle(.secondary)
      }
      Spacer(minLength: 0)
    }
    // A tapped row opens its own link; the rest of the widget opens the list.
    .widgetURL(entry.snapshot.flatMap { URL(string: $0.openUri) })
    .containerBackground(.fill.tertiary, for: .widget)
  }

  private func itemRow(_ item: WidgetSnapshot.Item) -> some View {
    Label(label(for: item), systemImage: "circle")
      .font(.caption)
      .lineLimit(1)
  }

  private func label(for item: WidgetSnapshot.Item) -> String {
    guard let due = item.due else { return item.text }
    return "\(item.text) - \(due.formatted(date: .abbreviated, time: .omitted))"
  }
}

struct PandooWidget: Widget {
  let kind = "PandooWidget"

  var body: some WidgetConfiguration {
    StaticConfiguration(kind: kind, provider: PandooWidgetProvider()) { entry in
      PandooWidgetEntryView(entry: entry)
    }
    .configurationDisplayName("Pandoo")
    .supportedFamilies([.systemMedium])
  }
}
