import AppIntents
import Foundation
import UIKit

// App Intents for Siri, Spotlight and the Shortcuts app. Every intent routes
// through the pandoo:// links that lib/core/deep_link.dart already parses, so
// the add, list and Today logic stays in Dart. Only the Read Today dialog needs
// a value back from the app, and it reads the dated today.txt summary that
// lib/services/today_snapshot_service.dart writes.
//
// Nothing here touches the network. The dialog strings are native English on
// purpose: the Flutter ARB files cannot localize an App Intent, and these are
// the only strings outside lib/l10n (see ARCHITECTURE.md, OS integration).

/// Builds the same links the Dart side registers. Percent-encoding matches
/// Dart's `Uri(pathSegments:)`: a slash inside a list name stays inside the
/// single path segment instead of becoming a route separator.
enum OsIntentsLink {
  private static let listNameAllowed: CharacterSet = {
    var allowed = CharacterSet.urlPathAllowed
    allowed.remove(charactersIn: "/?#%")
    return allowed
  }()

  private static let queryValueAllowed = CharacterSet(
    charactersIn: "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_.~"
  )

  static func quickAdd(text: String) -> URL? {
    guard
      let encoded = text.addingPercentEncoding(
        withAllowedCharacters: queryValueAllowed
      )
    else { return nil }
    var components = URLComponents()
    components.scheme = "pandoo"
    components.host = "quick-add"
    // URLComponents.queryItems leaves "+" unencoded, but Dart's Uri reads it
    // as a space. Percent-encode the value instead so "+" round-trips as %2B.
    components.percentEncodedQuery = "text=\(encoded)"
    return components.url
  }

  static func list(name: String) -> URL? {
    guard
      let encoded = name.addingPercentEncoding(
        withAllowedCharacters: listNameAllowed
      ),
      !encoded.isEmpty
    else { return nil }
    return URL(string: "pandoo://list/\(encoded)")
  }
}

/// Reads the dated summary the app wrote beside its Hive boxes.
///
/// The first line is `date=YYYY-MM-DD` in the local calendar. A snapshot from
/// another day is rejected instead of answering the first Read Today of a new
/// day with yesterday's items.
enum TodaySnapshot {
  static let fileName = "today.txt"
  static let nothingDue = "Nothing is due today."
  static let stale = "Open Pandoo to refresh what is due today."

  static func text(now: Date = Date()) -> String {
    guard
      let documents = FileManager.default.urls(
        for: .documentDirectory,
        in: .userDomainMask
      ).first,
      let raw = try? String(
        contentsOf: documents.appendingPathComponent(fileName),
        encoding: .utf8
      )
    else {
      return nothingDue
    }
    var lines = raw.split(separator: "\n", omittingEmptySubsequences: false)
      .map(String.init)
    guard let stamp = lines.first else { return nothingDue }
    lines.removeFirst()
    guard stamp == "date=\(localDate(now))" else { return stale }
    let body = lines.joined(separator: "\n")
      .trimmingCharacters(in: .whitespacesAndNewlines)
    return body.isEmpty ? nothingDue : body
  }

  static func localDate(_ date: Date) -> String {
    // Dart writes the stamp with its proleptic Gregorian year; Calendar.current
    // could be Buddhist, Japanese or another calendar and never match it.
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = TimeZone.current
    let parts = calendar.dateComponents(
      [.year, .month, .day],
      from: date
    )
    return String(
      format: "%04d-%02d-%02d",
      parts.year ?? 0,
      parts.month ?? 0,
      parts.day ?? 0
    )
  }
}

@available(iOS 16.0, *)
struct AddItemIntent: AppIntent {
  static var title: LocalizedStringResource = "Add item"
  static var description: IntentDescription? = IntentDescription(
    "Previews a new item in Pandoo without sending anything off the device."
  )

  // Opening the link in perform launches the app with the quick-add preview.
  // Leave openAppWhenRun off so iOS does not also foreground the app without
  // the link and drop the preview.
  static var openAppWhenRun: Bool = false

  @Parameter(title: "Item")
  var text: String

  init() {}

  init(text: String) {
    self.text = text
  }

  static var parameterSummary: some ParameterSummary {
    Summary("Add \(\.$text)")
  }

  @MainActor
  func perform() async throws -> some IntentResult {
    if let url = OsIntentsLink.quickAdd(text: text) {
      _ = await UIApplication.shared.open(url)
    }
    return .result()
  }
}

@available(iOS 16.0, *)
struct OpenListIntent: AppIntent {
  static var title: LocalizedStringResource = "Open list"
  static var description: IntentDescription? = IntentDescription(
    "Opens a list in Pandoo by name."
  )
  static var openAppWhenRun: Bool = false

  @Parameter(title: "List")
  var listName: String

  init() {}

  init(listName: String) {
    self.listName = listName
  }

  static var parameterSummary: some ParameterSummary {
    Summary("Open \(\.$listName)")
  }

  @MainActor
  func perform() async throws -> some IntentResult {
    if let url = OsIntentsLink.list(name: listName) {
      _ = await UIApplication.shared.open(url)
    }
    return .result()
  }
}

@available(iOS 16.0, *)
struct ReadTodayIntent: AppIntent {
  static var title: LocalizedStringResource = "Read Today"
  static var description: IntentDescription? = IntentDescription(
    "Reads the items due today from on-device data."
  )
  static var openAppWhenRun: Bool = false

  init() {}

  @MainActor
  func perform() async throws -> some IntentResult & ProvidesDialog {
    return .result(dialog: "\(TodaySnapshot.text())")
  }
}

/// The phrases Siri understands offline. Phrases cannot carry a String
/// parameter, so the add and open intents ask for it instead.
@available(iOS 16.0, *)
struct PandooShortcuts: AppShortcutsProvider {
  static var appShortcuts: [AppShortcut] {
    return [
      AppShortcut(
        intent: AddItemIntent(),
        phrases: [
          "Add an item in \(.applicationName)",
          "Add a task in \(.applicationName)",
        ],
        shortTitle: "Add item",
        systemImageName: "plus.circle"
      ),
      AppShortcut(
        intent: OpenListIntent(),
        phrases: [
          "Open a list in \(.applicationName)",
          "Show a list in \(.applicationName)",
        ],
        shortTitle: "Open list",
        systemImageName: "list.bullet"
      ),
      AppShortcut(
        intent: ReadTodayIntent(),
        phrases: [
          "What is due today in \(.applicationName)",
          "Read today in \(.applicationName)",
        ],
        shortTitle: "Read Today",
        systemImageName: "calendar"
      ),
    ]
  }
}

/// Called once from AppDelegate so a changed phrase set reaches Siri.
enum OsIntents {
  static func updateShortcuts() {
    if #available(iOS 16.0, *) {
      PandooShortcuts.updateAppShortcutParameters()
    }
  }
}
