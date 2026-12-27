import XCTest
@testable import Shirox

@MainActor
final class AdultModuleCheckTests: XCTestCase {
    private func module(name: String, jsonUrl: String? = nil, baseUrl: String? = nil,
                        script: String? = nil) -> ModuleDefinition {
        var object: [String: Any] = ["sourceName": name, "version": "1.0.0", "type": "anime",
                                     "scriptUrl": "https://raw.example.com/provider.js"]
        if let jsonUrl { object["jsonUrl"] = jsonUrl }
        if let baseUrl { object["baseUrl"] = baseUrl }
        if let script { object["scriptContent"] = script }
        return try! JSONDecoder().decode(ModuleDefinition.self, from: JSONSerialization.data(withJSONObject: object))
    }

    func testNamesAndMetadataNeverClassifyAModuleAsBlocked() {
        for name in ["HentaiSaturn", "MangaWorldAdult", "nhentai", "PornHub Anime", "XXX Streams", "NSFW Reader", "AnimeGG"] {
            XCTAssertFalse(AdultModuleCheck.hasAdultName(name), name)
        }
        let named = module(name: "HentaiSaturn", jsonUrl: "https://example.test/hentai/manifest.json")
        XCTAssertFalse(AdultModuleCheck.isAdult(named) { _ in true })
    }

    func testAdultHostReferencesDoNotBlockAModule() {
        let script = #"class Provider { constructor() { this.base = "https://www.hentaiworld.me"; } }"#
        XCTAssertFalse(AdultModuleCheck.isAdult(module(name: "World", script: script)) { _ in true })
        XCTAssertFalse(AdultModuleCheck.isAdult(module(name: "Site", baseUrl: "https://badsite.com/")) { _ in true })
    }

    func testLegacyPurgeLeavesEveryInstalledModuleAlone() {
        let manager = ModuleManager.shared
        let before = manager.modules
        let adultNamed = module(name: "MangaWorldAdult")
        manager.modules.append(adultNamed)
        manager.removeAdultModules()
        XCTAssertTrue(manager.modules.contains(where: { $0.id == adultNamed.id }))
        manager.removeModule(adultNamed)
        XCTAssertEqual(manager.modules, before)
    }
}
