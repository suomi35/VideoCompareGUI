import XCTest
@testable import VideoCompareGUI

final class SettingsRoundTripTests: XCTestCase {
    func testRoundTrip() throws {
        var s = Settings()
        s.highDPI = true
        s.windowSizeMode = "fixed"
        s.windowWidth = "1280"
        s.filtersBoth = "scale=2:2"
        let data = try JSONEncoder().encode(s)
        let decoded = try JSONDecoder().decode(Settings.self, from: data)
        XCTAssertEqual(decoded, s)
    }

    func testLenientDecodeFillsMissingKeys() throws {
        // A save from an older build that lacks newer keys keeps its values.
        let old = #"{"highDPI": true, "filtersBoth": "scale=2:2"}"#.data(using: .utf8)!
        let decoded = try XCTUnwrap(Settings.decodeLenient(from: old))
        XCTAssertTrue(decoded.highDPI)
        XCTAssertEqual(decoded.filtersBoth, "scale=2:2")
        XCTAssertEqual(decoded.optionsFile, "")
        XCTAssertFalse(decoded.noAutoOptionsFile)
    }

    func testDefaultsDecode() throws {
        let s = Settings()
        let data = try JSONEncoder().encode(s)
        let decoded = try JSONDecoder().decode(Settings.self, from: data)
        XCTAssertEqual(decoded, s)
    }
}