import Cocoa
import FlutterMacOS
import Sparkle

@main
class AppDelegate: FlutterAppDelegate {
  // Checks the appcast (SUFeedURL in Info.plist) on launch and every SUScheduledCheckInterval.
  private let updaterController = SPUStandardUpdaterController(
    startingUpdater: true, updaterDelegate: nil, userDriverDelegate: nil)

  override func applicationDidFinishLaunching(_ notification: Notification) {
    addCheckForUpdatesMenuItem()
    super.applicationDidFinishLaunching(notification)
  }

  override func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
    return true
  }

  override func applicationSupportsSecureRestorableState(_ app: NSApplication) -> Bool {
    return true
  }

  /// Inserts "Check for Updates…" right after "About" in the application menu.
  private func addCheckForUpdatesMenuItem() {
    guard let appMenu = applicationMenu ?? NSApp.mainMenu?.items.first?.submenu else { return }
    let item = NSMenuItem(
      title: "Check for Updates…",
      action: #selector(SPUStandardUpdaterController.checkForUpdates(_:)),
      keyEquivalent: "")
    item.target = updaterController
    appMenu.insertItem(item, at: min(1, appMenu.numberOfItems))
  }
}
