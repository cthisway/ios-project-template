import SwiftUI
import AppCore

struct ContentView: View {
    @StateObject var viewModel: GreetingViewModel

    var body: some View {
        VStack(spacing: 16) {
            Text(viewModel.title)
                .font(.largeTitle)
            Text(viewModel.greeting)
            Button("Refresh Greeting") {
                Task { await viewModel.refresh() }
            }
        }
        .padding()
        .task { await viewModel.refresh() }
    }
}
