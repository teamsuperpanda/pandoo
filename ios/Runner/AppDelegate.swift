import Flutter
import UIKit
import UserNotifications
import WidgetKit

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
    registerWidgetChannel(engineBridge)
  }

  /// The home-screen widget's data contract: Dart hands over the snapshot JSON
  /// and this stores it in the App Group the widget extension reads, then asks
  /// WidgetKit to redraw. The App Group id must match the entitlements of both
  /// targets; see ARCHITECTURE.md, "Home-screen widgets".
  private func registerWidgetChannel(_ engineBridge: FlutterImplicitEngineBridge) {
    let channel = FlutterMethodChannel(
      name: "pandoo/widget",
      binaryMessenger: engineBridge.applicationRegistrar.messenger()
    )
    channel.setMethodCallHandler { call, result in
      guard call.method == "save" else {
        result(FlutterMethodNotImplemented)
        return
      }
      guard let json = call.arguments as? String else {
        result(FlutterError(code: "bad_args", message: "save expects the snapshot JSON", details: nil))
        return
      }
      guard let defaults = UserDefaults(suiteName: WidgetSnapshot.appGroup) else {
        result(FlutterError(code: "no_app_group", message: "the App Group is not configured", details: nil))
        return
      }
      defaults.set(json, forKey: WidgetSnapshot.key)
      if #available(iOS 14.0, *) {
        WidgetCenter.shared.reloadAllTimelines()
      }
      result(nil)
    }
  }
}
