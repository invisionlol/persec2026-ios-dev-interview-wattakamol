import XCTest
import Interview

final class Q4RomanNumeralsTests: XCTestCase {
    func testIntegerToRomanExamplesFromRequirement() {
        XCTAssertEqual(romanNumeral(from: 1989), "MCMLXXXIX")
        XCTAssertEqual(romanNumeral(from: 2000), "MM")
        XCTAssertEqual(romanNumeral(from: 68), "LXVIII")
        XCTAssertEqual(romanNumeral(from: 109), "CIX")
    }

    func testRomanToIntegerExamplesFromRequirement() {
        XCTAssertEqual(integer(fromRomanNumeral: "MCMLXXXIX"), 1989)
        XCTAssertEqual(integer(fromRomanNumeral: "MM"), 2000)
        XCTAssertEqual(integer(fromRomanNumeral: "LXVIII"), 68)
        XCTAssertEqual(integer(fromRomanNumeral: "CIX"), 109)
    }

    func testSubtractiveForms() {
        let subtractiveForms = [(4, "IV"), (9, "IX"), (40, "XL"), (90, "XC"), (400, "CD"), (900, "CM")]

        for (number, numeral) in subtractiveForms {
            XCTAssertEqual(romanNumeral(from: number), numeral)
            XCTAssertEqual(integer(fromRomanNumeral: numeral), number)
        }
    }

    func testLowerAndUpperBounds() {
        XCTAssertEqual(romanNumeral(from: 1), "I")
        XCTAssertEqual(romanNumeral(from: 3999), "MMMCMXCIX")
        XCTAssertEqual(integer(fromRomanNumeral: "I"), 1)
        XCTAssertEqual(integer(fromRomanNumeral: "MMMCMXCIX"), 3999)
    }

    func testOutOfRangeIntegerReturnsEmptyString() {
        XCTAssertEqual(romanNumeral(from: 0), "")
        XCTAssertEqual(romanNumeral(from: -1), "")
        XCTAssertEqual(romanNumeral(from: 4000), "")
        XCTAssertEqual(romanNumeral(from: Int.min), "")
    }

    func testInvalidRomanNumeralReturnsZero() {
        let invalidNumerals = ["IIII", "VV", "IC", "IL", "XM", "VX", "IIV", "IVI", "MMMM", "ABC", "X1", "xiv", " X"]

        for numeral in invalidNumerals {
            XCTAssertEqual(integer(fromRomanNumeral: numeral), 0, "\(numeral) should be invalid")
        }
    }

    func testEmptyStringReturnsZero() {
        XCTAssertEqual(integer(fromRomanNumeral: ""), 0)
    }

    func testRoundTripForWholeSupportedRange() {
        for number in 1...3999 {
            XCTAssertEqual(integer(fromRomanNumeral: romanNumeral(from: number)), number)
        }
    }
}
