# CloseCheck

CloseCheck is a tiny macOS menu bar app that checks whether a MacBook looks ready before the user closes the lid.

The MVP focuses on:

- External display detection
- Power connection detection
- Battery percentage display
- Best-effort clamshell state reading
- A temporary 30-minute keep-awake assertion

It intentionally does not promise to bypass every macOS sleep path. The safer product angle is "check before closing" plus a short keep-awake session for uploads, renders, backups, and AI jobs.

## Run

```sh
swift run CloseCheck
```

## Test

```sh
swift test
```

## App Store Notes

- Use public macOS APIs only.
- Avoid private sleep-prevention claims.
- Explain that wake locks are temporary and user controlled.
- Add onboarding text before shipping so users understand what macOS may still do when the lid closes.
