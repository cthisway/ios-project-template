import Foundation
import Domain
import Data

public final class Container {
    public static let shared = Container()

    private var factories: [String: () -> Any] = [:]

    public init() {
        // UseCase
        register(FetchGreetingUseCase.self) {
            let repo = GreetingRepositoryImpl(api: MockAPIClient())
            return FetchGreetingUseCaseImpl(repository: repo)
        }
    }

    public func register<T>(_ type: T.Type, factory: @escaping () -> T) {
        factories[String(reflecting: type)] = factory
    }

    public func resolve<T>(_ type: T.Type) -> T {
        guard let value = factories[String(reflecting: type)]?() as? T else {
            fatalError("No registration for \(type)")
        }
        return value
    }
}

// MARK: - UseCase Implementation
public final class FetchGreetingUseCaseImpl: FetchGreetingUseCase {
    private let repository: GreetingRepository
    public init(repository: GreetingRepository) { self.repository = repository }
    public func execute() async throws -> String {
        try await repository.fetchGreeting()
    }
}
