# FG Eighth Publication — November 27, 2026

Switch to the primary binary—the official DRM-free release `decomp/game-g/cossacks.exe` (Steam image without the
SteamStub `.bind` wrapper)—plus documentation of the `.bind` section. No project code or data added: numerator stays
4,535,908 bytes; primary metric is 4,535,908 / 5,621,248 = 80.692187927%, historical metric is 4,535,908 / 5,768,048.

Reviewed inputs: `tools/recovery_setup.py` (`setup` derives the DRM-free image from the pinned reference, `doctor`
checks `primary_exe`) and `decomp/project.toml` (`[primary]` table). Data verification
[drm-free-reference-20261127/verify.py](../drm-free-reference-20261127/verify.py) proves that the full build reproduces
the DRM-free image.

```powershell
python decomp/experiments/run-20261127-publication-8/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```
