import Support

let text = "Cracking the Coding Interview"

/// 1. The first character of text.
func firstChar() -> Character {
    return text.first!
}

/// 2. The last character of text.
func lastChar() -> Character {
    return text.last!
}

/// 3. The first word, "Cracking", as a String (use prefix).
func firstWord() -> String {
    return text.hasPrefix("Cracking")
}
