import ActivityKit
import Foundation

@available(iOS 16.2, *)
struct PhoneStatus: ActivityAttributes {
    struct Line: Codable, Hashable {
        let slot: Int
        let bars: Int
        let network: String
    }
    struct ContentState: Codable, Hashable {
        let connected: Bool
        let battery: Int?
        let charging: Bool
        let lines: [Line]
    }
    let name: String
}
