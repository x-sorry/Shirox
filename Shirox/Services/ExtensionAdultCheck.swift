import Foundation

/// Repository and manifest ratings are metadata, not installation policy.
/// Keep the overloads so all supported extension formats share the same fail-open behaviour.
enum ExtensionAdultCheck {
    static func isAdult(entry: [String: Any]) -> Bool { false }
    static func isAdult(mana entry: [String: Any]) -> Bool { false }
    static func isAdult(stremio raw: [String: Any]) -> Bool { false }
}
