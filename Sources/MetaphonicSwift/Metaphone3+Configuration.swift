extension Metaphone3 {

    /// Configuration options for Metaphone3 phonetic encoding.
    ///
    /// Use `Configuration` to customize how the encoder processes input strings.
    /// All configuration options have sensible defaults for general-purpose
    /// phonetic matching.
    ///
    /// ## Example
    ///
    /// ```swift
    /// // Default configuration
    /// let config = Metaphone3.Configuration()
    ///
    /// // Custom configuration
    /// let preciseConfig = Metaphone3.Configuration(
    ///     encodeVowels: true,
    ///     encodeExact: true,
    ///     maxLength: 12
    /// )
    ///
    /// let encoder = Metaphone3(configuration: preciseConfig)
    /// ```
    ///
    /// ## Topics
    ///
    /// ### Configuration Options
    /// - ``encodeVowels``
    /// - ``encodeExact``
    /// - ``maxLength``
    ///
    /// ### Preset Configurations
    /// - ``default``
    /// - ``precise``
    /// - ``extended``
    public struct Configuration: Equatable, Hashable, Sendable, Codable {

        /// The default maximum length for encoded output.
        public static let defaultMaxLength: Int = 8

        /// Whether to encode vowels beyond the initial position.
        ///
        /// When `true`, non-initial vowel sounds are encoded as 'A'.
        /// This produces longer, more precise encodings but may reduce
        /// fuzzy matching capability.
        ///
        /// Default: `false`
        public var encodeVowels: Bool

        /// Whether to encode consonants with maximum precision.
        ///
        /// When `true`, distinguishes between similar consonant sounds:
        /// - 'B' vs 'P'
        /// - 'D' vs 'T'
        /// - 'G' vs 'K'
        /// - 'V' vs 'F'
        ///
        /// Does not distinguish 'S' vs 'Z' or 'CH' vs 'SH'.
        ///
        /// Default: `false`
        public var encodeExact: Bool

        /// The maximum length of the output encoding.
        ///
        /// Longer values produce more precise encodings but may reduce
        /// matching flexibility. Values less than or equal to 0 use ``defaultMaxLength``.
        ///
        /// Default: `8`
        public var maxLength: Int

        /// Creates a configuration with the specified options.
        ///
        /// - Parameters:
        ///   - encodeVowels: Whether to encode non-initial vowels. Default: `false`.
        ///   - encodeExact: Whether to use exact consonant encoding. Default: `false`.
        ///   - maxLength: Maximum output length. Default: `8`.
        public init(
            encodeVowels: Bool = false,
            encodeExact: Bool = false,
            maxLength: Int = defaultMaxLength
        ) {
            self.encodeVowels = encodeVowels
            self.encodeExact = encodeExact
            self.maxLength = maxLength
        }

        // MARK: - Preset Configurations

        /// The default configuration for general-purpose phonetic matching.
        ///
        /// Uses approximate consonant encoding, no vowel encoding, and
        /// a maximum length of 8 characters.
        public static let `default` = Configuration()

        /// A precise configuration for more accurate matching.
        ///
        /// Enables exact consonant encoding and vowel encoding for
        /// situations requiring higher precision.
        public static let precise = Configuration(
            encodeVowels: true,
            encodeExact: true
        )

        /// An extended configuration for longer encodings.
        ///
        /// Uses default encoding options but allows encodings up to
        /// 16 characters for complex words.
        public static let extended = Configuration(maxLength: 16)
    }
}
