import XCTest
@testable import Domain

final class DomainTests: XCTestCase {
    func testGreetingEquatable() {
        XCTAssertEqual(Greeting(message: "Hi"), Greeting(message: "Hi"))
    }
}
