import Testing
@testable import CloseCheckCore

@Test func readyWhenExternalDisplayAndPowerArePresent() {
    let report = LidReadinessEvaluator.evaluate(
        snapshot: SystemSnapshot(
            isOnExternalPower: true,
            hasExternalDisplay: true,
            lidIsClosed: false,
            batteryPercent: 91
        )
    )

    #expect(report.level == .ready)
}

@Test func cautionWhenOnlyOneConditionIsPresent() {
    let report = LidReadinessEvaluator.evaluate(
        snapshot: SystemSnapshot(
            isOnExternalPower: true,
            hasExternalDisplay: false,
            lidIsClosed: nil,
            batteryPercent: 42
        )
    )

    #expect(report.level == .caution)
}

@Test func blockedWhenOnBatteryWithoutExternalDisplay() {
    let report = LidReadinessEvaluator.evaluate(
        snapshot: SystemSnapshot(
            isOnExternalPower: false,
            hasExternalDisplay: false,
            lidIsClosed: nil,
            batteryPercent: 22
        )
    )

    #expect(report.level == .blocked)
}
