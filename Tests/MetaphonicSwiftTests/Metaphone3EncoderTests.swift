import XCTest
@testable import MetaphonicSwift

final class Metaphone3EncoderTests: XCTestCase {

    // MARK: - Basic Tests

    func testEmptyString() {
        let encoder = Metaphone3Encoder()
        let (primary, secondary) = encoder.encode("")
        XCTAssertEqual(primary, "")
        XCTAssertEqual(secondary, "")
    }

    func testSingleVowel() {
        let encoder = Metaphone3Encoder()
        let (primary, secondary) = encoder.encode("A")
        XCTAssertEqual(primary, "A")
        XCTAssertEqual(secondary, "")
    }

    func testSimpleName() {
        let encoder = Metaphone3Encoder()
        let (primary, secondary) = encoder.encode("Smith")
        XCTAssertEqual(primary, "SM0")
        XCTAssertEqual(secondary, "XMT")
    }

    func testSpecialCharacters() {
        let encoder = Metaphone3Encoder()

        // Ç => S
        let (p1, _) = encoder.encode("Çedilla")
        XCTAssertTrue(p1.hasPrefix("S"))

        // Ñ => N
        let (p2, _) = encoder.encode("Señor")
        XCTAssertTrue(p2.contains("N"))

        // ß => S
        let (p3, _) = encoder.encode("Straße")
        XCTAssertTrue(p3.contains("S"))
    }

    // MARK: - Configuration Tests

    func testEncodeVowels() {
        let encoder = Metaphone3Encoder(encodeVowels: true)
        let (primary, _) = encoder.encode("Aaron")
        XCTAssertEqual(primary, "ARAN")
    }

    func testEncodeExact() {
        let encoder = Metaphone3Encoder(encodeExact: true)
        let (primary, _) = encoder.encode("Abel")
        XCTAssertEqual(primary, "ABL")
    }

    func testEncodeVowelsAndExact() {
        let encoder = Metaphone3Encoder(encodeVowels: true, encodeExact: true)
        let (primary, _) = encoder.encode("Aaron")
        XCTAssertEqual(primary, "ARAN")
    }

    func testMaxLength() {
        let encoder = Metaphone3Encoder(maxLength: 4)
        let (primary, _) = encoder.encode("Christopher")
        XCTAssertLessThanOrEqual(primary.count, 4)
    }

    // MARK: - Test Data File Tests

    func testFirstNamesUS() throws {
        let testDataURL = Bundle.module.url(forResource: "firstnames-us-metaphone3", withExtension: "test", subdirectory: "Resources")
        guard let url = testDataURL else {
            XCTFail("Could not find test data file")
            return
        }

        let content = try String(contentsOf: url, encoding: .utf8)
        let lines = content.components(separatedBy: .newlines).filter { !$0.isEmpty }

        let encoder = Metaphone3Encoder()
        let encoderVowels = Metaphone3Encoder(encodeVowels: true)
        let encoderExact = Metaphone3Encoder(encodeExact: true)
        let encoderBoth = Metaphone3Encoder(encodeVowels: true, encodeExact: true)

        var failures: [(name: String, field: String, expected: String, got: String)] = []

        // Line format from Go test file:
        // originalWord,main !v!e,alt !v!e,main ve,alt ve,main !ve,alt !ve,main v!e,alt v!e
        // i.e.: word, default, default_alt, both, both_alt, exact, exact_alt, vowels, vowels_alt
        for line in lines {
            let parts = line.components(separatedBy: ",")
            guard parts.count >= 8 else { continue }

            let name = parts[0]
            let expectedPrimary = parts[1]
            let expectedSecondary = parts[2]
            let expectedPrimaryBoth = parts[3]
            let expectedSecondaryBoth = parts[4]
            let expectedPrimaryExact = parts[5]
            let expectedSecondaryExact = parts[6]
            let expectedPrimaryVowels = parts[7]
            let expectedSecondaryVowels = parts.count > 8 ? parts[8] : ""

            // Test default config
            let (p, s) = encoder.encode(name)
            if p != expectedPrimary {
                failures.append((name, "primary", expectedPrimary, p))
            }
            if s != expectedSecondary {
                failures.append((name, "secondary", expectedSecondary, s))
            }

            // Test with vowels only
            let (pv, sv) = encoderVowels.encode(name)
            if pv != expectedPrimaryVowels {
                failures.append((name, "primary_vowels", expectedPrimaryVowels, pv))
            }
            if sv != expectedSecondaryVowels {
                failures.append((name, "secondary_vowels", expectedSecondaryVowels, sv))
            }

            // Test with exact only
            let (pe, se) = encoderExact.encode(name)
            if pe != expectedPrimaryExact {
                failures.append((name, "primary_exact", expectedPrimaryExact, pe))
            }
            if se != expectedSecondaryExact {
                failures.append((name, "secondary_exact", expectedSecondaryExact, se))
            }

            // Test with both vowels and exact
            let (pb, sb) = encoderBoth.encode(name)
            if pb != expectedPrimaryBoth {
                failures.append((name, "primary_both", expectedPrimaryBoth, pb))
            }
            if sb != expectedSecondaryBoth {
                failures.append((name, "secondary_both", expectedSecondaryBoth, sb))
            }
        }

        if !failures.isEmpty {
            let limitedFailures = failures.prefix(20)
            let message = limitedFailures.map { "\($0.name) \($0.field): expected '\($0.expected)', got '\($0.got)'" }.joined(separator: "\n")
            XCTFail("Found \(failures.count) encoding differences:\n\(message)")
        }
    }

    // MARK: - Specific Edge Cases

    func testDoubleMetaphoneAlternates() {
        let encoder = Metaphone3Encoder()

        // Words with alternate pronunciations
        let (p1, s1) = encoder.encode("Smith")
        XCTAssertNotEqual(s1, "", "Smith should have an alternate pronunciation")
        XCTAssertNotEqual(p1, s1)
    }

    func testGermanNames() {
        let encoder = Metaphone3Encoder()

        let (p, _) = encoder.encode("Schmidt")
        XCTAssertTrue(p.hasPrefix("X") || p.hasPrefix("S"), "Schmidt should start with X or S sound")
    }

    func testGreekNames() {
        let encoder = Metaphone3Encoder()

        // CH in Greek names
        let (p, _) = encoder.encode("Archimedes")
        XCTAssertTrue(p.contains("K"), "Greek CH should be K")
    }

    func testSpanishNames() {
        let encoder = Metaphone3Encoder()

        // LL in Spanish
        let (p, _) = encoder.encode("Vallejo")
        XCTAssertTrue(p.contains("L") || p.contains("J"))
    }

    func testFrenchNames() {
        let encoder = Metaphone3Encoder()

        // Silent letters in French
        let (p, _) = encoder.encode("Jacques")
        XCTAssertEqual(p, "JK")
    }

    func testItalianNames() {
        let encoder = Metaphone3Encoder()

        // GN in Italian
        let (p, _) = encoder.encode("Gnocchi")
        XCTAssertTrue(p.hasPrefix("N"), "Italian GN should be N")
    }

    // MARK: - Reuse Tests

    func testEncoderReuse() {
        let encoder = Metaphone3Encoder()

        let (p1, s1) = encoder.encode("Smith")
        let (p2, s2) = encoder.encode("Smith")

        XCTAssertEqual(p1, p2)
        XCTAssertEqual(s1, s2)

        let (p3, _) = encoder.encode("Jones")
        XCTAssertNotEqual(p1, p3)
    }
}
