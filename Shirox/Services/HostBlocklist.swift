import Foundation

/// Compatibility shim for request/player call sites. This fork does not block destinations
/// based on content category or domain; URL validity and supported protocols remain enforced
/// by the actual networking and playback layers.
final class HostBlocklist {
    nonisolated(unsafe) static let shared = HostBlocklist()
    private init() {}

    func isBlocked(_ url: URL) -> Bool { false }
    func isBlocked(host: String) -> Bool { false }

    func loadIfNeeded(then loaded: (@Sendable () -> Void)? = nil) {
        loaded?()
    }
}
