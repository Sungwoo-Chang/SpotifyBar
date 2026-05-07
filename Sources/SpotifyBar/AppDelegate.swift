import AppKit

final class AppDelegate: NSObject, NSApplicationDelegate, NSMenuDelegate {
    private var statusItem: NSStatusItem!
    private var timer: Timer?
    private var controlsView: PlayerControlsView!
    private var playing = false

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.accessory)

        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)

        let menu = NSMenu()
        menu.delegate = self

        controlsView = PlayerControlsView()
        let controlsItem = NSMenuItem()
        controlsItem.view = controlsView
        menu.addItem(controlsItem)

        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "Quit SpotifyBar", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))

        statusItem.menu = menu

        refresh()
        timer = Timer.scheduledTimer(withTimeInterval: 5, repeats: true) { [weak self] _ in
            self?.refresh()
        }
    }

    func menuWillOpen(_ menu: NSMenu) {
        controlsView.setPlaying(playing)
    }

    private func refresh() {
        DispatchQueue.global(qos: .utility).async {
            let title   = SpotifyHelper.currentTitle()
            let playing = SpotifyHelper.isPlaying()
            DispatchQueue.main.async {
                self.statusItem.button?.title = title
                self.playing = playing
            }
        }
    }
}
