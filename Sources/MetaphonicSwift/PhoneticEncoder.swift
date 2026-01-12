/// A protocol for types that can produce phonetic encodings of strings.
///
/// Phonetic encoders transform strings into codes that represent their pronunciation,
/// enabling "sounds-like" matching for names and words.
///
/// ## Conforming to PhoneticEncoder
///
/// To create a custom phonetic encoder, implement the required ``encode(_:)`` method:
///
/// ```swift
/// struct MySoundexEncoder: PhoneticEncoder {
///     func encode(_ string: String) -> PhoneticEncoding {
///         // Your encoding logic here
///         return PhoneticEncoding(primary: result)
///     }
/// }
/// ```
///
/// ## Topics
///
/// ### Encoding Strings
/// - ``encode(_:)``
public protocol PhoneticEncoder: Sendable {

    /// Encodes a string into its phonetic representation.
    ///
    /// - Parameter string: The string to encode.
    /// - Returns: A ``PhoneticEncoding`` containing the primary and optional
    ///   secondary phonetic codes.
    func encode(_ string: String) -> PhoneticEncoding
}
