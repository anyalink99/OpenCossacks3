# TNT UTF‑16 Primitives and File Stream Constructor

`WStrNew`, `WStrLen`, and `TTntFileStream.Create` are installed from Pascal. Fresh Delphi compilation, MAP, full CFG, and relocation replay confirm 459 unique bytes, including 40 bytes outside the historical index. [Bounds](forecast.json) · [Proofs](proof.json)

`WStrNew` allocates a NUL-terminated buffer or returns `nil` for a missing source. `WStrLen` counts UTF‑16 code units. The `WStrEnd` scan is used via a verified binding to the original image; crediting its body is deferred until a possible alternate loop entry is verified.

The constructor passes the resulting handle to `THandleStream`. Proofs cover create and open modes, Win32 API selection in retained dependencies, both error-message resources, exception classes, and restoring Delphi `FS` exception records. The parent constructor and helper functions used for bindings retain their existing ownership.

After editing `TntClasses.pas` or `TntWideStrUtils.pas`, build the [full EXE](../../recovered/README.md). Test opening and creating files with Unicode names, both error paths, and NUL-terminator preservation when copying UTF‑16 strings. Source-edit and execution verification remain pending.
