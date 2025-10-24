import Foundation
import Domain

public protocol GreetingRepository {
    func fetchGreeting() async throws -> String
}

public final class GreetingRepositoryImpl: GreetingRepository {
    private let api: any APIClient

    public init(api: any APIClient) { self.api = api }

    public func fetchGreeting() async throws -> String {
        try await api.getGreeting()
    }
}
