import Foundation
import Testing
@testable import MetaphonicSwift

@Suite("Metaphone3 Wrapper Tests")
struct Metaphone3WrapperTests {

    // MARK: - PhoneticEncoding Tests

    @Suite("PhoneticEncoding")
    struct PhoneticEncodingTests {

        @Test("Primary only encoding")
        func primaryOnly() {
            let encoding = PhoneticEncoding(primary: "SM0")
            #expect(encoding.primary == "SM0")
            #expect(encoding.secondary == nil)
            #expect(!encoding.hasAlternate)
            #expect(encoding.all == ["SM0"])
        }

        @Test("Primary and secondary encoding")
        func primaryAndSecondary() {
            let encoding = PhoneticEncoding(primary: "SM0", secondary: "XMT")
            #expect(encoding.primary == "SM0")
            #expect(encoding.secondary == "XMT")
            #expect(encoding.hasAlternate)
            #expect(encoding.all == ["SM0", "XMT"])
        }

        @Test("String literal initialization")
        func stringLiteral() {
            let encoding: PhoneticEncoding = "TEST"
            #expect(encoding.primary == "TEST")
            #expect(encoding.secondary == nil)
        }

        @Test("Equatable conformance")
        func equatable() {
            let a = PhoneticEncoding(primary: "SM0", secondary: "XMT")
            let b = PhoneticEncoding(primary: "SM0", secondary: "XMT")
            let c = PhoneticEncoding(primary: "SM0")
            #expect(a == b)
            #expect(a != c)
        }

        @Test("Hashable conformance")
        func hashable() {
            let a = PhoneticEncoding(primary: "SM0", secondary: "XMT")
            let b = PhoneticEncoding(primary: "SM0", secondary: "XMT")
            var set = Set<PhoneticEncoding>()
            set.insert(a)
            set.insert(b)
            #expect(set.count == 1)
        }

        @Test("Description format")
        func description() {
            let single = PhoneticEncoding(primary: "SM0")
            #expect(single.description == "SM0")

            let dual = PhoneticEncoding(primary: "SM0", secondary: "XMT")
            #expect(dual.description == "SM0 / XMT")
        }

        @Test("Codable round-trip")
        func codable() throws {
            let original = PhoneticEncoding(primary: "SM0", secondary: "XMT")
            let data = try JSONEncoder().encode(original)
            let decoded = try JSONDecoder().decode(PhoneticEncoding.self, from: data)
            #expect(original == decoded)
        }
    }

    // MARK: - Configuration Tests

    @Suite("Configuration")
    struct ConfigurationTests {

        @Test("Default configuration values")
        func defaultValues() {
            let config = Metaphone3.Configuration()
            #expect(!config.encodeVowels)
            #expect(!config.encodeExact)
            #expect(config.maxLength == 8)
        }

        @Test("Preset configurations")
        func presets() {
            #expect(Metaphone3.Configuration.default == Metaphone3.Configuration())
            #expect(Metaphone3.Configuration.precise.encodeVowels)
            #expect(Metaphone3.Configuration.precise.encodeExact)
            #expect(Metaphone3.Configuration.extended.maxLength == 16)
        }

        @Test("Codable round-trip")
        func codable() throws {
            let original = Metaphone3.Configuration(
                encodeVowels: true,
                encodeExact: true,
                maxLength: 12
            )
            let data = try JSONEncoder().encode(original)
            let decoded = try JSONDecoder().decode(
                Metaphone3.Configuration.self,
                from: data
            )
            #expect(original == decoded)
        }
    }

    // MARK: - Metaphone3 Tests

    @Suite("Metaphone3")
    struct Metaphone3Tests {

        @Test("Default initialization")
        func defaultInit() {
            let encoder = Metaphone3()
            #expect(encoder.configuration == .default)
        }

        @Test("Configuration initialization")
        func configInit() {
            let config = Metaphone3.Configuration.precise
            let encoder = Metaphone3(configuration: config)
            #expect(encoder.configuration == config)
        }

        @Test("Inline configuration initialization")
        func inlineConfigInit() {
            let encoder = Metaphone3(encodeVowels: true, maxLength: 12)
            #expect(encoder.configuration.encodeVowels)
            #expect(!encoder.configuration.encodeExact)
            #expect(encoder.configuration.maxLength == 12)
        }

        @Test("Encode empty string")
        func encodeEmpty() {
            let encoder = Metaphone3()
            let result = encoder.encode("")
            #expect(result.primary == "")
            #expect(result.secondary == nil)
        }

        @Test("Encode simple name")
        func encodeSimple() {
            let encoder = Metaphone3()
            let result = encoder.encode("Smith")
            #expect(result.primary == "SM0")
            #expect(result.secondary == "XMT")
        }

        @Test("Encode with vowels")
        func encodeWithVowels() {
            let encoder = Metaphone3(encodeVowels: true)
            let result = encoder.encode("Aaron")
            #expect(result.primary == "ARAN")
        }

        @Test("Encode exact consonants")
        func encodeExact() {
            let encoder = Metaphone3(encodeExact: true)
            let result = encoder.encode("Abel")
            #expect(result.primary == "ABL")
        }

        @Test("EncodePrimary convenience")
        func encodePrimary() {
            let encoder = Metaphone3()
            let primary = encoder.encodePrimary("Smith")
            #expect(primary == "SM0")
        }

        @Test("Encode batch")
        func encodeBatch() {
            let encoder = Metaphone3()
            let names = ["John", "Jane", "Smith"]
            let encodings = encoder.encode(contentsOf: names)
            #expect(encodings.count == 3)
            #expect(encodings[0].primary == "JN")
            #expect(encodings[1].primary == "JN")
            #expect(encodings[2].primary == "SM0")
        }

        @Test("Matches similar names")
        func matchesSimilar() {
            let encoder = Metaphone3()
            #expect(encoder.matches("Smith", "Smyth"))
            #expect(encoder.matches("Catherine", "Katherine"))
            #expect(!encoder.matches("Smith", "Jones"))
        }

        @Test("Equatable conformance")
        func equatable() {
            let a = Metaphone3(encodeVowels: true)
            let b = Metaphone3(encodeVowels: true)
            let c = Metaphone3()
            #expect(a == b)
            #expect(a != c)
        }

        @Test("Hashable conformance")
        func hashable() {
            let a = Metaphone3(encodeVowels: true)
            let b = Metaphone3(encodeVowels: true)
            var set = Set<Metaphone3>()
            set.insert(a)
            set.insert(b)
            #expect(set.count == 1)
        }
    }

    // MARK: - Extension Tests

    @Suite("String Extensions")
    struct StringExtensionTests {

        @Test("phoneticEncoding()")
        func phoneticEncoding() {
            let encoding = "Smith".phoneticEncoding()
            #expect(encoding.primary == "SM0")
        }

        @Test("phoneticEncoding(using:)")
        func phoneticEncodingWithConfig() {
            let encoding = "Aaron".phoneticEncoding(using: .precise)
            #expect(encoding.primary == "ARAN")
        }

        @Test("soundsLike(_:)")
        func soundsLike() {
            #expect("Smith".soundsLike("Smyth"))
            #expect(!"Smith".soundsLike("Jones"))
        }
    }

    @Suite("Sequence Extensions")
    struct SequenceExtensionTests {

        @Test("phoneticEncodings()")
        func phoneticEncodings() {
            let names = ["John", "Jane"]
            let encodings = names.phoneticEncodings()
            #expect(encodings.count == 2)
        }

        @Test("groupedByPhonetic()")
        func groupedByPhonetic() {
            let names = ["John", "Jon", "Jane"]
            let groups = names.groupedByPhonetic()
            // John and Jon should group together
            #expect(groups["JN"]?.contains("John") == true)
            #expect(groups["JN"]?.contains("Jon") == true)
        }
    }

    // MARK: - Thread Safety Tests

    @Suite("Thread Safety")
    struct ThreadSafetyTests {

        @Test("Concurrent encoding")
        func concurrentEncoding() async {
            let encoder = Metaphone3()
            let names = ["Smith", "Jones", "Williams", "Brown", "Johnson"]

            await withTaskGroup(of: PhoneticEncoding.self) { group in
                for _ in 0..<100 {
                    for name in names {
                        group.addTask {
                            encoder.encode(name)
                        }
                    }
                }

                var count = 0
                for await _ in group {
                    count += 1
                }
                #expect(count == 500)
            }
        }
    }
}
