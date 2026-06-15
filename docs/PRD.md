# CloseCheck PRD

## Positioning

CloseCheck is a compact Mac utility for people who run uploads, exports, backups, model jobs, or long browser tasks and want a quick answer before closing the MacBook lid.

## MVP

- Menu bar status: Ready, Check, Not ready
- Reads external power and external display state
- Shows battery percentage when available
- Offers a 30-minute temporary keep-awake switch
- Releases the keep-awake assertion on quit

## V1 Upgrade Path

- Notification before keep-awake expires
- User-selectable durations
- Launch at login
- Recent task checklist
- DeskBuddy companion mode: DeskBuddy can surface CloseCheck state as a character mood/status

## App Store Path

1. Keep the app sandbox-friendly and transparent.
2. Package as a normal `.app` through Xcode.
3. Add a privacy policy stating no data collection.
4. Avoid claims that the app can guarantee closed-lid operation in every hardware setup.
