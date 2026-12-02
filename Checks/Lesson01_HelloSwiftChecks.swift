import Testing
import Support
@testable import Lesson01_HelloSwift

@Suite("Lesson 01 · Hello Swift")
struct Lesson01Checks {

    @Test("1. myName", .disabled(if: Todo.notStarted { _ = myName() }, "⏭ not started"))
    func check_myName() {
        #expect(!myName().isEmpty, "Return some text in quotes, like \"Sam\".")
    }

    @Test("2. daysInWeek", .disabled(if: Todo.notStarted { _ = daysInWeek() }, "⏭ not started"))
    func check_daysInWeek() {
        #expect(daysInWeek() == 7)
    }
}
