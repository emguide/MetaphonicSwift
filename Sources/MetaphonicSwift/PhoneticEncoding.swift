/// A phonetic encoding result containing primary and optional secondary pronunciations.
///
/// Phonetic encoders like Metaphone3 can produce multiple possible pronunciations
/// for words with ambiguous spelling. The primary encoding represents the most
/// likely pronunciation, while the secondary encoding (when present) represents
/// an alternative pronunciation.
///
/// ## Example
///
/// ```swift
/// let encoder = Metaphone3()
/// let encoding = encoder.encode("Smith")
/// print(encoding.primary)    // "SM0"
/// print(encoding.secondary)  // Optional("XMT")
/// ```
///
/// ## Topics
///
/// ### Creating Encodings
/// - ``init(primary:secondary:)``
///
/// ### Accessing Results
/// - ``primary``
/// - ``secondary``
/// - ``hasAlternate``
/// - ``all``
public struct PhoneticEncoding: Equatable, Hashable, Sendable {

    /// The primary (most likely) phonetic encoding.
    public let primary: String

    /// The secondary (alternate) phonetic encoding, if one exists.
    ///
    /// Returns `nil` when there is only one possible pronunciation.
    public let secondary: String?

    /// Creates a phonetic encoding with primary and optional secondary values.
    ///
    /// - Parameters:
    ///   - primary: The primary phonetic encoding.
    ///   - secondary: The optional secondary encoding. Pass `nil` for words
    ///     with only one pronunciation.
    public init(primary: String, secondary: String? = nil) {
        self.primary = primary
        self.secondary = secondary
    }

    /// Returns `true` if this encoding has an alternate pronunciation.
    public var hasAlternate: Bool {
        secondary != nil
    }

    /// Returns all encodings as an array.
    ///
    /// Contains one element if there's no alternate, two elements otherwise.
    /// Useful for iteration or when you need all possible encodings.
    public var all: [String] {
        if let secondary {
            return [primary, secondary]
        }
        return [primary]
    }
}

// MARK: - CustomStringConvertible

extension PhoneticEncoding: CustomStringConvertible {

    public var description: String {
        if let secondary {
            return "\(primary) / \(secondary)"
        }
        return primary
    }
}

// MARK: - ExpressibleByStringLiteral

extension PhoneticEncoding: ExpressibleByStringLiteral {

    /// Creates a phonetic encoding from a string literal.
    ///
    /// Useful for tests and simple cases where only a primary encoding is needed.
    ///
    /// ```swift
    /// let encoding: PhoneticEncoding = "SM0"
    /// ```
    public init(stringLiteral value: String) {
        self.primary = value
        self.secondary = nil
    }
}

// MARK: - Codable

extension PhoneticEncoding: Codable {}
