import XCTest
@testable import ReportKit

final class ReportFormLinkTests: XCTestCase {
    private func query(_ link: ReportLink) throws -> [String: String] {
        let components = try XCTUnwrap(URLComponents(url: link.url, resolvingAgainstBaseURL: false))
        return Dictionary(uniqueKeysWithValues: (components.queryItems ?? []).map { ($0.name, $0.value ?? "") })
    }

    func testLinkOpensTheFormWithOnlyTheFieldsItReads() throws {
        let metadata = ReportMetadata(
            version: "4.0 베타", build: "17", os: "iOS 18.6", device: "iPhone", diagnostics: "sample"
        )
        let link = try XCTUnwrap(ReportTargets.snapcart.report(metadata: metadata))

        XCTAssertTrue(link.url.absoluteString.hasPrefix("https://ninjaturtle.win/report?app=snapcart&"))
        XCTAssertEqual(link.fallbackText, link.url.absoluteString)
        XCTAssertEqual(
            try query(link),
            ["app": "snapcart", "version": "4.0 베타", "build": "17", "os": "iOS 18.6", "device": "iPhone"]
        )
    }

    func testEveryTargetSendsItsAppID() throws {
        for target in ReportTargets.all {
            let link = try XCTUnwrap(target.report(metadata: ReportMetadata(version: "1", build: "1", os: "", device: "")))
            let values = try query(link)
            XCTAssertEqual(values["app"], target.appID)
            XCTAssertEqual(values["os"], "unknown")
            XCTAssertEqual(values["device"], "unknown")
        }
    }

    func testPlusAndAmpersandSurviveFormDecoding() throws {
        let metadata = ReportMetadata(version: "1.0+2 & beta", build: "1", os: "macOS 15", device: "Mac")
        let link = try XCTUnwrap(ReportTargets.gnomon.report(metadata: metadata))
        XCTAssertTrue(link.url.absoluteString.contains("version=1.0%2B2%20%26%20beta&"))
    }
}
