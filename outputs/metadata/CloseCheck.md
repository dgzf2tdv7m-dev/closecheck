# CloseCheck App Store Metadata

## App Information

- Name: CloseCheck · Lid Safety
- Subtitle: MacBook lid safety check
- Price: USD 2.99
- Category: Utilities
- Platform: macOS
- Privacy URL: https://dgzf2tdv7m-dev.github.io/closecheck/privacy
- Support URL: https://dgzf2tdv7m-dev.github.io/closecheck/support

## Promotional Text

Check your MacBook's lid-close readiness from the menu bar before starting uploads, renders, backups, or long-running work.

## Description

CloseCheck is a focused macOS menu bar utility for people who close their MacBook lid while using an external display or running work that should not be interrupted.

Before you close the lid, CloseCheck checks key local signals and gives you a clear readiness status:

- External display detected
- Power connection status
- Battery percentage, when available
- Best-effort lid state reading
- Temporary 30-minute keep-awake control

CloseCheck is intentionally conservative. It does not claim to override every macOS sleep behavior or replace system settings. Instead, it gives you a fast pre-close check so you can catch the common problems first: no external display, no external power, or a missing temporary wake assertion.

Use it before presentations, desk setups, file transfers, backups, video exports, and AI jobs where a quick lid-safety check can save time.

## Keywords

MacBook lid,clamshell,external display,keep awake,sleep,menu bar,battery,power,utilities,macOS

## What's New

Initial release with menu bar lid-readiness checks, power and display status, battery percentage display, and a temporary keep-awake control.

## Review Notes

CloseCheck uses public macOS APIs to read local power, battery, display, and best-effort lid state information. The app is a menu bar utility and does not collect user data, create accounts, use analytics, or send device status to a server.

The keep-awake feature creates a temporary user-controlled IOKit power assertion for 30 minutes. It is presented as a temporary helper and not as a guarantee that macOS will ignore all lid-close sleep behavior.

## App Privacy

Data collection: None.

CloseCheck processes device status locally on the Mac. No personal data, diagnostics, analytics, identifiers, or usage data are collected or transmitted by the app.
