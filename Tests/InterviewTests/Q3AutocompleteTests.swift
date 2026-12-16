import XCTest
import Interview

final class Q3AutocompleteTests: XCTestCase {
    private let exampleItems = ["Mother", "Think", "Worthy", "Apple", "Android"]

    func testExampleFromRequirement() {
        XCTAssertEqual(autocomplete(search: "th", items: exampleItems, maxResult: 2), ["Think", "Mother"])
    }

    func testExampleWithoutLimitIncludesAllMatches() {
        XCTAssertEqual(
            autocomplete(search: "th", items: exampleItems, maxResult: 10),
            ["Think", "Mother", "Worthy"]
        )
    }

    func testAllThreePrioritiesKeepOriginalOrderWithinEachGroup() {
        let items = ["Bath", "Moth", "Mother", "Think", "Other", "Thought"]

        XCTAssertEqual(
            autocomplete(search: "th", items: items, maxResult: 10),
            ["Think", "Thought", "Mother", "Other", "Bath", "Moth"]
        )
    }

    func testSuffixMatchesComeLast() {
        XCTAssertEqual(
            autocomplete(search: "th", items: ["Bath", "Mother", "Thin"], maxResult: 3),
            ["Thin", "Mother", "Bath"]
        )
    }

    func testNoMatch() {
        XCTAssertEqual(autocomplete(search: "xyz", items: exampleItems, maxResult: 5), [])
    }

    func testZeroOrNegativeMaxResultReturnsEmpty() {
        XCTAssertEqual(autocomplete(search: "th", items: exampleItems, maxResult: 0), [])
        XCTAssertEqual(autocomplete(search: "th", items: exampleItems, maxResult: -1), [])
    }

    func testMaxResultLargerThanMatchCount() {
        XCTAssertEqual(
            autocomplete(search: "th", items: exampleItems, maxResult: 100),
            ["Think", "Mother", "Worthy"]
        )
    }

    func testEmptySearchReturnsEmpty() {
        XCTAssertEqual(autocomplete(search: "", items: exampleItems, maxResult: 5), [])
    }

    func testEmptyItems() {
        XCTAssertEqual(autocomplete(search: "th", items: [], maxResult: 5), [])
    }

    func testCaseInsensitiveMatchKeepsOriginalCasing() {
        XCTAssertEqual(
            autocomplete(search: "TH", items: ["worTH", "mOTHer", "THINK"], maxResult: 5),
            ["THINK", "mOTHer", "worTH"]
        )
    }

    func testExactMatchCountsAsPrefix() {
        XCTAssertEqual(
            autocomplete(search: "th", items: ["Bath", "Th", "th"], maxResult: 5),
            ["Th", "th", "Bath"]
        )
    }

    func testItemMatchingAtSeveralPositionsUsesHighestPriorityOnce() {
        // "Thoth" matches at the start and the end, "Earthpath" in the middle and at the end.
        XCTAssertEqual(
            autocomplete(search: "th", items: ["Bath", "Earthpath", "Thoth"], maxResult: 5),
            ["Thoth", "Earthpath", "Bath"]
        )
    }
}
