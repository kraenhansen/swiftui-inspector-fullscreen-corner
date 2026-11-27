import AppKit
import SwiftUI

@MainActor
final class AppDelegate: NSObject, NSApplicationDelegate {
  func applicationWillFinishLaunching(_ notification: Notification) {
    NSApp.setActivationPolicy(.regular)
  }

  func applicationDidFinishLaunching(_ notification: Notification) {
    NSApp.activate()
  }
}

@main
struct InspectorReproApp: App {
  @NSApplicationDelegateAdaptor(AppDelegate.self) private var delegate

  var body: some Scene {
    Window("Inspector Repro", id: "main") {
      NavigationSplitView {
        List(1..<6) { Text("Row \($0)") }
      } detail: {
        Text("Detail")
      }
      .inspector(isPresented: .constant(true)) {
        Text("Inspector")
      }
      .frame(minWidth: 640, minHeight: 400)
    }
  }
}
