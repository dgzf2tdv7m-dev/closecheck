import AppKit
import CloseCheckCore

@main
@MainActor
final class CloseCheckApp: NSObject, NSApplicationDelegate {
    private let statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
    private let monitor = SystemStatusMonitor()
    private let wakeLock = WakeLockController()
    private var latestReport: LidReadinessReport?

    static func main() {
        let app = NSApplication.shared
        let delegate = CloseCheckApp()
        app.delegate = delegate
        app.setActivationPolicy(.accessory)
        app.run()
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        configureStatusItem()
        refreshStatus()
    }

    private func configureStatusItem() {
        statusItem.button?.title = "CloseCheck"
        statusItem.button?.toolTip = "CloseCheck: check whether this Mac is ready before closing the lid"
        statusItem.menu = makeMenu()
    }

    private func makeMenu() -> NSMenu {
        let menu = NSMenu()
        let summary = NSMenuItem(title: "Checking...", action: nil, keyEquivalent: "")
        summary.tag = 100
        menu.addItem(summary)

        let details = NSMenuItem(title: "", action: nil, keyEquivalent: "")
        details.tag = 101
        menu.addItem(details)

        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "Refresh", action: #selector(refreshStatus), keyEquivalent: "r"))
        menu.addItem(NSMenuItem(title: "Keep Awake for 30 Minutes", action: #selector(enableWakeLock), keyEquivalent: "k"))
        menu.addItem(NSMenuItem(title: "Release Wake Lock", action: #selector(disableWakeLock), keyEquivalent: "u"))
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "Quit CloseCheck", action: #selector(quit), keyEquivalent: "q"))

        for item in menu.items where item.action != nil {
            item.target = self
        }
        return menu
    }

    @objc private func refreshStatus() {
        latestReport = LidReadinessEvaluator.evaluate(snapshot: monitor.snapshot())
        renderStatus()
    }

    @objc private func enableWakeLock() {
        do {
            try wakeLock.enable(duration: .minutes(30), reason: "CloseCheck temporary keep-awake session")
            refreshStatus()
        } catch {
            showAlert(title: "Could Not Keep Awake", message: error.localizedDescription)
        }
    }

    @objc private func disableWakeLock() {
        wakeLock.disable()
        refreshStatus()
    }

    @objc private func quit() {
        wakeLock.disable()
        NSApplication.shared.terminate(nil)
    }

    private func renderStatus() {
        guard let report = latestReport else { return }
        statusItem.button?.title = "\(report.badge) \(report.shortTitle)"

        let lockState = wakeLock.isEnabled ? "Wake lock: on" : "Wake lock: off"
        statusItem.menu?.item(withTag: 100)?.title = "\(report.badge) \(report.headline)"
        statusItem.menu?.item(withTag: 101)?.title = "\(report.reasons.joined(separator: " | ")) | \(lockState)"
    }

    private func showAlert(title: String, message: String) {
        let alert = NSAlert()
        alert.messageText = title
        alert.informativeText = message
        alert.alertStyle = .warning
        alert.runModal()
    }
}
