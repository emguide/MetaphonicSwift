/// Metaphone3Encoder implements the Metaphone3 phonetic encoding algorithm.
///
/// Metaphone3 is an improved version of the original Soundex algorithm, designed
/// to produce phonetic codes that allow "sound-alike" matching for American English
/// words and names.
///
/// - Note: This encoder is NOT thread-safe. Each thread should use its own instance.
///
/// ## Example
/// ```swift
/// let encoder = Metaphone3Encoder()
/// let (primary, secondary) = encoder.encode("Smith")
/// // primary: "SM0", secondary: "XMT"
/// ```
public final class Metaphone3Encoder {

    /// The default maximum length for encoded output.
    public static let defaultMaxLength = 8

    // MARK: - Configuration Options

    /// Determines if Metaphone3 will encode non-initial vowels.
    ///
    /// When `true`, vowel sounds after the initial position are encoded as 'A'.
    /// However, even if there are multiple vowel sounds in a vowel sequence
    /// (vowel diphthong, etc.), only one 'A' will be encoded before the next
    /// consonant or end of word.
    public var encodeVowels: Bool = false

    /// Controls if Metaphone3 will encode consonants as exactly as possible.
    ///
    /// This does not include 'S' vs. 'Z' (since Americans pronounce 'S' at the
    /// end of many words as 'Z'), nor does it include "CH" vs. "SH".
    ///
    /// It does cause a distinction to be made between:
    /// - 'B' and 'P'
    /// - 'D' and 'T'
    /// - 'G' and 'K'
    /// - 'V' and 'F'
    public var encodeExact: Bool = false

    /// The maximum allowed length of the output metaphones.
    ///
    /// If <= 0, `defaultMaxLength` (8) is used.
    public var maxLength: Int = 8

    // MARK: - Internal State

    var input: [Character] = []
    var index: Int = 0
    var lastIndex: Int = 0
    var primaryBuffer: [Character] = []
    var secondaryBuffer: [Character] = []
    var flagAlInversion: Bool = false

    // MARK: - Public API

    /// Creates a new Metaphone3 encoder with default settings.
    public init() {}

    /// Creates a new Metaphone3 encoder with the specified configuration.
    ///
    /// - Parameters:
    ///   - encodeVowels: Whether to encode non-initial vowels.
    ///   - encodeExact: Whether to encode consonants exactly.
    ///   - maxLength: Maximum output length.
    public init(encodeVowels: Bool = false, encodeExact: Bool = false, maxLength: Int = 8) {
        self.encodeVowels = encodeVowels
        self.encodeExact = encodeExact
        self.maxLength = maxLength
    }

    /// Encodes the input string and returns primary and secondary metaphones.
    ///
    /// - Parameter input: The string to encode.
    /// - Returns: A tuple containing the primary and secondary metaphone encodings.
    ///   Both will be empty if given an empty input. Secondary can be empty if
    ///   there's only one possible pronunciation.
    public func encode(_ inputString: String) -> (primary: String, secondary: String) {
        guard !inputString.isEmpty else {
            return ("", "")
        }

        let effectiveMaxLength = maxLength > 0 ? maxLength : Self.defaultMaxLength

        flagAlInversion = false

        // Setup input buffer and convert to uppercase
        input = inputString.uppercased().map { $0 }
        lastIndex = input.count - 1

        // Prime output buffers
        primaryBuffer.removeAll(keepingCapacity: true)
        primaryBuffer.reserveCapacity(effectiveMaxLength)
        secondaryBuffer.removeAll(keepingCapacity: true)
        secondaryBuffer.reserveCapacity(effectiveMaxLength)

        // Process character by character
        index = 0
        while index < input.count {
            // Check if output buffers are full
            // Using >= for compatibility with Java reference implementation
            if primaryBuffer.count >= effectiveMaxLength && secondaryBuffer.count >= effectiveMaxLength {
                break
            }

            let c = input[index]

            switch c {
            case "B":
                encodeB()
            case "ß", "Ç":
                metaphAdd("S")
            case "C":
                encodeC()
            case "D":
                encodeD()
            case "F":
                encodeF()
            case "G":
                encodeG()
            case "H":
                encodeH()
            case "J":
                encodeJ()
            case "K":
                encodeK()
            case "L":
                encodeL()
            case "M":
                encodeM()
            case "N":
                encodeN()
            case "Ñ":
                metaphAdd("N")
            case "P":
                encodeP()
            case "Q":
                encodeQ()
            case "R":
                encodeR()
            case "S":
                encodeS()
            case "T":
                encodeT()
            case "Ð", "Þ":
                metaphAdd("0")
            case "V":
                encodeV()
            case "W":
                encodeW()
            case "X":
                encodeX()
            case "\u{C28A}":
                metaphAdd("X")
            case "\u{C28E}":
                metaphAdd("S")
            case "Z":
                encodeZ()
            default:
                if isVowel(c) {
                    encodeVowels_()
                }
            }

            index += 1
        }

        // Trim buffers if needed
        if primaryBuffer.count > effectiveMaxLength {
            primaryBuffer = Array(primaryBuffer.prefix(effectiveMaxLength))
        }
        if secondaryBuffer.count > effectiveMaxLength {
            secondaryBuffer = Array(secondaryBuffer.prefix(effectiveMaxLength))
        }

        let primary = String(primaryBuffer)
        let secondary = String(secondaryBuffer)

        if primary == secondary {
            return (primary, "")
        }

        return (primary, secondary)
    }
}
