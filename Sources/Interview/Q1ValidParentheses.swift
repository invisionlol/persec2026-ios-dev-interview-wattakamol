private let openingBracketForClosing: [Character: Character] = [
    ")": "(",
    "]": "[",
    "}": "{"
]

private let openingBrackets = Set(openingBracketForClosing.values)

/// Returns `true` when every bracket in `input` is closed by the matching type in the correct order.
/// Any character other than `()[]{}` makes the input invalid.
public func isValidParentheses(_ input: String) -> Bool {
    var unclosedBrackets: [Character] = []

    for character in input {
        if openingBrackets.contains(character) {
            unclosedBrackets.append(character)
        } else if let expectedOpening = openingBracketForClosing[character] {
            guard unclosedBrackets.popLast() == expectedOpening else { return false }
        } else {
            return false
        }
    }

    return unclosedBrackets.isEmpty
}
