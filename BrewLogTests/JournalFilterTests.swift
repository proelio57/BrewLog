import XCTest
@testable import BrewLog

final class JournalFilterTests: XCTestCase {
    func testAllMatchesEverything() {
        let filter = JournalFilter()
        XCTAssertFalse(filter.isActive)
        XCTAssertTrue(filter.matches(isEspresso: true, isReviewed: true, bean: nil, recipe: "A"))
        XCTAssertTrue(filter.matches(isEspresso: false, isReviewed: false, bean: "B", recipe: "A"))
    }

    func testKind() {
        var filter = JournalFilter(kind: .espresso)
        XCTAssertTrue(filter.matches(isEspresso: true, isReviewed: true, bean: nil, recipe: "A"))
        XCTAssertFalse(filter.matches(isEspresso: false, isReviewed: true, bean: nil, recipe: "A"))
        filter.kind = .filter
        XCTAssertFalse(filter.matches(isEspresso: true, isReviewed: true, bean: nil, recipe: "A"))
        XCTAssertTrue(filter.matches(isEspresso: false, isReviewed: true, bean: nil, recipe: "A"))
    }

    func testToReviewBeanAndRecipeCombine() {
        let filter = JournalFilter(kind: .all, toReview: true, bean: "Booze Cruise · DAK", recipe: "9 Bar Espresso")
        XCTAssertTrue(filter.isActive)
        XCTAssertTrue(filter.matches(isEspresso: true, isReviewed: false, bean: "Booze Cruise · DAK", recipe: "9 Bar Espresso"))
        XCTAssertFalse(filter.matches(isEspresso: true, isReviewed: true, bean: "Booze Cruise · DAK", recipe: "9 Bar Espresso"))
        XCTAssertFalse(filter.matches(isEspresso: true, isReviewed: false, bean: nil, recipe: "9 Bar Espresso"))
        XCTAssertFalse(filter.matches(isEspresso: true, isReviewed: false, bean: "Booze Cruise · DAK", recipe: "Other"))
    }

    func testOptionsMostFrequentFirst() {
        XCTAssertEqual(JournalFilter.options(["B", "A", nil, "", "B", "C", "A", "B"]), ["B", "A", "C"])
    }

    func testBeansAreGroupedByRoaster() {
        func bean(_ name: String, _ roaster: String) -> JournalFilter.BeanOption {
            .init(name: name, roaster: roaster, display: roaster.isEmpty ? name : "\(name) · \(roaster)")
        }
        let groups = JournalFilter.beansByRoaster([
            bean("Kenya", "DAK"), bean("Blackberry Dust", "DAK"), bean("Guji", ""), bean("Kenya", "DAK"), bean("Ruiru", "April"),
        ])
        XCTAssertEqual(groups.map(\.roaster), ["April", "DAK", ""])
        XCTAssertEqual(groups[1].beans.map(\.name), ["Blackberry Dust", "Kenya"])
        XCTAssertEqual(groups[2].beans.map(\.name), ["Guji"])
    }
}


final class PickerOptionGroupTests: XCTestCase {
    func testBeansAreListedUnderTheirRoaster() {
        let options = [
            PickerOption(id: UUID(), name: "Sticky Pudding", group: "DAK Coffee"),
            PickerOption(id: UUID(), name: "Äthiopien", group: "Pure Coffee"),
            PickerOption(id: UUID(), name: "Blackberry Dust", group: "DAK COFFEE"),
            PickerOption(id: UUID(), name: "Guji", group: ""),
        ]
        let groups = PickerOption.grouped(options)
        XCTAssertEqual(groups.map(\.title), ["DAK Coffee", "Pure Coffee", "Other"])
        XCTAssertEqual(groups[0].options.map(\.name), ["Blackberry Dust", "Sticky Pudding"])
    }
}
