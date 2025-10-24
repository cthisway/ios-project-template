import XCTest
@testable import Data

final class DataTests: XCTestCase {
    func testMockAPI() async throws {
        let api = MockAPIClient()
        let str = try await api.getGreeting()
        XCTAssertFalse(str.isEmpty)
    }
}
