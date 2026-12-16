import XCTest
import Interview

final class Q6TribonacciTests: XCTestCase {
    func testSequencesFromRequirement() {
        XCTAssertEqual(tribonacci(signature: [1, 1, 1], count: 6), [1, 1, 1, 3, 5, 9])
        XCTAssertEqual(tribonacci(signature: [2, 3, 1], count: 6), [2, 3, 1, 6, 9, 16])
    }

    func testExamplesFromRequirement() {
        XCTAssertEqual(tribonacci(signature: [1, 3, 5], count: 5), [1, 3, 5, 9, 17])
        XCTAssertEqual(tribonacci(signature: [2, 2, 2], count: 3), [2, 2, 2])
        XCTAssertEqual(tribonacci(signature: [10, 10, 10], count: 4), [10, 10, 10, 30])
    }

    func testEmptySignatureTreatsMissingTermsAsZero() {
        XCTAssertEqual(tribonacci(signature: [], count: 5), [0, 0, 0, 0, 0])
    }

    func testShortSignatureTreatsMissingTermsAsZero() {
        XCTAssertEqual(tribonacci(signature: [1], count: 5), [1, 1, 2, 4, 7])
        XCTAssertEqual(tribonacci(signature: [1, 2], count: 5), [1, 2, 3, 6, 11])
    }

    func testCountSmallerThanSignatureTruncates() {
        XCTAssertEqual(tribonacci(signature: [1, 2, 3], count: 2), [1, 2])
    }

    func testZeroOrNegativeCountReturnsEmpty() {
        XCTAssertEqual(tribonacci(signature: [1, 2, 3], count: 0), [])
        XCTAssertEqual(tribonacci(signature: [1, 2, 3], count: -1), [])
        XCTAssertEqual(tribonacci(signature: [], count: 0), [])
    }

    func testNegativeTerms() {
        XCTAssertEqual(tribonacci(signature: [-1, 0, 1], count: 6), [-1, 0, 1, 0, 1, 2])
    }

    func testStopsBeforeOverflow() {
        XCTAssertEqual(
            tribonacci(signature: [Int.max, 0, 0], count: 10),
            [Int.max, 0, 0, Int.max, Int.max]
        )
    }

    func testLongSequenceStopsAtLastTermThatFitsInInt64() {
        let sequence = tribonacci(signature: [1, 1, 1], count: 200)

        // The 75th term of [1, 1, 1] is larger than Int64.max, so only 74 terms are returned.
        XCTAssertEqual(sequence.count, 74)
        XCTAssertEqual(Array(sequence.prefix(6)), [1, 1, 1, 3, 5, 9])
        XCTAssertEqual(sequence.last, 9_088_947_301_592_921_385)
    }
}
