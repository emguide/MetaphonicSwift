# ``MetaphonicSwift``

Phonetic encoding for Swift using the Metaphone3 algorithm.

## Overview

MetaphonicSwift provides a Swift-native implementation of the Metaphone3
phonetic encoding algorithm. Use it to match names and words that sound
similar but are spelled differently.

```swift
let encoder = Metaphone3()

// Encode a name
let encoding = encoder.encode("Smith")
print(encoding.primary)    // "SM0"
print(encoding.secondary)  // Optional("XMT")

// Check if names sound alike
encoder.matches("Smith", "Smyth")  // true

// Or use the String extension
"Catherine".soundsLike("Katherine")  // true
```

## What is Metaphone3?

Metaphone3 is an improved phonetic algorithm that encodes English words
and names into phonetic keys. Words that sound similar produce the same
or similar keys, enabling fuzzy matching.

Key improvements over earlier algorithms:

- **Dual encodings**: Returns both primary and secondary pronunciations
  for words with ambiguous spelling (like "Smith" which could start with
  "SM" or "XM" sounds)
- **Language awareness**: Handles German, Greek, Spanish, French, Italian,
  and Hebrew name patterns
- **Configurable precision**: Adjust vowel encoding and consonant exactness

## Topics

### Essentials

- <doc:GettingStarted>
- ``Metaphone3``
- ``PhoneticEncoding``

### Configuration

- ``Metaphone3/Configuration-swift.struct``
- <doc:ConfigurationGuide>

### Protocol

- ``PhoneticEncoder``
