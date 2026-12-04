import Testing
import Support
@testable import Lesson03_Strings

@Suite("Lesson 03 · Strings")
struct Lesson03Checks {
    @Test("1. firstChar", .disabled(if: Todo.notStarted {
        _ = firstChar()
    }, "⏭ not started"))
    func check_firstChar() { #expect(firstChar() == "C")}

    @Test("2. lastChar", .disabled(if: Todo.notStarted {
        _ = lastChar()
    }, "⏭ not started"))
    func check_lasCgar() { #expect(lastChar() == "w")}

    @Test("2. firstWord", .disabled(if: Todo.notStarted {
        _ = firstWord()
    }, "⏭ not started"))
    func check_firsWord() {#expect(firstWord() == "Cracking")}

    @Test("3. reversedText", .disabled(if: Todo.notStarted {
        _ = reversedText()}, "⏭ not started"))
    func check_reversedText() {
        #expect(reversedText() == "weivretnI gnidoC eht gnikcarC" )
    }

    @Test("5. lowercaseText", .disabled(if: Todo.notStarted { _ = lowercaseText() }, "⏭ not started"))
    func check_lowercaseText() {
        #expect(lowercaseText() == "cracking the coding interview")
    }

    @Test("6. countI")
    func check_countI() {
        #expect(countI() == 3)
    }

    @Test("7. words")
    func check_words() {
        #expect(words() == ["Cracking", "the", "Coding", "Interview"])
    }

    @Test("8. urlified")
    func check_urilified() {
        #expect(urlified() == "Cracking%20the%20Coding%20Interview")
    }

    @Test("9. hasCoding")
    func check_hasCoding() {
        #expect(hasCoding() == true)
    }

    @Test("10. letterPosition")
    func check_letterPosition() { #expect(letterPosition() == 2) }

    @Test("11. characterAtNine")
    func check_characterAtNine() {
        #expect(characterAtNine() == "t")
    }
}

