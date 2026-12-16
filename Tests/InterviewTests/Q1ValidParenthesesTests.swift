import XCTest
import Interview

final class Q1ValidParenthesesTests: XCTestCase {
    func testExamplesFromRequirement() {
        XCTAssertTrue(isValidParentheses("()"))
        XCTAssertFalse(isValidParentheses("([]]"))
        XCTAssertTrue(isValidParentheses("([{}])"))
        XCTAssertFalse(isValidParentheses("([[{}]]]"))
        XCTAssertFalse(isValidParentheses(")"))
        XCTAssertFalse(isValidParentheses("(]}])"))
        XCTAssertFalse(isValidParentheses("([)]"))
        XCTAssertFalse(isValidParentheses("{"))
    }

    func testEmptyStringIsValid() {
        XCTAssertTrue(isValidParentheses(""))
    }

    func testConsecutiveGroups() {
        XCTAssertTrue(isValidParentheses("()[]{}"))
        XCTAssertTrue(isValidParentheses("(){}[]([]){[]}"))
        XCTAssertFalse(isValidParentheses("()[]{"))
        XCTAssertFalse(isValidParentheses("()]["))
    }

    func testDeeplyNestedBrackets() {
        XCTAssertTrue(isValidParentheses("{[({[()]})]}"))
        XCTAssertFalse(isValidParentheses("{[({[(])})]}"))

        let depth = 10_000
        let deeplyNested = String(repeating: "(", count: depth) + String(repeating: ")", count: depth)
        XCTAssertTrue(isValidParentheses(deeplyNested))
        XCTAssertFalse(isValidParentheses(deeplyNested + ")"))
    }

    func testOnlyOpeningBracketsIsInvalid() {
        XCTAssertFalse(isValidParentheses("((("))
        XCTAssertFalse(isValidParentheses("([{"))
    }

    func testNonBracketCharacterIsInvalid() {
        XCTAssertFalse(isValidParentheses("(a)"))
        XCTAssertFalse(isValidParentheses("( )"))
    }
}
