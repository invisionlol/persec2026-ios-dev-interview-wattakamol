import XCTest
import Interview

final class Q5DescendingDigitsTests: XCTestCase {
    func testExamplesFromRequirement() {
        XCTAssertEqual(descendingDigits(of: 3008), 8300)
        XCTAssertEqual(descendingDigits(of: 1989), 9981)
        XCTAssertEqual(descendingDigits(of: 2679), 9762)
        XCTAssertEqual(descendingDigits(of: 9163), 9631)
    }

    func testSingleDigit() {
        XCTAssertEqual(descendingDigits(of: 7), 7)
        XCTAssertEqual(descendingDigits(of: 0), 0)
    }

    func testAllDigitsTheSame() {
        XCTAssertEqual(descendingDigits(of: 5555), 5555)
    }

    func testManyZeros() {
        XCTAssertEqual(descendingDigits(of: 100200), 210000)
        XCTAssertEqual(descendingDigits(of: 1000), 1000)
    }

    func testAlreadyDescending() {
        XCTAssertEqual(descendingDigits(of: 9631), 9631)
        XCTAssertEqual(descendingDigits(of: 4321), 4321)
    }

    func testLargestValueThatStillFits() {
        XCTAssertEqual(descendingDigits(of: 1_000_000_000_000_000_009), 9_100_000_000_000_000_000)
    }

    func testResultLargerThanIntMaxReturnsNil() {
        XCTAssertNil(descendingDigits(of: 1_999_999_999_999_999_999))
        XCTAssertNil(descendingDigits(of: Int.max))
    }

    func testNegativeNumberReturnsNil() {
        XCTAssertNil(descendingDigits(of: -123))
    }
}
