# OpenCossacks3 FPC port (work in progress)

Target: Free Pascal 3.2.2, `x86_64-win64`, `{$mode delphi}`, LCL instead of VCL.

| Directory | Contents |
| --- | --- |
| `decl/` | Type skeleton: the Act 1 class-metadata declaration units (field layouts proved against the game's VMT/RTTI), made FPC-compatible. |
| `game/` | Ported game units with implementations, written from the recovered Act 1 function bodies in `decomp/recovered/`. A unit in `game/` replaces the one of the same name in `decl/`. |
| `compat/` | Small FPC/LCL compatibility units for Delphi-only APIs used by the game. |
| `inc/` | Include files. |
| `OC3Port.lpr` | Program that uses every unit (compile check). |

Build: `python tools/port/build.py` (log in `.local/port/build-log.txt`), one unit: `--unit <Name>`.

Rules: sources come only from this repository's own recovery (`decomp/`), the original game binaries and the
FPC/LCL distribution. No code from other reconstructions.
