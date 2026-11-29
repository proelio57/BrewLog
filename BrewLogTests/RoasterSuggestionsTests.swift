import XCTest
@testable import BrewLog

final class RoasterSuggestionsTests: XCTestCase {
    func testEachRoasterOnceMostUsedFirst() {
        let all = RoasterSuggestions.all(["Fjord", "  Bonanza ", "bonanza", "", "April", "Bonanza"])
        XCTAssertEqual(all, ["Bonanza", "April", "Fjord"])
    }

    func testTypingFiltersByNameStartFirst() {
        let known = ["Coffee Collective", "La Cabra", "Calendar Coffee"]
        XCTAssertEqual(RoasterSuggestions.matching(known, query: "ca"), ["Calendar Coffee", "La Cabra"])
        XCTAssertEqual(RoasterSuggestions.matching(known, query: "COFFEE"), ["Coffee Collective", "Calendar Coffee"])
    }

    func testNothingWhenTheNameIsAlreadyKnown() {
        XCTAssertEqual(RoasterSuggestions.matching(["La Cabra"], query: "la cabra"), [])
    }

    func testEmptyQueryShowsTheList() {
        XCTAssertEqual(RoasterSuggestions.matching(["A", "B"], query: " "), ["A", "B"])
    }
}
