import XCTest
@testable import Shirox

final class HostBlocklistTests: XCTestCase {
    func testPreviouslyBlockedHostsAreAllowedAtEveryRuntimeGate() {
        for host in ["badporn.com", "cdn.hentai.example", "streamtape.com", "anilist.co"] {
            let url = URL(string: "https://\(host)/video.m3u8")!
            XCTAssertFalse(HostBlocklist.shared.isBlocked(url), host)
            XCTAssertFalse(HostBlocklist.shared.isBlocked(host: host), host)
        }
    }

    func testLegacyLoadCompletesWithoutLoadingOrEnforcingAList() {
        let completed = expectation(description: "legacy callback")
        HostBlocklist.shared.loadIfNeeded { completed.fulfill() }
        wait(for: [completed], timeout: 1)
        XCTAssertFalse(HostBlocklist.shared.isBlocked(URL(string: "https://streamtape.com/video")!))
    }
}
