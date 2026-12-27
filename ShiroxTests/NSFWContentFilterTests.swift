import XCTest
@testable import Shirox

@MainActor
final class NSFWContentFilterTests: XCTestCase {
    func testSearchResultsOfEveryRatingPassThroughUnchanged() async {
        let items = [
            SearchItem(title: "Ordinary title", image: "", href: "ordinary"),
            SearchItem(title: "Hentai title", image: "", href: "explicit"),
            SearchItem(title: "A title with an adult rating", image: "", href: "rated"),
        ]
        let result = await NSFWContentFilter.shared.filter(items, keyword: "hentai")
        XCTAssertEqual(result.map(\.href), ["ordinary", "explicit", "rated"])
        XCTAssertEqual(result.map(\.title), items.map(\.title))
    }
}
