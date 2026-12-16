private let supportedRomanRange = 1...3999

private let romanNumeralTable: [(value: Int, symbol: String)] = [
    (1000, "M"), (900, "CM"), (500, "D"), (400, "CD"),
    (100, "C"), (90, "XC"), (50, "L"), (40, "XL"),
    (10, "X"), (9, "IX"), (5, "V"), (4, "IV"),
    (1, "I")
]

private let romanCharacterValues: [Character: Int] = Dictionary(
    uniqueKeysWithValues: romanNumeralTable.compactMap { entry -> (Character, Int)? in
        guard entry.symbol.count == 1, let character = entry.symbol.first else { return nil }
        return (character, entry.value)
    }
)

/// Converts 1...3999 to a modern Roman numeral. Returns an empty string for any other number.
public func romanNumeral(from number: Int) -> String {
    guard supportedRomanRange.contains(number) else { return "" }

    var remaining = number
    var result = ""

    for (value, symbol) in romanNumeralTable {
        while remaining >= value {
            result += symbol
            remaining -= value
        }
    }

    return result
}

/// Converts an uppercase modern Roman numeral (I...MMMCMXCIX) to its value.
/// Returns 0 for an empty or invalid numeral, since 0 has no Roman representation.
public func integer(fromRomanNumeral numeral: String) -> Int {
    let values = numeral.compactMap { romanCharacterValues[$0] }
    guard !values.isEmpty, values.count == numeral.count else { return 0 }

    var total = 0
    for (index, value) in values.enumerated() {
        let nextValue = index + 1 < values.count ? values[index + 1] : 0
        total += value < nextValue ? -value : value
    }

    // The subtractive rule alone accepts non-standard forms such as "IIII" or "IC".
    // A numeral is valid only if it is exactly the canonical form of its value.
    guard romanNumeral(from: total) == numeral else { return 0 }
    return total
}
