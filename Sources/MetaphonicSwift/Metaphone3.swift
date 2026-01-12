/// A Metaphone3 phonetic encoder with value semantics and thread safety.
///
/// `Metaphone3` encodes strings into phonetic representations that enable
/// "sounds-like" matching for American English words and names. It's an
/// improved algorithm over the original Soundex and earlier Metaphone versions.
///
/// ## Overview
///
/// Use `Metaphone3` to generate phonetic codes that can match words with
/// similar pronunciations, even when spelled differently:
///
/// ```swift
/// let encoder = Metaphone3()
///
/// let smith = encoder.encode("Smith")
/// let smythe = encoder.encode("Smythe")
///
/// // Both produce similar encodings for matching
/// print(smith.primary)   // "SM0"
/// print(smythe.primary)  // "SM0"
/// ```
///
/// ## Configuration
///
/// Customize encoding behavior using ``Configuration``:
///
/// ```swift
/// let config = Metaphone3.Configuration(
///     encodeVowels: true,
///     encodeExact: true
/// )
/// let encoder = Metaphone3(configuration: config)
/// ```
///
/// ## Thread Safety
///
/// `Metaphone3` is fully thread-safe and conforms to `Sendable`. You can
/// safely share a single encoder across multiple threads or actors:
///
/// ```swift
/// let encoder = Metaphone3()
///
/// await withTaskGroup(of: PhoneticEncoding.self) { group in
///     for name in names {
///         group.addTask {
///             encoder.encode(name)
///         }
///     }
/// }
/// ```
///
/// ## Topics
///
/// ### Creating an Encoder
/// - ``init()``
/// - ``init(configuration:)``
/// - ``init(encodeVowels:encodeExact:maxLength:)``
///
/// ### Encoding Strings
/// - ``encode(_:)``
/// - ``encodePrimary(_:)``
///
/// ### Batch Operations
/// - ``encode(contentsOf:)``
/// - ``matches(_:_:)``
///
/// ### Configuration
/// - ``Configuration-swift.struct``
/// - ``configuration``
public struct Metaphone3: PhoneticEncoder, Equatable, Hashable, Sendable {

    /// The configuration used by this encoder.
    public let configuration: Configuration

    // MARK: - Initialization

    /// Creates a Metaphone3 encoder with the default configuration.
    ///
    /// Uses approximate consonant encoding, no vowel encoding, and
    /// a maximum output length of 8 characters.
    public init() {
        self.configuration = .default
    }

    /// Creates a Metaphone3 encoder with the specified configuration.
    ///
    /// - Parameter configuration: The configuration options for encoding.
    public init(configuration: Configuration) {
        self.configuration = configuration
    }

    /// Creates a Metaphone3 encoder with inline configuration options.
    ///
    /// - Parameters:
    ///   - encodeVowels: Whether to encode non-initial vowels. Default: `false`.
    ///   - encodeExact: Whether to use exact consonant encoding. Default: `false`.
    ///   - maxLength: Maximum output length. Default: `8`.
    public init(
        encodeVowels: Bool = false,
        encodeExact: Bool = false,
        maxLength: Int = Configuration.defaultMaxLength
    ) {
        self.configuration = Configuration(
            encodeVowels: encodeVowels,
            encodeExact: encodeExact,
            maxLength: maxLength
        )
    }

    // MARK: - PhoneticEncoder Conformance

    /// Encodes a string into its Metaphone3 phonetic representation.
    ///
    /// - Parameter string: The string to encode.
    /// - Returns: A ``PhoneticEncoding`` containing the primary and optional
    ///   secondary phonetic codes.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let encoder = Metaphone3()
    /// let encoding = encoder.encode("Christopher")
    /// print(encoding.primary)    // "KRSTFR"
    /// print(encoding.secondary)  // nil
    /// ```
    public func encode(_ string: String) -> PhoneticEncoding {
        guard !string.isEmpty else {
            return PhoneticEncoding(primary: "", secondary: nil)
        }

        // Create a fresh encoder for thread safety
        let encoder = Metaphone3Encoder(
            encodeVowels: configuration.encodeVowels,
            encodeExact: configuration.encodeExact,
            maxLength: configuration.maxLength
        )

        let (primary, secondary) = encoder.encode(string)

        // Convert empty secondary to nil for idiomatic Swift
        return PhoneticEncoding(
            primary: primary,
            secondary: secondary.isEmpty ? nil : secondary
        )
    }

    // MARK: - Convenience Methods

    /// Returns only the primary encoding for a string.
    ///
    /// Use this method when you only need the most likely pronunciation
    /// and want to avoid optional handling.
    ///
    /// - Parameter string: The string to encode.
    /// - Returns: The primary phonetic encoding.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let encoder = Metaphone3()
    /// let code = encoder.encodePrimary("Catherine")
    /// // Use directly without optional unwrapping
    /// ```
    public func encodePrimary(_ string: String) -> String {
        encode(string).primary
    }

    /// Encodes multiple strings and returns their encodings.
    ///
    /// - Parameter strings: A sequence of strings to encode.
    /// - Returns: An array of phonetic encodings in the same order as input.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let encoder = Metaphone3()
    /// let names = ["John", "Jon", "Juan"]
    /// let encodings = encoder.encode(contentsOf: names)
    /// ```
    public func encode<S: Sequence>(contentsOf strings: S) -> [PhoneticEncoding]
    where S.Element == String {
        strings.map { encode($0) }
    }

    /// Determines if two strings match phonetically.
    ///
    /// Two strings match if any of their encodings (primary or secondary)
    /// are equal.
    ///
    /// - Parameters:
    ///   - lhs: The first string to compare.
    ///   - rhs: The second string to compare.
    /// - Returns: `true` if the strings have any matching encodings.
    ///
    /// ## Example
    ///
    /// ```swift
    /// let encoder = Metaphone3()
    /// encoder.matches("Smith", "Smyth")  // true
    /// encoder.matches("Smith", "Jones")  // false
    /// ```
    public func matches(_ lhs: String, _ rhs: String) -> Bool {
        let encodingL = encode(lhs)
        let encodingR = encode(rhs)

        // Check primary vs primary
        if encodingL.primary == encodingR.primary {
            return true
        }

        // Check primary vs secondary
        if let secR = encodingR.secondary, encodingL.primary == secR {
            return true
        }

        // Check secondary vs primary
        if let secL = encodingL.secondary, secL == encodingR.primary {
            return true
        }

        // Check secondary vs secondary
        if let secL = encodingL.secondary, let secR = encodingR.secondary, secL == secR {
            return true
        }

        return false
    }
}
