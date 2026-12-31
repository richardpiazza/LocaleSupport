@testable import LocaleSupport
import Testing

struct LocalizationKeyStrategyTests {

    @Test func `Default Strategy`() {
        let strategy: LocalizationKeyStrategy = .default

        var key = strategy.key(from: "buttonTitleContinue", prefix: nil)
        #expect(key == "BUTTON_TITLE_CONTINUE")
        key = strategy.key(from: "buttonTitleContinue", prefix: "standard")
        #expect(key == "STANDARD_BUTTON_TITLE_CONTINUE")
        key = strategy.key(from: "button4Title", prefix: nil)
        #expect(key == "BUTTON_4_TITLE")
        key = strategy.key(from: "next", prefix: nil)
        #expect(key == "NEXT")
    }

    @Test func `Sequential Digits`() {
        var strategy: LocalizationKeyStrategy = .default

        var key = strategy.key(from: "button4Title", prefix: nil)
        #expect(key == "BUTTON_4_TITLE")
        key = strategy.key(from: "button44Title", prefix: nil)
        #expect(key == "BUTTON_44_TITLE")
        key = strategy.key(from: "button444Title", prefix: nil)
        #expect(key == "BUTTON_444_TITLE")

        strategy = LocalizationKeyStrategy(splitting: [.uppercaseCharacters])
        key = strategy.key(from: "button4Title", prefix: nil)
        #expect(key == "BUTTON4_TITLE")
        key = strategy.key(from: "button44Title", prefix: nil)
        #expect(key == "BUTTON44_TITLE")
        key = strategy.key(from: "button444Title", prefix: nil)
        #expect(key == "BUTTON444_TITLE")

        strategy = LocalizationKeyStrategy(splitting: [.anyDigit, .uppercaseCharacters])
        key = strategy.key(from: "button4Title", prefix: nil)
        #expect(key == "BUTTON_4_TITLE")
        key = strategy.key(from: "button44Title", prefix: nil)
        #expect(key == "BUTTON_4_4_TITLE")
        key = strategy.key(from: "button444Title", prefix: nil)
        #expect(key == "BUTTON_4_4_4_TITLE")
    }

    @Test func `Literal Separators`() {
        let grouped = LocalizationKeyStrategy(separator: "\\")
        #expect(grouped.key(from: "row42Value", prefix: "menu2Action") == #"MENU\2\ACTION\ROW\42\VALUE"#)

        let digits = LocalizationKeyStrategy(splitting: [.anyDigit], separator: "\\")
        #expect(digits.key(from: "row42", prefix: nil) == #"ROW\4\2"#)

        let dollars = LocalizationKeyStrategy(separator: "$")
        #expect(dollars.key(from: "row42Value", prefix: nil) == "ROW$42$VALUE")
    }
}
