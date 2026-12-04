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
}

