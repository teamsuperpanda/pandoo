import AppIntents
import Foundation
import UIKit

// App Intents for Siri, Spotlight and the Shortcuts app. Every intent routes
// through the pandoo:// links that lib/core/deep_link.dart already parses, so
// the add, list and Today logic stays in Dart. Only the Read Today dialog needs
// a value back from the app, and it reads the today.txt summary that
// lib/services/today_snapshot_service.dart writes.
//
// Nothing here touches the network. The dialog strings are native English on
// purpose: the Flutter ARB files cannot localize an App Intent, and these are
// the only strings outside lib/l10n (see ARCHITECTURE.md, OS integration).

/// Builds the same links the Dart side registers. Percent-encoding is left to
/// URLComponents so a list name with spaces or punctuation survives.
enum OsIntentsLink {
  static func quickAdd(text: String) -> URL? {
    var components = URLComponents()
    components.scheme = "pandoo"
    components.host = "quick-add"
    components.queryItems = [URLQueryItem(name: "text", value: text)]
    return components.url
  }

  static func list(name: String) -> URL? {
    guard let encoded = name.addingPercentEncoding(
      withAllowedCharacters: .urlPathAllowed
    ) else { return nil }
    return URL(string: "pandoo://list/\(encoded)")
  }

  static let today = URL(string: "pandoo://today")
}

/// Reads the summary the app wrote beside its Hive boxes.
enum TodaySnapshot {
  static let fileName = "today.txt"

  static func text() -> String {
    guard
      let documents = FileManager.default.urls(
        for: .documentDirectory,
        in: .userDomainMask
      ).first,
      let summary = try? String(
        contentsOf: documents.appendingPathComponent(fileName),
        encoding: .utf8
      )
    else {
      return "Nothing is due today."
    }
    let trimmed = summary.trimmingCharacters(in: .whitespacesAndNewlines)
    return trimmed.isEmpty ? "Nothing is due today." : trimmed
  }
}

@available(iOS 16.0, *)
struct AddItemIntent: AppIntent {
  static var title: LocalizedStringResource = "Add item"
  static var description: IntentDescription? = IntentDescription(
    "Previews a new item in Pandoo without sending anything off the device."
  )
  static var openAppWhenRun: Bool = true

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
  static var openAppWhenRun: Bool = true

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
    let dialog = IntentDialog(LocalizedStringResource(stringLiteral: TodaySnapshot.text()))
    return .result(dialog: dialog)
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
          "Add a task in \(.applicationName)"
        ],
        shortTitle: "Add item",
        systemImageName: "plus.circle"
      ),
      AppShortcut(
        intent: OpenListIntent(),
        phrases: [
          "Open a list in \(.applicationName)",
          "Show a list in \(.applicationName)"
        ],
        shortTitle: "Open list",
        systemImageName: "list.bullet"
      ),
      AppShortcut(
        intent: ReadTodayIntent(),
        phrases: [
          "What is due today in \(.applicationName)",
          "Read today in \(.applicationName)"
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
