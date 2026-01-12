# Getting Started

Learn how to use MetaphonicSwift to match names and words phonetically.

## Overview

MetaphonicSwift makes it easy to compare strings by how they sound rather
than how they're spelled. This is useful for:

- Name matching in databases
- Search functionality with typo tolerance
- Deduplication of contact lists
- Fuzzy autocomplete

## Basic Usage

Create a ``Metaphone3`` encoder and call ``Metaphone3/encode(_:)`` to get
the phonetic encoding of a string:

```swift
import MetaphonicSwift

let encoder = Metaphone3()
let encoding = encoder.encode("Smith")

print(encoding.primary)    // "SM0"
print(encoding.secondary)  // Optional("XMT")
```

The encoding contains:
- **primary**: The most likely pronunciation
- **secondary**: An alternate pronunciation (if one exists)

## Matching Names

Use ``Metaphone3/matches(_:_:)`` to check if two strings sound alike:

```swift
let encoder = Metaphone3()

encoder.matches("Smith", "Smyth")     // true
encoder.matches("Catherine", "Katherine")  // true
encoder.matches("Smith", "Jones")     // false
```

Or use the convenient String extension:

```swift
"Smith".soundsLike("Smyth")  // true
```

## Batch Processing

Encode multiple strings at once:

```swift
let names = ["John", "Jon", "Juan", "Jane"]
let encodings = encoder.encode(contentsOf: names)

// Group by phonetic similarity
let groups = names.groupedByPhonetic()
// ["JN": ["John", "Jon", "Juan"], "JN": ["Jane"]]
```

## Thread Safety

``Metaphone3`` is fully thread-safe. You can safely share an encoder
across multiple threads:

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

## Next Steps

- Learn about ``Metaphone3/Configuration-swift.struct`` to customize encoding
- See <doc:ConfigurationGuide> for detailed configuration options
