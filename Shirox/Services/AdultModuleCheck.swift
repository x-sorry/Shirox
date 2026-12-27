import Foundation

/// Content-rating metadata must never decide whether a source can be installed or retained.
/// Shirox Unrestricted deliberately accepts every module name, URL and reachable host.
enum AdultModuleCheck {
    static func hasAdultName(_ text: String) -> Bool { false }

    static func isAdult(_ module: ModuleDefinition, blockedHost: (String) -> Bool) -> Bool { false }
}
