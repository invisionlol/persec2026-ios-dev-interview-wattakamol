# persec2026-ios-dev-interview-wattakamol

Solutions to six algorithm questions for the iOS Developer interview, written in Swift as a Swift Package with XCTest unit tests. No third-party dependencies.

## Requirements

- Swift 5.9 or later
- Xcode 15 or later (macOS), or a Swift toolchain on Linux

## Open the project

Open the folder in Xcode, or open `Package.swift` directly:

```sh
open Package.swift
```

## Run tests

In Xcode: `Product > Test` (Cmd+U).

From the command line:

```sh
swift build
swift test
```

## Project layout

| Question | Implementation | Tests |
| --- | --- | --- |
| 1. Valid Parentheses | `Sources/Interview/Q1ValidParentheses.swift` | `Tests/InterviewTests/Q1ValidParenthesesTests.swift` |
| 2. Natural Sorting | `Sources/Interview/Q2NaturalSorting.swift` | `Tests/InterviewTests/Q2NaturalSortingTests.swift` |
| 3. Autocomplete | `Sources/Interview/Q3Autocomplete.swift` | `Tests/InterviewTests/Q3AutocompleteTests.swift` |
| 4. Roman Numerals | `Sources/Interview/Q4RomanNumerals.swift` | `Tests/InterviewTests/Q4RomanNumeralsTests.swift` |
| 5. Descending Digits | `Sources/Interview/Q5DescendingDigits.swift` | `Tests/InterviewTests/Q5DescendingDigitsTests.swift` |
| 6. Tribonacci | `Sources/Interview/Q6Tribonacci.swift` | `Tests/InterviewTests/Q6TribonacciTests.swift` |

## Solutions

### 1. Valid Parentheses

`isValidParentheses(_:) -> Bool`

A stack (`[Character]`). Opening brackets are pushed. A closing bracket pops the latest opening bracket and must match it. The input is valid only if the stack is empty at the end.

- Time: O(n)
- Space: O(n) for the stack in the worst case (all opening brackets)

### 2. Natural Sorting

`naturalSorted(_:) -> [String]`

`sorted(by:)` with Foundation's `compare(_:options: .numeric)`, which compares runs of digits by numeric value (`TH2` before `TH10`) and everything else character by character.

- Time: O(n log n · L), where L is the length of the longest string compared
- Space: O(n) for the returned array

### 3. Autocomplete

`autocomplete(search:items:maxResult:) -> [String]`

One pass over `items`, comparing lowercased copies. Each item goes into the first group it matches: prefix, middle (a match that neither starts nor ends the item) or suffix. The groups are joined in that order and limited to `maxResult`. Items in the same group keep their input order, and the original casing is returned.

- Time: O(n · L · k), where n is the number of items, L the item length and k the search length (substring search)
- Space: O(n) for the three groups, plus O(L) for each temporary lowercased item

### 4. Roman Numerals

`romanNumeral(from:) -> String` and `integer(fromRomanNumeral:) -> Int`

Both directions share one table of values and symbols, including the subtractive pairs (`CM`, `CD`, `XC`, `XL`, `IX`, `IV`). The table runs from largest to smallest.

- Int to Roman: greedy. For each table entry, append its symbol while it still fits and subtract its value.
- Roman to Int: sum the symbol values, subtracting a value when the next symbol is larger. The result is then converted back to Roman and must equal the input exactly. This rejects non-standard forms such as `IIII`, `IC` or `VX` and keeps validation in one place.

Complexity:
- Int to Roman: O(1), because input is limited to 1...3999 (output is at most 15 characters, the table has 13 entries)
- Roman to Int: O(n) time and O(n) space in the input length

### 5. Descending Digits

`descendingDigits(of:) -> Int?`

Convert the number to a `String`, sort its characters with `sorted(by: >)` and convert back with `Int(_:)`. `Int(_:)` returns `nil` instead of trapping when the result is larger than `Int.max`.

- Time: O(d log d), where d is the number of digits (at most 19 for `Int`)
- Space: O(d)

### 6. Tribonacci

`tribonacci(signature:count:) -> [Int]`

Start with `signature` truncated to `count`. Then loop, appending the sum of the last three terms (`suffix(3)`) until the array has `count` terms. The sum uses `addingReportingOverflow`, so an overflow stops the sequence instead of crashing.

- Time: O(n), where n is `count`
- Space: O(n) for the returned array

## Assumptions

Behaviour the questions do not define:

**Q1 Valid Parentheses**
- An empty string is valid.
- Any character other than `()[]{}` makes the input invalid.

**Q2 Natural Sorting**
- Comparison is case-sensitive and locale-independent (`.numeric` only), so results are the same on every device.

**Q3 Autocomplete**
- An empty `search` returns `[]`. Every string contains the empty string, so returning everything would not be a useful suggestion list.
- `maxResult` of 0 or less returns `[]`.
- An item equal to `search` (ignoring case) counts as a prefix match.
- A "middle" match is one that neither starts nor ends the item.
- An item matching at several positions is returned once, in its highest-priority group.
- Duplicate items in the input are kept; each is treated as a separate item.

**Q4 Roman Numerals**
- The supported range is 1...3999 (standard modern Roman numerals).
- To keep the required return types, invalid input returns a sentinel that is never a valid result:
  - `romanNumeral(from:)` returns `""` for numbers outside 1...3999.
  - `integer(fromRomanNumeral:)` returns `0` for an empty or invalid numeral (0 has no Roman representation).
- Only uppercase, canonical numerals are valid. `xiv`, `IIII` and `MMMM` return `0`.

**Q5 Descending Digits**
- The return type is `Int?`. `nil` means there is no valid result: the input was negative, or the rearranged digits do not fit in `Int` (for example `Int.max` becomes 9887777655433322200). Returning `nil` is safer than trapping or returning a made-up value.
- `0` returns `0`.

**Q6 Tribonacci**
- If `signature` has fewer than three values, missing preceding terms count as `0`:
  - `([], 5)` gives `[0, 0, 0, 0, 0]`
  - `([1], 5)` gives `[1, 1, 2, 4, 7]`
  - `([1, 2], 5)` gives `[1, 2, 3, 6, 11]`
- If `count` is smaller than `signature.count`, the signature is truncated. `count` of 0 or less returns `[]`.
- If `signature` has more than three values, all of them are kept and each new term is the sum of the last three.
- On overflow, the sequence stops at the last term that fits in `Int`, so the result can be shorter than `count`. For example, `[1, 1, 1]` produces at most 74 terms on 64-bit platforms. This keeps the required `[Int]` return type and never returns a wrong value.
