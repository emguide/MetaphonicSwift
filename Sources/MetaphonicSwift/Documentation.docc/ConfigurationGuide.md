# Configuration Guide

Customize Metaphone3 encoding for your use case.

## Overview

The default ``Metaphone3`` configuration works well for most phonetic
matching scenarios. However, you can adjust the configuration to balance
between precision and fuzzy matching capability.

## Configuration Options

### Encode Vowels

By default, vowels after the initial position are not encoded. This makes
matching more flexible but less precise.

```swift
// Default: vowels not encoded
let standard = Metaphone3()
standard.encode("Aaron").primary  // "ARN"

// With vowels encoded
let withVowels = Metaphone3(encodeVowels: true)
withVowels.encode("Aaron").primary  // "ARAN"
```

Enable vowel encoding when you need more precise matching and fewer
false positives.

### Encode Exact

By default, similar consonant sounds are merged:
- B and P → P
- D and T → T
- G and K → K
- V and F → F

```swift
// Default: consonants merged
let standard = Metaphone3()
standard.encode("Abel").primary  // "APL"

// With exact consonants
let exact = Metaphone3(encodeExact: true)
exact.encode("Abel").primary  // "ABL"
```

Enable exact encoding when you need to distinguish between similar but
different sounds.

### Max Length

Control the maximum length of the output encoding:

```swift
// Default: 8 characters
let standard = Metaphone3()
standard.encode("Christopher").primary  // "KRSTFR" (6 chars, under limit)

// Shorter for more fuzzy matching
let short = Metaphone3(maxLength: 4)
short.encode("Christopher").primary  // "KRST"

// Longer for more precision
let long = Metaphone3(maxLength: 16)
long.encode("VeryLongName").primary  // Full encoding
```

## Preset Configurations

Use preset configurations for common scenarios:

```swift
// Default: general-purpose matching
let encoder = Metaphone3(configuration: .default)

// Precise: both vowels and exact consonants
let precise = Metaphone3(configuration: .precise)

// Extended: longer encodings (16 chars)
let extended = Metaphone3(configuration: .extended)
```

## Using Configuration Objects

Create and reuse configuration objects:

```swift
let config = Metaphone3.Configuration(
    encodeVowels: true,
    encodeExact: true,
    maxLength: 12
)

let encoder = Metaphone3(configuration: config)

// Or use with String extension
"Smith".phoneticEncoding(using: config)
```

## Choosing the Right Configuration

| Scenario | Recommended Settings |
|----------|---------------------|
| Name deduplication | Default (flexible matching) |
| Search autocomplete | Default or short maxLength |
| Exact name lookup | `precise` preset |
| Long compound names | `extended` preset |
| Medical/legal records | `encodeExact: true` |

## Configuration Persistence

``Metaphone3/Configuration-swift.struct`` conforms to `Codable`, so you can
save and restore configurations:

```swift
let config = Metaphone3.Configuration.precise
let data = try JSONEncoder().encode(config)

// Later...
let restored = try JSONDecoder().decode(
    Metaphone3.Configuration.self,
    from: data
)
```
