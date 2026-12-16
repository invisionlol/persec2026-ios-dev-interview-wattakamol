/// Rearranges the digits of `number` from largest to smallest, e.g. 3008 becomes 8300.
/// Returns `nil` for a negative number, or when the rearranged value is larger than `Int.max`.
public func descendingDigits(of number: Int) -> Int? {
    guard number >= 0 else { return nil }

    let sortedDigits = String(String(number).sorted(by: >))
    return Int(sortedDigits)
}
