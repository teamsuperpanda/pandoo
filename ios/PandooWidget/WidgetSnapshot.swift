import Foundation

/// The data contract the app writes and both home-screen widgets read.
///
/// Dart renders it (lib/core/widget_snapshot.dart) and hands it to the app
/// target over the `pandoo/widget` channel; the app stores it in the App Group
/// defaults this file reads. Add this file to both the Runner and the widget
/// extension targets in Xcode.
struct WidgetSnapshot: Decodable {
  struct Item: Decodable, Identifiable {
    let id: String
    let text: String
    /// ISO-8601 UTC instant, or nil when the item has no due date.
    let due: Date?
    /// `pandoo://` link that completes the item.
    let completeUri: String
  }

  let title: String
  let openUri: String
  let items: [Item]

  /// The App Group the app and this extension share. It must match the
  /// entitlements of both targets.
  static let appGroup = "group.com.teamsuperpanda.pandoo"
  static let key = "snapshot"

  /// Nil when the app has not written yet, or the document is broken.
  static func read() -> WidgetSnapshot? {
    guard
      let defaults = UserDefaults(suiteName: appGroup),
      let json = defaults.string(forKey: key),
      let data = json.data(using: .utf8)
    else { return nil }
    let decoder = JSONDecoder()
    // Dart writes millisecond precision; the plain .iso8601 strategy rejects
    // fractional seconds.
    decoder.dateDecodingStrategy = .custom { decoder in
      let raw = try decoder.singleValueContainer().decode(String.self)
      let withFraction = ISO8601DateFormatter()
      withFraction.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
      if let date = withFraction.date(from: raw) { return date }
      let plain = ISO8601DateFormatter()
      plain.formatOptions = [.withInternetDateTime]
      guard let date = plain.date(from: raw) else {
        throw DecodingError.dataCorruptedError(
          in: try decoder.singleValueContainer(),
          debugDescription: "not an ISO-8601 instant: \(raw)"
        )
      }
      return date
    }
    return try? decoder.decode(WidgetSnapshot.self, from: data)
  }
}
