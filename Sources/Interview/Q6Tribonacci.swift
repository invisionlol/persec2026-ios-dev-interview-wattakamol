/// Returns the first `count` terms of the sequence that starts with `signature`,
/// where each following term is the sum of the three terms before it.
/// Missing preceding terms (when `signature` has fewer than three values) count as 0.
/// The sequence stops early at the last term that fits in `Int` instead of overflowing.
public func tribonacci(signature: [Int], count: Int) -> [Int] {
    guard count > 0 else { return [] }

    var sequence = Array(signature.prefix(count))
    sequence.reserveCapacity(count)

    while sequence.count < count {
        guard let nextTerm = sumWithoutOverflow(sequence.suffix(3)) else { break }
        sequence.append(nextTerm)
    }

    return sequence
}

private func sumWithoutOverflow(_ terms: ArraySlice<Int>) -> Int? {
    var total = 0
    for term in terms {
        let (sum, didOverflow) = total.addingReportingOverflow(term)
        guard !didOverflow else { return nil }
        total = sum
    }
    return total
}
