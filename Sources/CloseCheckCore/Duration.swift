import Foundation

public struct WakeDuration: Equatable, Sendable {
    public let seconds: TimeInterval

    public static func minutes(_ value: TimeInterval) -> WakeDuration {
        WakeDuration(seconds: value * 60)
    }
}
