# Work order — Rectangle: merge upstream fixes into the custom fork (2026-12-02)

Reviewer: Claude (independent verifier). Implementer: Antigravity.
Baseline: `main@cb3344f` (v2.1.3-custom). Upstream `rxhanson/Rectangle` `main` (latest 2026-11-29).
Fork is **5 commits ahead, 43 behind** (merge-base → HEAD: 33 Swift files, +6601/−192).

Runtime on iMac is healthy (16 days, 0 % idle CPU, footprint 54 MB) — this order is about missing upstream bug fixes, not performance.

## Upstream fixes worth having (non-exhaustive)
- `228d660` Don't show window size warning on terminal windows unnecessarily (#1971)
- `5e4db97` Floor the center third calculations to whole pixels (#1961)
- `edb511e` Make the default display ordering deterministic (#1960)
- `1e13c27` Move window to the display under the cursor (#1913)
- `d12b300` display-aware corner size cycling, `5bf3a33` vertical sixths cycling, `634b790` optional Liquid Glass blur

## R1 — merge upstream/main (P1)
1. `git remote add upstream https://github.com/rxhanson/Rectangle.git` (if missing), `git fetch upstream`.
2. Branch `sync/upstream-2026-12` from `main`, `git merge upstream/main` (merge, **no rebase** — never rewrite published history).
3. Resolve conflicts keeping every custom feature: Green-Button Layout Grid popover, Option+key/Tab shortcuts, GitHub auto-updater, "Khởi động cùng macOS" options bar, thread-safe CGEventTap snapshot, LaunchOnLogin sync, `@rpath` framework copy in the build script. Vietnamese strings stay.
4. Run upstream tests (`RectangleTests`) + build Universal Binary.
- Accept: all upstream tests pass; manual check of the custom features above plus: halves/thirds/sixths, move to next display, center third on an odd-width display (no half-pixel gaps), terminal window no size warning. Then fast-forward `main` to the merge commit.

## R2 — release
Bump to `2.1.4-custom` (based on upstream version shown in Info.plist after merge), install on iMac, confirm it launches at login and permissions survive (same bundle id / signing). No GitHub release unless asked.

## Git
Custom fork lives on GitHub (`origin` = `hungmtuci/Rectangle`). Push `main` to `origin`; never push to `upstream`. If a Forgejo remote is added later use `git-sync.sh`. No force-push. Create/update `docs/SESSION_HANDOFF.md`.
