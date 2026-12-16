import Foundation

/// Returns up to `maxResult` items that contain `search` (case-insensitive), ordered by where the match is:
/// items starting with `search` first, then items containing it in the middle, then items ending with it.
/// Items in the same group keep their original order. An item matching at several positions
/// is placed in its highest-priority group only once.
public func autocomplete(search: String, items: [String], maxResult: Int) -> [String] {
    guard maxResult > 0, !search.isEmpty else { return [] }

    let query = search.lowercased()
    var prefixMatches: [String] = []
    var middleMatches: [String] = []
    var suffixMatches: [String] = []

    for item in items {
        let candidate = item.lowercased()

        if candidate.hasPrefix(query) {
            prefixMatches.append(item)
        } else if candidate.dropFirst().dropLast().contains(query) {
            middleMatches.append(item)
        } else if candidate.hasSuffix(query) {
            suffixMatches.append(item)
        }
    }

    return Array((prefixMatches + middleMatches + suffixMatches).prefix(maxResult))
}
