// MARK: - String Extension

extension String {

    /// Returns the Metaphone3 phonetic encoding of this string.
    ///
    /// Uses the default Metaphone3 configuration.
    ///
    /// - Returns: A ``PhoneticEncoding`` for this string.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let encoding = "Catherine".phoneticEncoding()
    /// print(encoding.primary)  // "K0RN"
    /// ```
    public func phoneticEncoding() -> PhoneticEncoding {
        Metaphone3().encode(self)
    }

    /// Returns the Metaphone3 phonetic encoding using the specified configuration.
    ///
    /// - Parameter configuration: The configuration to use for encoding.
    /// - Returns: A ``PhoneticEncoding`` for this string.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let encoding = "Catherine".phoneticEncoding(using: .precise)
    /// ```
    public func phoneticEncoding(
        using configuration: Metaphone3.Configuration
    ) -> PhoneticEncoding {
        Metaphone3(configuration: configuration).encode(self)
    }

    /// Returns `true` if this string matches another string phonetically.
    ///
    /// Uses default Metaphone3 configuration. Two strings match if any of
    /// their encodings (primary or secondary) are equal.
    ///
    /// - Parameter other: The string to compare against.
    /// - Returns: `true` if the strings sound alike.
    ///
    /// ## Example
    ///
    /// ```swift
    /// "Smith".soundsLike("Smyth")  // true
    /// "Smith".soundsLike("Jones")  // false
    /// ```
    public func soundsLike(_ other: String) -> Bool {
        Metaphone3().matches(self, other)
    }
}

// MARK: - Sequence Extension

extension Sequence where Element == String {

    /// Returns phonetic encodings for all strings in this sequence.
    ///
    /// - Parameter encoder: The encoder to use. Defaults to a new `Metaphone3()`.
    /// - Returns: An array of ``PhoneticEncoding`` values.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let names = ["John", "Jon", "Juan"]
    /// let encodings = names.phoneticEncodings()
    /// ```
    public func phoneticEncodings(
        using encoder: Metaphone3 = Metaphone3()
    ) -> [PhoneticEncoding] {
        encoder.encode(contentsOf: self)
    }

    /// Groups strings by their primary phonetic encoding.
    ///
    /// - Parameter encoder: The encoder to use. Defaults to a new `Metaphone3()`.
    /// - Returns: A dictionary mapping primary encodings to arrays of matching strings.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let names = ["John", "Jon", "Juan", "Jane"]
    /// let groups = names.groupedByPhonetic()
    /// // ["JN": ["John", "Jon", "Juan"], "JN": ["Jane"]]
    /// ```
    public func groupedByPhonetic(
        using encoder: Metaphone3 = Metaphone3()
    ) -> [String: [String]] {
        var result: [String: [String]] = [:]
        for string in self {
            let key = encoder.encodePrimary(string)
            result[key, default: []].append(string)
        }
        return result
    }
}
