import Foundation
import Domain
import AppCore

@MainActor
final class GreetingViewModel: ObservableObject {
    @Published var title: String = "Eli Template"
    @Published var greeting: String = "..."

    private let fetchGreeting: FetchGreetingUseCase

    init(fetchGreeting: FetchGreetingUseCase = Container.shared.resolve(FetchGreetingUseCase.self)) {
        self.fetchGreeting = fetchGreeting
    }

    func refresh() async {
        do {
            greeting = try await fetchGreeting.execute()
        } catch {
            greeting = "Error: \(error.localizedDescription)"
        }
    }
}
