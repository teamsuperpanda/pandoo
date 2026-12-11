import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Foreground reminders and taps on them only reach the plugin while this
    // delegate is set before the app finishes launching.
    UNUserNotificationCenter.current().delegate = self
    excludeAppDataFromBackup()
    // Re-registers the App Shortcut phrases with Siri on every launch.
    OsIntents.updateShortcuts()
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  /// Pandoo data stays on this device. Exclude the Hive boxes in Documents from
  /// iCloud and computer backups so the privacy claim is true at OS level.
  /// Backups are the user's job through the in-app export.
  private func excludeAppDataFromBackup() {
    guard let documents = FileManager.default.urls(
      for: .documentDirectory,
      in: .userDomainMask
    ).first else { return }
    var url = documents
    var values = URLResourceValues()
    values.isExcludedFromBackup = true
    try? url.setResourceValues(values)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}
