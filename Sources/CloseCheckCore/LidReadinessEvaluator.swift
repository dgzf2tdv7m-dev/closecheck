import Foundation

public enum LidReadinessLevel: String, Sendable {
    case ready
    case caution
    case blocked
}

public struct SystemSnapshot: Equatable, Sendable {
    public var isOnExternalPower: Bool
    public var hasExternalDisplay: Bool
    public var lidIsClosed: Bool?
    public var batteryPercent: Int?

    public init(
        isOnExternalPower: Bool,
        hasExternalDisplay: Bool,
        lidIsClosed: Bool?,
        batteryPercent: Int?
    ) {
        self.isOnExternalPower = isOnExternalPower
        self.hasExternalDisplay = hasExternalDisplay
        self.lidIsClosed = lidIsClosed
        self.batteryPercent = batteryPercent
    }
}

public struct LidReadinessReport: Equatable, Sendable {
    public let level: LidReadinessLevel
    public let headline: String
    public let shortTitle: String
    public let badge: String
    public let reasons: [String]
}

public enum LidReadinessEvaluator {
    public static func evaluate(snapshot: SystemSnapshot) -> LidReadinessReport {
        var reasons: [String] = []

        if snapshot.hasExternalDisplay {
            reasons.append("External display detected")
        } else {
            reasons.append("No external display")
        }

        if snapshot.isOnExternalPower {
            reasons.append("Power connected")
        } else {
            reasons.append("Running on battery")
        }

        if let batteryPercent = snapshot.batteryPercent {
            reasons.append("Battery \(batteryPercent)%")
        }

        if snapshot.hasExternalDisplay && snapshot.isOnExternalPower {
            return LidReadinessReport(
                level: .ready,
                headline: "Likely ready before lid close",
                shortTitle: "Ready",
                badge: "OK",
                reasons: reasons
            )
        }

        if snapshot.hasExternalDisplay || snapshot.isOnExternalPower {
            return LidReadinessReport(
                level: .caution,
                headline: "Check before closing the lid",
                shortTitle: "Check",
                badge: "!",
                reasons: reasons
            )
        }

        return LidReadinessReport(
            level: .blocked,
            headline: "Not ready for lid close",
            shortTitle: "Not ready",
            badge: "NO",
            reasons: reasons
        )
    }
}
