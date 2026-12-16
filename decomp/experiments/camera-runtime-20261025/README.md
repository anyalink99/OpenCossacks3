# Owned camera runtime, 25 October 2026

The final [A/B report](run-1792883467752425500/report.json) passed for the
pinned full baseline EXE and the existing verified full cubic EXE. This is a
controlled natural-timer transition on an owned loaded map, not a rendering or
whole-camera validation. No new native functions or source coverage were added.

| Image | Owned PID | Advancing map time before probe | Natural transition samples | Wall time through first stop | Target transform X |
| --- | ---: | ---: | ---: | ---: | --- |
| Baseline cosine | 21228 | 2.163 s | 12 | 609 ms | -77.5999985 → -69.6001434 |
| Edited cubic | 4276 | 2.156 s | 13 | 640 ms | 94.3999939 → 102.399994 |

Each observed elapsed time from 0 through 600 ms is checked against its expected
curve and the real target transform. Explicit movement and full-callback tests
also pass at six 100 ms steps, ending at 600 ms. The explicit tests retain the
historical +128 destination and temporarily disable bounds/height constraints.
The natural test requests +8 from the original view and rejects a changed or
clamped destination. Both runs retain the observed native flags: `Bounded=0`,
`SkipHeight=0`, `ProgressEnabled=1`. Height processing remains enabled; active
camera bounds were **not** tested.

Only for the natural transition, the probe temporarily sets `Flag26C=0` to
suspend idle manual camera control after interpolation. The native timer drives
all natural steps; the probe samples on the window thread and never explicitly
calls the camera callback during that phase. It restores `Flag26C`, the original
view, smoothing setting, duration and preset count. The restored idle flag and
preset count are measured. Later samples remain archived, but manual input and
normal free-camera behavior after stopping are outside the accepted scenario.
Both owned processes were stopped. No installed game, mods or user profile was
modified; rendered pixels and user input were not tested.

## First-run environment correction

The [diagnostic run](run-1792882845455906300/report.json) found the owned
configuration utility, titled `Cossacks 3 - Configuration Utility` (Russian-localized title), instead of the
game window. The fresh isolated profile lacked `hardware.info`; the bridge's
zero state was not evidence of a ready main menu. Its native guard conservatively
refused control, rather than proving a network session existed.

`bootstrap_owned_profile` now copies only the existing hardware detection file
into a fresh owned Documents profile. Source and destination SHA are recorded;
the source is reread to confirm it remained unchanged. Existing destinations,
reparse source files and profile-path mismatches are rejected. Baseline and cubic
use different owned profile directories. No player profile, mod selection or
saved game is copied. After this correction the real `Cossacks 3` window, a
successful native guard (`lan=0`, no SEH), single-player map and advancing timer
were observed. Neither native guard nor bridge addresses were changed.

The original full owned snapshot was reverified and reused: 17,160 files /
7,383,042,646 bytes; 17,114 content pins and 46 size-only large files. This is not
a cryptographic proof of every large asset. Both owned mod profiles are `none`.

## Preserved unsuccessful observations

- [Initial diagnostic](run-1792882634090567900/report.json): the first probe
  returned early without an observation when the expected game window was absent.
- [Configuration utility diagnosis](run-1792882845455906300/report.json): the
  improved bounded probe recorded the actual owned window titles; no camera test.
- [First loaded map](run-1792883069405900900/report.json): explicit interpolation
  reached 128, but extra callbacks after stopping resumed idle camera behavior;
  injection occurred before the first map timer advance. Natural proof failed.
- [Warm map](run-1792883260083014200/report.json): explicit 0–600 ms and natural
  intermediate cosine samples matched. The first sample after stopping already
  included resumed idle-camera behavior; endpoint proof failed. This observation
  is retained and is not counted as a successful natural transition.

The final scenario separates interpolation from idle manual control; it does not
claim to fix or validate that later camera behavior.

## Reproduction and archive check

With setup/doctor complete, a current shared claim and a full owned asset snapshot:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/camera-runtime-20261025/native_runtime.py --assets .local/owned-assets --hardware-info "PATH/TO/EXISTING/hardware.info" --edited-project decomp/.local/my-camera
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/camera-runtime-20261025/verify.py
```

The first command creates fresh owned packages/profiles and launches only its own
PIDs. The second only checks archived evidence and is suitable as a validation
proof script; it never launches or attaches to a game. Seven observation-control
tests and nine owned-environment tests passed. Observation controls reject missing
intermediate frames, wrong endpoints, stalled transforms, nonfinite values,
incomplete stops and post-transition waiting used to fake transition duration.

`archive-sha256.json` pins the successful report, both raw camera observations
and the final probe source. The report's probe-source digest must match that
source pin; both working files and committed Git blobs are checked. Scoped
`-text` attributes preserve those exact proven bytes across checkouts. Earlier
attempts used earlier probe versions and are not attributed to the final source.
