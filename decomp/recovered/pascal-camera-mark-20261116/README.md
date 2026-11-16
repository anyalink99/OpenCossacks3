# Camera mark movement script APIs

Edit `CameraMark.pas` for ten script callbacks. `TCameraView` is a borrowed
layout of engine-owned memory, with mark speeds at `1C0`/`1C4`, mark modes at
`1C9`/`1CA`, and automatic raycast at `1E0`. Do not construct, copy, or free
it as an owning class. Root/manager lookup and two mode setter methods remain
native dependencies. A later dependency pass can connect already accepted
implementations by explicit symbols and prove the link.

Use the guarded stage `verify.py` after a source edit, then run the aggregate
whole EXE checkpoint through `tools/recovery_fast_validate.py`. Edited runtime
mark movement and raycast behavior are pending tests.
