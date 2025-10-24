import Foundation

public protocol APIClient {
    func getGreeting() async throws -> String
}

public final class MockAPIClient: APIClient, @unchecked Sendable {
    public init() {}
    public func getGreeting() async throws -> String {
        try await Task.sleep(nanoseconds: 100_000_000)
        return "Hello from Data layer 👋"
    }
}
