import Foundation

/// Sorts strings so that digit runs are compared by their numeric value, e.g. "TH2" comes before "TH10".
public func naturalSorted(_ strings: [String]) -> [String] {
    strings.sorted { $0.compare($1, options: .numeric) == .orderedAscending }
}
