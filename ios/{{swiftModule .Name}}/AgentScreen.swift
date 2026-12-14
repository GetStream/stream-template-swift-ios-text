import StreamAgentsUI
import SwiftUI

/// The conversation with the agent, in the SDK's default chat UI.
struct AgentScreen: View {
    @StateObject private var state: AgentSessionState

    init() {
        signIn()
        _state = StateObject(
            wrappedValue: AgentSessionState.create {
                try await startSession()
            }
        )
    }

    var body: some View {
        AgentSessionView(state: state)
    }
}
