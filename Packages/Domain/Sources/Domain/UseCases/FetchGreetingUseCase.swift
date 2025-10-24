public protocol FetchGreetingUseCase {
    func execute() async throws -> String
}
