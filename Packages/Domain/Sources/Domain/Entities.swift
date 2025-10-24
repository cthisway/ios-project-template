public struct Greeting: Sendable, Equatable {
    public let message: String
    public init(message: String) { self.message = message }
}
