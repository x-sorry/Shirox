import Combine
import Foundation

/// Compatibility shim for the existing search pipeline. Results are returned unchanged:
/// titles, genres, ratings and AniList metadata are not content-filtered by Shirox.
@MainActor
final class NSFWContentFilter: ObservableObject {
    static let shared = NSFWContentFilter()
    private init() {}

    func filter(_ items: [SearchItem], keyword: String) async -> [SearchItem] { items }
}
