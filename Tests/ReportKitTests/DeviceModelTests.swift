import XCTest
@testable import ReportKit

final class DeviceModelTests: XCTestCase {
    func testKnownCodesBecomeNames() {
        for (code, name) in ["iPhone14,4": "iPhone 13 mini", "iPhone12,1": "iPhone 11", "iPhone18,4": "iPhone Air",
                             "iPad14,3-A": "iPad Pro (11-inch) (4th generation)", "iPad14,3": "iPad Pro (11-inch) (4th generation)"] {
            XCTAssertEqual(DeviceModel.name(code: code, kind: "iPhone"), name)
        }
    }

    func testUnknownModelsKeepTheirCode() {
        XCTAssertEqual(DeviceModel.name(code: "iPhone99,1", kind: "iPhone"), "iPhone99,1")
    }

    func testCodesThatNameNoModelFallBackToTheKind() {
        for code in ["arm64", "x86_64", "", "unknown"] {
            XCTAssertEqual(DeviceModel.name(code: code, kind: "iPad"), "iPad")
        }
    }

    func testEveryNameKeepsItsKind() {
        for (code, name) in DeviceModel.names {
            XCTAssertEqual(DeviceModel.kind(of: name), DeviceModel.kind(of: code), code)
        }
        XCTAssertEqual(DeviceModel.kind(of: "Mac"), "Mac")
        XCTAssertEqual(DeviceModel.kind(of: "unknown"), "unknown")
    }

    func testCurrentDevice() {
        let metadata = ReportMetadata.current(errorCodes: ["11"])
        XCTAssertEqual(metadata.errorCodes, "11")
        #if canImport(UIKit)
        XCTAssertNotEqual(metadata.device, metadata.deviceKind)
        XCTAssertTrue(metadata.storage?.hasSuffix("GB") == true)
        #else
        XCTAssertEqual(metadata.device, "Mac")
        XCTAssertNil(metadata.storage)
        #endif
    }

    func testFreeSpaceIsRoundedDown() {
        XCTAssertEqual(ReportMetadata.gigabytes(12_390_000_000), "12.3GB")
        XCTAssertEqual(ReportMetadata.gigabytes(99_999_999), "0.0GB")
        XCTAssertNil(ReportMetadata.gigabytes(-1))
    }
}
