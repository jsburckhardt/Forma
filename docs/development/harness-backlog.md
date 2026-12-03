# Harness backlog

## Repo

### 20261202 Device diagnostics must use notice level
- Guess: T2 logged capture diagnostics with `Logger.info`, which iOS does not persist; `sudo log collect` found no Forma lines and a repair round followed (cost one worker run and one owner device session).
- Fix: AGENTS line — "Log diagnostics that must be exported from a device at `.notice` or higher; `.info` is not persisted. Read device logs with `sudo log collect --device-udid <UDID>` then `log show <archive> --predicate 'subsystem == \"com.jsburckhardt.forma\"'`; Mac `log stream` does not read device logs."
- Source: docs/work/20261130-first-scan.md T2, commit 5273463
- Status: proposed

### 20261202 Stage only deliverable paths
- Guess: `git add -A` committed an Xcode-generated `project.xcworkspace` stub left by opening the deleted spike project; final acceptance flagged it (F1).
- Fix: AGENTS line — "Before committing, review `git status --short` and stage deliverable paths explicitly; Xcode writes workspace and `xcuserdata` files when a project is opened."
- Source: docs/work/20261130-first-scan.md, commit ed2c680
- Status: proposed

## Factory

### 20261202 worker.sh fails on macOS without setsid
- Guess: `scripts/worker.sh start` runs `setsid`, which macOS does not ship, so the lead replicated the worktree and `copilot --yolo -p` steps by hand for T2 and both repairs.
- Fix: factory — in `worker.sh`, use `setsid` when available, else start the worker with bash job control (`set -m`) so it still gets its own process group; report upstream to jsburckhardt/toolio plugins/soft-factory-v3.
- Source: docs/work/20261130-first-scan.md T2
- Status: proposed
