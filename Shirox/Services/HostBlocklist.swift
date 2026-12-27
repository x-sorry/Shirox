import Foundation

/// Compatibility shim for request/player call sites. Production host-category blocking is
/// disabled in this fork; URL validity and supported protocols remain enforced by the actual
/// networking and playback layers.
final class HostBlocklist {
    nonisolated(unsafe) static let shared = HostBlocklist()

    // Explicit test seam only. Production never populates this set.
    private var testHosts: Set<String>?
    private init() {}

    func isBlocked(_ url: URL) -> Bool {
        guard let host = url.host else { return false }
        return isBlocked(host: host)
    }

    func isBlocked(host: String) -> Bool {
        testHosts?.contains(host.lowercased()) ?? false
    }

    func loadIfNeeded(then loaded: (@Sendable () -> Void)? = nil) {
        // No bundled host list is loaded or enforced in this fork.
        loaded?()
    }

    /// Test seam used by Cloudflare retry tests to avoid opening a real verification WebView.
    /// This does not load a list or enable any production filtering.
    static func loadForTesting(_ hosts: [String]) {
        shared.testHosts = Set(hosts.map { $0.lowercased() })
    }
}
