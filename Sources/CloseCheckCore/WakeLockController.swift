import Foundation
import IOKit.pwr_mgt

public enum WakeLockError: LocalizedError {
    case assertionFailed(IOReturn)

    public var errorDescription: String? {
        switch self {
        case .assertionFailed(let code):
            "macOS rejected the wake assertion. IOReturn: \(code)"
        }
    }
}

public final class WakeLockController: @unchecked Sendable {
    private var assertionID = IOPMAssertionID(0)
    private var releaseTimer: Timer?

    public private(set) var isEnabled = false

    public init() {}

    deinit {
        disable()
    }

    public func enable(duration: WakeDuration, reason: String) throws {
        disable()

        let result = IOPMAssertionCreateWithName(
            kIOPMAssertionTypePreventUserIdleSystemSleep as CFString,
            IOPMAssertionLevel(kIOPMAssertionLevelOn),
            reason as CFString,
            &assertionID
        )

        guard result == kIOReturnSuccess else {
            throw WakeLockError.assertionFailed(result)
        }

        isEnabled = true
        releaseTimer = Timer.scheduledTimer(withTimeInterval: duration.seconds, repeats: false) { [weak self] _ in
            self?.disable()
        }
    }

    public func disable() {
        releaseTimer?.invalidate()
        releaseTimer = nil

        if isEnabled {
            IOPMAssertionRelease(assertionID)
        }

        assertionID = 0
        isEnabled = false
    }
}
