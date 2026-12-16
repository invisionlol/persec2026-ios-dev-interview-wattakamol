import XCTest
import Interview

final class Q2NaturalSortingTests: XCTestCase {
    func testExamplesFromRequirement() {
        XCTAssertEqual(naturalSorted(["TH19", "SG20", "TH2"]), ["SG20", "TH2", "TH19"])
        XCTAssertEqual(
            naturalSorted(["TH10", "TH3Netflix", "TH1", "TH7"]),
            ["TH1", "TH3Netflix", "TH7", "TH10"]
        )
    }

    func testMultiDigitNumbersAreComparedByValue() {
        XCTAssertEqual(
            naturalSorted(["A100", "A20", "A1000", "A3"]),
            ["A3", "A20", "A100", "A1000"]
        )
    }

    func testTrailingText() {
        XCTAssertEqual(
            naturalSorted(["TH10Disney", "TH3Netflix", "TH3", "TH3Apple"]),
            ["TH3", "TH3Apple", "TH3Netflix", "TH10Disney"]
        )
    }

    func testMultipleNumberGroupsInOneString() {
        XCTAssertEqual(naturalSorted(["v1.10", "v1.2", "v1.9"]), ["v1.2", "v1.9", "v1.10"])
    }

    func testDuplicatesAreKept() {
        XCTAssertEqual(
            naturalSorted(["TH2", "TH10", "TH2", "TH1"]),
            ["TH1", "TH2", "TH2", "TH10"]
        )
    }

    func testEmptyArray() {
        XCTAssertEqual(naturalSorted([]), [])
    }

    func testSingleElement() {
        XCTAssertEqual(naturalSorted(["TH1"]), ["TH1"])
    }
}
