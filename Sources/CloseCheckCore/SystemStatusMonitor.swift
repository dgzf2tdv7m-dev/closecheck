import CoreGraphics
import Foundation
import IOKit
import IOKit.ps

public final class SystemStatusMonitor: Sendable {
    public init() {}

    public func snapshot() -> SystemSnapshot {
        SystemSnapshot(
            isOnExternalPower: isOnExternalPower(),
            hasExternalDisplay: hasExternalDisplay(),
            lidIsClosed: lidIsClosed(),
            batteryPercent: batteryPercent()
        )
    }

    private func hasExternalDisplay() -> Bool {
        var displays = [CGDirectDisplayID](repeating: 0, count: 16)
        var count: UInt32 = 0
        let error = CGGetOnlineDisplayList(UInt32(displays.count), &displays, &count)
        guard error == .success else { return false }

        return displays.prefix(Int(count)).contains { displayID in
            CGDisplayIsBuiltin(displayID) == 0
        }
    }

    private func isOnExternalPower() -> Bool {
        guard let info = IOPSCopyPowerSourcesInfo()?.takeRetainedValue(),
              let powerType = IOPSGetProvidingPowerSourceType(info)?.takeRetainedValue() else {
            return false
        }

        return (powerType as String) == (kIOPSACPowerValue as String)
    }

    private func batteryPercent() -> Int? {
        guard let info = IOPSCopyPowerSourcesInfo()?.takeRetainedValue(),
              let sources = IOPSCopyPowerSourcesList(info)?.takeRetainedValue() as? [CFTypeRef] else {
            return nil
        }

        for source in sources {
            guard let description = IOPSGetPowerSourceDescription(info, source)?.takeUnretainedValue() as? [String: Any],
                  let current = description[kIOPSCurrentCapacityKey] as? Int,
                  let max = description[kIOPSMaxCapacityKey] as? Int,
                  max > 0 else {
                continue
            }
            return Int((Double(current) / Double(max) * 100).rounded())
        }

        return nil
    }

    private func lidIsClosed() -> Bool? {
        let service = IOServiceGetMatchingService(kIOMainPortDefault, IOServiceMatching("IOPMrootDomain"))
        guard service != 0 else { return nil }
        defer { IOObjectRelease(service) }

        guard let value = IORegistryEntryCreateCFProperty(
            service,
            "AppleClamshellState" as CFString,
            kCFAllocatorDefault,
            0
        )?.takeRetainedValue() else {
            return nil
        }

        return value as? Bool
    }
}
