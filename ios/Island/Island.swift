import ActivityKit
import SwiftUI
import WidgetKit

@main
struct TetherIsland: Widget {

    var body: some WidgetConfiguration {
        ActivityConfiguration(for: PhoneStatus.self) { context in
            HStack(spacing: 14) {
                Connection(context: context)
                VStack(alignment: .leading, spacing: 5) {
                    Text(context.attributes.name).font(.headline).lineLimit(1)
                    Networks(context: context)
                }
                Spacer(minLength: 0)
                Charge(context: context)
            }
            .padding(16)
            .activityBackgroundTint(.black)
            .foregroundStyle(.white)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) { Connection(context: context) }
                DynamicIslandExpandedRegion(.center) {
                    Text(context.attributes.name).font(.headline).lineLimit(1)
                }
                DynamicIslandExpandedRegion(.trailing) { Charge(context: context) }
                DynamicIslandExpandedRegion(.bottom) {
                    Networks(context: context).padding(.top, 5)
                }
            } compactLeading: {
                CompactSide(context: context, leading: true)
            } compactTrailing: {
                CompactSide(context: context, leading: false)
            } minimal: {
                Connection(context: context)
            }
        }
    }
}

private struct CompactSide: View {
    @Environment(\.layoutDirection) private var direction
    let context: ActivityViewContext<PhoneStatus>
    let leading: Bool
    var body: some View {
        if leading == (direction == .leftToRight) { Connection(context: context) }
        else { DualSignal(context: context) }
    }
}

private struct Connection: View {
    let context: ActivityViewContext<PhoneStatus>
    var body: some View {
        if context.state.connected && context.isStale {
            Image(systemName: "clock.fill").foregroundStyle(.white).accessibilityLabel(Text("Status outdated"))
        } else if context.state.connected {
            Image(systemName: "link").foregroundStyle(.white).accessibilityLabel(Text("Connected"))
        } else {
            Image(systemName: "antenna.radiowaves.left.and.right.slash")
                .foregroundStyle(.white).accessibilityLabel(Text("Disconnected"))
        }
    }
}

private struct DualSignal: View {
    let context: ActivityViewContext<PhoneStatus>
    // Carrier names and service errors are not radio technologies and do not fit the compact Island.
    private static func radioType(_ value: String) -> String? {
        let type = value.uppercased().trimmingCharacters(in: .whitespacesAndNewlines)
        return ["5G", "5G+", "LTE", "LTE+", "4G", "4G+", "3G", "H+", "H", "E", "G"].contains(type) ? type : nil
    }

    var body: some View {
        let lines = context.state.connected && !context.isStale ? context.state.lines.sorted { $0.slot < $1.slot } : []
        let stacked = lines.count != 1
        VStack(spacing: 1) {
            ForEach(0..<(stacked ? 2 : 1), id: \.self) { index in
                let line = lines.indices.contains(index) ? lines[index] : nil
                let level = min(4, max(0, line?.bars ?? 0))
                HStack(alignment: .bottom, spacing: 2) {
                    HStack(alignment: .bottom, spacing: 1.5) {
                        ForEach(0..<4, id: \.self) { bar in
                            RoundedRectangle(cornerRadius: 0.8)
                                .fill(Color.white.opacity(bar < level ? 1 : 0.28))
                                .frame(width: 3, height: stacked ? CGFloat(2 + bar * 2) : CGFloat(4 + bar * 3))
                        }
                    }
                    if let line, let network = Self.radioType(line.network) {
                        Text(network)
                            .font(.system(size: stacked ? 7 : 9, weight: .semibold))
                            .lineLimit(1)
                            .fixedSize()
                            .foregroundStyle(.white)
                    }
                }
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(Text("SIM \(line?.slot ?? (index + 1)), \(level)/4, \(line?.network ?? "")"))
            }
        }
        .environment(\.layoutDirection, .leftToRight)
    }
}

private struct Bars: View {
    let level: Int
    var body: some View {
        Image(systemName: "cellularbars", variableValue: Double(min(max(level, 0), 4)) / 4.0)
            .symbolRenderingMode(.hierarchical)
            .foregroundStyle(.white)
            .font(.system(size: 12, weight: .semibold))
            .accessibilityLabel(Text("\(level)/4"))
    }
}

private struct Charge: View {
    let context: ActivityViewContext<PhoneStatus>
    var body: some View {
        if !context.isStale, context.state.connected, let battery = context.state.battery {
            HStack(spacing: 1) {
                if context.state.charging { Image(systemName: "bolt.fill").font(.caption2) }
                Text("\(battery)%").monospacedDigit()
            }
            .font(.caption.weight(.semibold))
            .foregroundStyle(battery <= 15 ? Color.red : Color.white)
            .lineLimit(1).minimumScaleFactor(0.75)
        } else {
            Image(systemName: "iphone").foregroundStyle(.secondary)
        }
    }
}

private struct Networks: View {
    let context: ActivityViewContext<PhoneStatus>
    var body: some View {
        HStack(spacing: 12) {
            if !context.state.connected {
                Text("Disconnected")
            } else if context.isStale {
                Text("Status outdated")
            } else if context.state.lines.isEmpty {
                Text("Connected")
            } else {
                ForEach(context.state.lines, id: \.slot) { line in
                    HStack(spacing: 5) {
                        Text("SIM \(line.slot)").foregroundStyle(.secondary)
                        Bars(level: line.bars)
                        Text(line.network).lineLimit(1)
                    }
                }
            }
        }.font(.caption.weight(.medium))
    }
}
