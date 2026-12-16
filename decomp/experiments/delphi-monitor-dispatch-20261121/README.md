# Delphi MultiMon Wrappers and Loader

Recovered eight monitor wrappers and the shared loader `InitAnApi` from editable `MultiMon.pas`, contributing 1,490 unique EXE bytes.

Wrapper entry points are confirmed by the unit initializer. Indirect calls through pointers are verified by `stdcall` types, stack-cleanup byte counts, the original init table, and relocations. Monitor enumeration via callback parameter is verified by `TMonitorEnumProc` type and argument offset. Links to `InitApis` and `MMAvailable` are confirmed by indexed reads/writes in the loader and all eight state checks.

`verify.py` replays fresh Pascal compilation, MAP, full CFG, and byte-exact replay. Source-edit testing and real multi-monitor runtime checks remain open.
