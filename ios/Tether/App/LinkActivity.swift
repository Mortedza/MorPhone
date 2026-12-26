import ActivityKit
import SwiftUI
import TetherCore

@available(iOS 16.2, *)
@MainActor
enum LinkActivity {
    typealias Live = Activity<PhoneStatus>
    static var current: Live? {
        Live.activities.first { $0.activityState == .active || $0.activityState == .stale }
    }

    static func content(_ model: AppModel) -> ActivityContent<PhoneStatus.ContentState> {
        let connected = model.linkState.isConnected
        let phone = connected ? model.liveStatus : nil
        let lines = phone?.sims.sorted { $0.slot < $1.slot }.prefix(2).map { sim in
            PhoneStatus.Line(slot: sim.slot + 1, bars: sim.hasService ? sim.signal : 0,
                             network: sim.hasService ? (sim.net ?? sim.carrier) :
                                (sim.service == "emergency" ? "SOS" : String(localized: "No service")))
        } ?? []
        let state = PhoneStatus.ContentState(connected: connected, battery: phone?.battery,
                                             charging: phone?.charging ?? false, lines: lines)
        return ActivityContent(state: state, staleDate: (model.lastPhoneUpdate ?? Date()).addingTimeInterval(900))
    }

    static func refresh(_ model: AppModel) {
        guard let live = current else { return }
        let next = content(model)
        if live.content.state == next.state, let expiry = live.content.staleDate,
           expiry.timeIntervalSinceNow > 600 { return }
        Task { await live.update(next) }
    }

    static func end() {
        for live in Live.activities {
            Task { await live.end(nil, dismissalPolicy: .immediate) }
        }
    }
}

@available(iOS 16.2, *)
struct LinkActivityControl: View {
    @Environment(\.appModel) private var model
    @Environment(\.scenePhase) private var phase
    @State private var active = false
    @State private var failed = false
    @State private var observed: Activity<PhoneStatus>?

    var body: some View {
        Button {
            if active {
                LinkActivity.end()
                observed = nil
                active = false
            } else {
                do {
                    observed = try LinkActivity.current ?? Activity<PhoneStatus>.request(
                        attributes: PhoneStatus(name: model.peerName),
                        content: LinkActivity.content(model), pushType: nil)
                    active = true
                } catch { failed = true }
            }
        } label: {
            Label(active ? "Stop Live Activity" : "Show on Dynamic Island", systemImage: "iphone")
        }
        .onAppear { sync() }
        .onChangeCompat(of: phase) { if $0 == .active { sync() } }
        .task(id: observed?.id) {
            guard let live = observed else { return }
            for await state in live.activityStateUpdates {
                guard !Task.isCancelled else { return }
                if state == .ended || state == .dismissed { sync(); break }
            }
        }
        .alert("Live Activity unavailable", isPresented: $failed) {
            Button("OK") {}
        } message: {
            Text("Check Live Activities in iPhone Settings and keep the app extension when signing.")
        }
    }

    private func sync() {
        observed = LinkActivity.current
        active = observed != nil
    }
}
