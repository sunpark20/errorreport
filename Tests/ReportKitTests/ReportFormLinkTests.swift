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

    func testModelIsSentToTheForm() throws {
        let metadata = ReportMetadata(version: "1", build: "1", os: "iOS 18.6", device: "iPhone 13 mini")
        let link = try XCTUnwrap(ReportTargets.book.report(metadata: metadata))
        XCTAssertEqual(try query(link)["device"], "iPhone 13 mini")
        XCTAssertNil(link.url.fragment)
    }

    func testErrorCodesAndFreeSpaceStayOutOfTheQuery() throws {
        let metadata = ReportMetadata(
            version: "1", build: "1", os: "iOS 18.6", device: "iPhone",
            errorCodes: ["11", " 11 ", "", "a+b&c"], storage: "12.3GB"
        )
        let link = try XCTUnwrap(ReportTargets.book.report(metadata: metadata))
        XCTAssertEqual(Set(try query(link).keys), ["app", "version", "build", "os", "device"])
        XCTAssertTrue(link.url.absoluteString.hasSuffix("#errors=11,%20a%2Bb%26c&storage=12.3GB"), link.url.absoluteString)
    }

    func testErrorCodesAreLimited() {
        let metadata = ReportMetadata(version: "", build: "", os: "", device: "", errorCodes: (1...9).map(String.init))
        XCTAssertEqual(metadata.errorCodes, "1, 2, 3, 4, 5")
    }
}
