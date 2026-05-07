import AppKit

final class PlayerControlsView: NSView {
    private let playPauseBtn: NSButton = {
        let b = NSButton()
        b.title = "⏸"
        b.font = .systemFont(ofSize: 20)
        b.isBordered = false
        b.focusRingType = .none
        return b
    }()

    override init(frame: NSRect) {
        super.init(frame: NSRect(x: 0, y: 0, width: 200, height: 44))
        setup()
    }
    required init?(coder: NSCoder) { fatalError() }

    func setPlaying(_ isPlaying: Bool) {
        playPauseBtn.title = isPlaying ? "⏸" : "▶"
    }

    private func setup() {
        playPauseBtn.target = self
        playPauseBtn.action = #selector(tappedPlay)

        let stack = NSStackView(views: [
            makeBtn("⏮", #selector(tappedPrev)),
            playPauseBtn,
            makeBtn("⏭", #selector(tappedNext)),
        ])
        stack.orientation = .horizontal
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8),
            stack.topAnchor.constraint(equalTo: topAnchor),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor),
        ])
    }

    private func makeBtn(_ title: String, _ sel: Selector) -> NSButton {
        let b = NSButton()
        b.title = title
        b.font = .systemFont(ofSize: 20)
        b.isBordered = false
        b.focusRingType = .none
        b.target = self
        b.action = sel
        return b
    }

    @objc private func tappedPrev() {
        SpotifyHelper.previousTrack()
        enclosingMenuItem?.menu?.cancelTracking()
    }
    @objc private func tappedPlay() {
        SpotifyHelper.playPause()
        enclosingMenuItem?.menu?.cancelTracking()
    }
    @objc private func tappedNext() {
        SpotifyHelper.nextTrack()
        enclosingMenuItem?.menu?.cancelTracking()
    }
}
