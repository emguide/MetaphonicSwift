// MARK: - Helper Functions

extension Metaphone3Encoder {

    // MARK: - Character and String Matching

    /// Returns the character at the given offset from current index, or nil if out of bounds.
    func charAt(_ offset: Int) -> Character? {
        let idx = index + offset
        guard idx >= 0 && idx < input.count else { return nil }
        return input[idx]
    }

    /// Returns true if the character at the given offset equals the specified character.
    func charAt(_ offset: Int, _ c: Character) -> Bool {
        charAt(offset) == c
    }

    /// Returns true if the next character equals the specified character.
    func charNextIs(_ c: Character) -> Bool {
        charAt(1, c)
    }

    /// Returns true if the character at the given offset is a vowel.
    func isVowelAt(_ offset: Int) -> Bool {
        guard let c = charAt(offset) else { return false }
        return isVowel(c)
    }

    /// Returns true if one of the given substrings is located at the relative offset.
    ///
    /// - Parameters:
    ///   - offset: The offset from the current index.
    ///   - vals: The substrings to check for.
    /// - Returns: True if any substring matches at the offset.
    func stringAt(_ offset: Int, _ vals: String...) -> Bool {
        stringAt(offset, vals)
    }

    /// Returns true if one of the given substrings is located at the relative offset.
    func stringAt(_ offset: Int, _ vals: [String]) -> Bool {
        let start = index + offset

        // Basic bounds check
        guard start >= 0, start < input.count else { return false }

        // If shortest input would make us run out of chars, none could match
        guard let shortest = vals.first, start + shortest.count <= input.count else { return false }

        for val in vals {
            // Bounds check - if we fail, rest of list is too long
            guard start + val.count <= input.count else { return false }

            // Check each character
            var matches = true
            for (i, c) in val.enumerated() {
                if input[start + i] != c {
                    matches = false
                    break
                }
            }

            if matches {
                return true
            }
        }

        return false
    }

    /// Returns true if the given offset is the start of the string and it starts with one of the vals.
    func stringAtStart(_ offset: Int, _ vals: String...) -> Bool {
        guard offset == -index else { return false }
        return stringAt(offset, vals)
    }

    /// Returns true if one of the substrings is at the offset AND uses all remaining letters.
    func stringAtEnd(_ offset: Int, _ vals: String...) -> Bool {
        stringAtEnd(offset, vals)
    }

    /// Returns true if one of the substrings is at the offset AND uses all remaining letters.
    func stringAtEnd(_ offset: Int, _ vals: [String]) -> Bool {
        let start = index + offset

        // Basic bounds check
        guard start >= 0, start < input.count else { return false }

        // If shortest input would make us run out of chars, none could match
        guard let shortest = vals.first, start + shortest.count <= input.count else { return false }

        for val in vals {
            let endPos = start + val.count

            // Bounds check
            if endPos > input.count {
                return false
            }

            // Must land exactly at end of input
            guard endPos == input.count else { continue }

            // Check each character
            var matches = true
            for (i, c) in val.enumerated() {
                if input[start + i] != c {
                    matches = false
                    break
                }
            }

            if matches {
                return true
            }
        }

        return false
    }

    /// Returns true if the input starts with one of the given values.
    func stringStart(_ vals: String...) -> Bool {
        stringAt(-index, vals)
    }

    /// Returns true if the input ends with one of the given values (regardless of current position).
    func stringEnd(_ vals: String...) -> Bool {
        for val in vals {
            let startIdx = input.count - val.count
            guard startIdx >= 0 else { return false }

            var matches = true
            for (i, c) in val.enumerated() {
                if input[startIdx + i] != c {
                    matches = false
                    break
                }
            }

            if matches {
                return true
            }
        }

        return false
    }

    /// Returns true if the input exactly matches one of the given values.
    func stringExact(_ vals: String...) -> Bool {
        for val in vals {
            guard val.count == input.count else {
                if val.count > input.count {
                    return false
                }
                continue
            }

            var matches = true
            for (i, c) in val.enumerated() {
                if input[i] != c {
                    matches = false
                    break
                }
            }

            if matches {
                return true
            }
        }

        return false
    }

    /// Returns true if the input contains the given substring.
    func stringContains(_ val: String) -> Bool {
        let lastPossibleStart = input.count - val.count
        guard lastPossibleStart >= 0 else { return false }

        let valChars = Array(val)

        for i in 0...lastPossibleStart {
            var matches = true
            for (j, c) in valChars.enumerated() {
                if input[i + j] != c {
                    matches = false
                    break
                }
            }

            if matches {
                return true
            }
        }

        return false
    }

    // MARK: - Vowel Detection

    /// Returns true if the character is a vowel (including accented vowels).
    func isVowel(_ c: Character) -> Bool {
        switch c {
        case "A", "E", "I", "O", "U", "Y",
             "À", "Á", "Â", "Ã", "Ä", "Å", "Æ",
             "È", "É", "Ê", "Ë",
             "Ì", "Í", "Î", "Ï",
             "Ò", "Ó", "Ô", "Õ", "Ö", "Ø",
             "Ù", "Ú", "Û", "Ü", "Ý",
             "\u{C29F}", "\u{C28C}":
            return true
        default:
            return false
        }
    }

    /// Returns true if there's a front vowel at the offset.
    func frontVowel(_ offset: Int) -> Bool {
        charAt(offset, "E") || charAt(offset, "I") || charAt(offset, "Y")
    }

    /// Returns true if the input appears to be Slavo-Germanic in origin.
    func isSlavoGermanic() -> Bool {
        stringStart("SCH", "SW") || input.first == "J" || input.first == "W"
    }

    // MARK: - Buffer Management

    /// Adds a character to both primary and secondary buffers.
    func metaphAdd(_ c: Character) {
        metaphAddAlt(c, c)
    }

    /// Adds a string to both primary and secondary buffers.
    func metaphAdd(_ s: String) {
        metaphAddStr(s, s)
    }

    /// Adds different characters to primary and secondary buffers.
    ///
    /// Pass `nil` to skip adding to that buffer.
    func metaphAddAlt(_ prim: Character?, _ second: Character?) {
        if let p = prim {
            // Don't duplicate added A's
            if !(p == "A" && primaryBuffer.last == "A") {
                primaryBuffer.append(p)
            }
        }

        if let s = second {
            // Don't duplicate added A's
            if !(s == "A" && secondaryBuffer.last == "A") {
                secondaryBuffer.append(s)
            }
        }
    }

    /// Adds different strings to primary and secondary buffers.
    func metaphAddStr(_ prim: String, _ second: String) {
        // Don't duplicate added A's
        if !(prim == "A" && primaryBuffer.last == "A") {
            primaryBuffer.append(contentsOf: prim)
        }

        // Don't duplicate added A's
        if !second.isEmpty && !(second == "A" && secondaryBuffer.last == "A") {
            secondaryBuffer.append(contentsOf: second)
        }
    }

    /// Adds encoding based on exact/approximate mode with alternates.
    func metaphAddExactApproxAlt(_ exact: String, _ altExact: String, _ main: String, _ alt: String) {
        if encodeExact {
            metaphAddStr(exact, altExact)
        } else {
            metaphAddStr(main, alt)
        }
    }

    /// Adds encoding based on exact/approximate mode.
    func metaphAddExactApprox(_ exact: String, _ main: String) {
        if encodeExact {
            metaphAddStr(exact, exact)
        } else {
            metaphAddStr(main, main)
        }
    }

    // MARK: - Index Management

    /// Skips vowels starting at the given position.
    func skipVowels(_ at: Int) -> Int {
        let pos = at
        guard pos >= 0 else { return 0 }
        guard pos < input.count else { return input.count }

        var c = input[pos]
        var off = pos - index

        while isVowel(c) || c == "W" {
            if stringAt(off, "WICZ", "WITZ", "WIAK") ||
               stringAt(off - 1, "EWSKI", "EWSKY", "OWSKI", "OWSKY") ||
               stringAtEnd(off, "WICKI", "WACKI") {
                break
            }

            off += 1

            if charAt(off - 1, "W") &&
               charAt(off, "H") &&
               !stringAt(off, "HOP", "HIDE", "HARD", "HEAD", "HAWK", "HERD", "HOOK", "HAND", "HOLE",
                        "HEART", "HOUSE", "HOUND", "HAMMER") {
                off += 1
            }

            if index + off > lastIndex {
                break
            }

            c = input[index + off]
        }

        return index + off - 1
    }

    /// Advances the counter based on encode vowels setting.
    func advanceCounter(_ noEncodeVowel: Int, _ encodeVowel: Int) {
        if encodeVowels {
            index += encodeVowel
        } else {
            index += noEncodeVowel
        }
    }

    // MARK: - Word Root Matching

    /// Tests whether the word is the root or a regular English inflection of it.
    ///
    /// For example: "ache", "achy", "aches", "ached", "aching", "achingly"
    func rootOrInflections(_ inWord: [Character], _ root: String) -> Bool {
        let rootChars = Array(root)
        let lenDiff = inWord.count - rootChars.count

        // No alternate shorter than the root
        guard lenDiff >= 0 else { return false }

        // Check if root matches the beginning
        for (i, c) in rootChars.enumerated() {
            if inWord[i] != c {
                return false
            }
        }

        // Root matches, now check inflections
        if lenDiff == 0 {
            return true
        }

        let suffix = Array(inWord[rootChars.count...])

        if lenDiff == 3 && suffix == Array("ING") {
            return true
        } else if lenDiff == 5 && suffix == Array("INGLY") {
            return true
        } else if lenDiff == 1 && suffix[0] == "Y" {
            return true
        } else if lenDiff == 1 && suffix[0] == "S" {
            return true
        } else if lenDiff == 2 && suffix == Array("ES") {
            return true
        } else if lenDiff == 2 && suffix == Array("ED") {
            return true
        } else if lenDiff == 1 && suffix[0] == "D" {
            return true
        }

        return false
    }

    /// Convenience wrapper for rootOrInflections using the full input.
    func rootOrInflections(_ root: String) -> Bool {
        rootOrInflections(input, root)
    }

    /// Convenience wrapper for rootOrInflections using a slice of input.
    func rootOrInflections(from offset: Int, _ root: String) -> Bool {
        guard offset >= 0 && offset < input.count else { return false }
        return rootOrInflections(Array(input[offset...]), root)
    }
}
