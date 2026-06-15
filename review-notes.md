# CloseCheck Review Notes

CloseCheck is a macOS menu bar utility for checking lid-close readiness before users start or continue long-running work.

## Functionality

- Reads local power source status.
- Detects whether an external display is online.
- Shows battery percentage when macOS exposes it.
- Reads best-effort clamshell state from the local I/O registry.
- Provides a user-triggered 30-minute keep-awake assertion.

## Privacy

CloseCheck does not collect user data. It does not use analytics, advertising SDKs, accounts, tracking, or external data services. All system-status checks are processed locally on the user's Mac.

## Review Clarification

The app does not claim to permanently override macOS sleep behavior. The wake feature is temporary, user controlled, and implemented through public IOKit power assertion APIs. The product language is framed as a pre-close readiness check, not as a private sleep-prevention bypass.

## Test Notes

- Build command: `swift build`
- Test command: `swift test`
- Primary executable: `swift run CloseCheck`
