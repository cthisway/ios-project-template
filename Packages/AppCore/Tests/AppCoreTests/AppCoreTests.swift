import XCTest
@testable import AppCore

final class AppCoreTests: XCTestCase {
    func testContainerResolves() {
        _ = Container.shared.resolve(FetchGreetingUseCase.self)
        XCTAssertTrue(true)
    }
}
