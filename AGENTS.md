# AGENTS.md

<!-- soft-factory-v3:begin -->
## How we deliver
Start sessions with the `foreman` agent (`copilot --agent foreman` or `/agent`). It syncs state, picks the phase and runs
the `factory-*` skills in `.github/skills/`. Vendored from jsburckhardt/toolio plugins/soft-factory-v3 at 2c2659d.

## Docs
- Keep README short: what it is, quickstart, links. Everything else goes in `docs/`.
- Read `docs/architecture/decisions.md` first; it indexes ADRs and components.
- Keep `llms.txt` links current when docs pages are added, moved or removed.
- Dated files are `YYYYMMDD-<slug>.md` (work, adr, spikes).

## Rules
- Questions are not authorisation to change things.
- The owner merges and releases unless delegated.
- Never commit secrets; read credentials from the environment.
- Tooling uses Swift or plain bash; another runtime needs owner approval.
- Do not create unrequested side files; clean up what you create.
- When a task changes build/test/lint commands, update `## Commands` in the same task.

## Commands
- Test FormaKit on the Mac: `swift test --package-path FormaKit`
- Build for device: `xcodebuild -project Forma.xcodeproj -scheme Forma -destination 'generic/platform=iOS' -derivedDataPath build -allowProvisioningUpdates build`
- Build for simulator: `xcodebuild -project Forma.xcodeproj -scheme Forma -destination 'generic/platform=iOS Simulator' -derivedDataPath build CODE_SIGNING_ALLOWED=NO build`
- List devices: `xcrun devicectl list devices`
- Install on device: `xcrun devicectl device install app --device <DEVICE_ID> build/Build/Products/Debug-iphoneos/Forma.app`
<!-- soft-factory-v3:end -->
