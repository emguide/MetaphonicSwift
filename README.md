# MetaphonicSwift

A Swift wrapper around a port of the Metaphone3 phonetic encoding algorithm.

This library is based on [dlclark/metaphone3](https://github.com/dlclark/metaphone3), a Go port of the [reference Java implementation](https://github.com/OpenRefine/OpenRefine/blob/master/main/src/com/google/refine/clustering/binning/Metaphone3.java) from OpenRefine.

Metaphone3 is an improved version of the original Soundex algorithm, designed to produce phonetic codes that enable "sound-alike" matching for American English words and names.

## Requirements

- Swift 5.9+
- iOS 13.0+ / macOS 10.15+ / tvOS 13.0+ / watchOS 6.0+

## Installation

### Swift Package Manager

Add MetaphonicSwift to your `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/emguide/MetaphonicSwift.git", from: "1.0.0")
]
```

Then add it to your target dependencies:

```swift
.target(
    name: "YourTarget",
    dependencies: ["MetaphonicSwift"]
)
```

## Usage

### Basic Encoding

```swift
import MetaphonicSwift

let encoder = Metaphone3()
let encoding = encoder.encode("Smith")
print(encoding.primary)    // "SM0"
print(encoding.secondary)  // Optional("XMT")
```

### Configuration Options

```swift
let encoder = Metaphone3(
    encodeVowels: true,   // Encode non-initial vowels as 'A'
    encodeExact: true,    // More precise consonant encoding
    maxLength: 8          // Maximum output length
)

// Or use a Configuration object
let config = Metaphone3.Configuration(encodeVowels: true, encodeExact: true)
let encoder2 = Metaphone3(configuration: config)
```

### Comparing Strings

```swift
let encoder = Metaphone3()

// Check if two strings sound alike
encoder.matches("Smith", "Smyth")  // true
encoder.matches("Smith", "Jones")  // false

// Or use the String extension
"Smith".soundsLike("Smyth")  // true
```

### Batch Encoding

```swift
let encoder = Metaphone3()
let names = ["John", "Jon", "Juan", "Jane"]

// Encode multiple strings
let encodings = encoder.encode(contentsOf: names)

// Group strings by phonetic similarity
let grouped = names.groupedByPhonetic()
```

### Using the Protocol

`Metaphone3` conforms to `PhoneticEncoder`, enabling generic phonetic operations:

```swift
func findMatches<E: PhoneticEncoder>(using encoder: E, for name: String, in names: [String]) -> [String] {
    let target = encoder.encode(name)
    return names.filter { encoder.encode($0).primary == target.primary }
}
```

## Thread Safety

`Metaphone3` is fully thread-safe and conforms to `Sendable`. You can safely share a single encoder across multiple threads or actors:

```swift
let encoder = Metaphone3()

await withTaskGroup(of: PhoneticEncoding.self) { group in
    for name in names {
        group.addTask {
            encoder.encode(name)
        }
    }
}
```

### Underlying Implementation

The library also exposes `Metaphone3Encoder`, the underlying port of the Metaphone3 algorithm. This class provides direct access to the encoding logic but is **not** thread-safe and returns tuples rather than `PhoneticEncoding` values. Prefer `Metaphone3` for most use cases.

## License

This project is licensed under the BSD 3-Clause License - see the [LICENSE](LICENSE) file for details.
