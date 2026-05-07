import Foundation

enum SpotifyHelper {
    private static let trackScript = """
    if application "Spotify" is running then
        tell application "Spotify"
            if player state is playing then
                return artist of current track & " - " & name of current track
            else
                return "__paused__"
            end if
        end tell
    end if
    """

    static func currentTitle() -> String {
        let raw = osascript(trackScript)
        switch raw {
        case "": return ""
        case "__paused__": return "♫ ▌▌"
        default:
            let text = raw.count > 45 ? String(raw.prefix(44)) + "…" : raw
            return "♫ " + text
        }
    }

    static func isPlaying() -> Bool {
        let result = osascript("""
        if application "Spotify" is running then
            tell application "Spotify" to return player state is playing
        end if
        """)
        return result == "true"
    }

    static func previousTrack() { run("tell application \"Spotify\" to previous track") }
    static func playPause()     { run("tell application \"Spotify\" to playpause") }
    static func nextTrack()     { run("tell application \"Spotify\" to next track") }

    // MARK: - Helpers

    @discardableResult
    private static func osascript(_ source: String) -> String {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/osascript")
        process.arguments = ["-e", source]
        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = Pipe()
        guard (try? process.run()) != nil else { return "" }
        process.waitUntilExit()
        return String(data: pipe.fileHandleForReading.readDataToEndOfFile(), encoding: .utf8)?
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
    }

    private static func run(_ source: String) {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/osascript")
        process.arguments = ["-e", source]
        process.standardOutput = Pipe()
        process.standardError = Pipe()
        try? process.run()
    }
}
