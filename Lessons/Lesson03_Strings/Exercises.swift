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

    return String(text.prefix(8))
}

/// 4. text reversed, as a String.
func reversedText() -> String {
    return String(text.reversed())
}

/// 5. text in all lowercase.
func lowercaseText() -> String {
    return text.lowercased()
}

/// 6. How many lowercase "i" characters are in text?
func countI() -> Int {
    let countOfI = text.filter { $0 == "i"}

    return countOfI.count
}

/// 7. The words of text as an array of Strings: ["Cracking", "the", "Coding", "Interview"]
func words() -> [String] {

    return text.split(separator: " ").map {String($0)}
}

/// 8. text with every space replaced by "%20"  (this is CtCI problem 1.3!)
func urlified() -> String {
    return text.replacingOccurrences(of: " ", with: "%20")
}

/// 9. Does text contain "Coding"?
func hasCoding() -> Bool {
    if text.contains("Coding") {
        return true
    }
    return false
}


/// 10. The position of  letter  in the alphabet counting from 0 ("a" = 0),
///     using asciiValue. Return it as an Int:  Int(...)
func letterPosition() -> Int {
    let letter: Character = "c"

    return Int(letter.asciiValue! - Character("a").asciiValue!)
}

/// 11. The character at index 9 of text (counting from 0). Use Array(text).
func characterAtNine() -> Character {
    let array = Array(text)
    return array[9]
}
