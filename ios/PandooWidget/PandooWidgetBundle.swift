import SwiftUI
import WidgetKit

/// The widget extension's entry point. Add this target in Xcode; see
/// ARCHITECTURE.md, "Home-screen widgets".
@main
struct PandooWidgetBundle: WidgetBundle {
  var body: some Widget {
    PandooWidget()
  }
}
