# Template round 166: external routine import thunks

763 routines (4,578 bytes): every `jmp dword ptr [IAT cell]` thunk of the code section that no accepted layer owned,
741 of them index rows (`Windows.user32.*`, `OpenGL.*`, ...) and 22 outside the fixed index. Each is one unit's
`procedure dep_<VA>; external '<dll>' name '<name>';` declaration, the DLL and name read from the native import
directory entry of the thunk's cell (the same declaration form as Delphi 7's Windows.pas and OpenGL.pas).

`build.py` is round 95's plus the TypeInfo-object rule of round 96, the duplicate-MAP rule of round 128, the checked RTL
identity revision (tools/d7_lifter/rtl_identity.py), the overload rule and the import-thunk rule: each body is compiled
fresh and proved by d7_import_thunk_link (d7-import-thunk-v1): both bodies are exactly FF 25 <cell>, and the compiled
and native cells are the IAT slots of the same DLL and name in their own images' import directories; the replay writes
the native cell. The rows are installed as one dedicated layer by the iteration-149 chain head, so a route with this
round must build through checkpoint-speed-3.

The declarations carry no signatures (`stdcall` procedures without parameters): the thunk's bytes do not depend on
them. Source edits (real signatures) and runtime behavior are pending.
