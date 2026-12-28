import XCTest
@testable import ReportKitUI

final class ReportTextTests: XCTestCase {
    func testChosenLanguageIsUsed() {
        for (asked, expected) in ["ko": "ko", "ko-KR": "ko", "ja-JP": "ja", "zh-Hans": "zh-Hans", "zh-Hans-CN": "zh-Hans",
                                  "zh-CN": "zh-Hans", "es-MX": "es", "fr-CA": "fr", "de": "de", "en-GB": "en"] {
            XCTAssertEqual(ReportText.words(for: asked), ReportText.all[expected], asked)
        }
    }

    func testLanguagesWithoutATranslationGetEnglish() {
        for asked in ["pt-BR", "zh-Hant", "zh-TW", "ru", "", "xx"] {
            XCTAssertEqual(ReportText.words(for: asked), ReportText.all["en"], asked)
        }
    }

    func testNoFieldIsEmptyOrLeftInKorean() {
        for (language, text) in ReportText.all {
            for case let (label?, value as String) in Mirror(reflecting: text).children {
                XCTAssertFalse(value.isEmpty, "\(language).\(label)")
                let hasHangul = value.unicodeScalars.contains { (0xAC00...0xD7A3).contains($0.value) }
                XCTAssertEqual(hasHangul, language == "ko", "\(language).\(label)")
            }
        }
    }
}
