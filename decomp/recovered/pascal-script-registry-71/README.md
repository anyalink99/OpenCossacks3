# Additional Script API declaration catalogs

`C3ScriptAdditional` exposes two complete declaration-registration functions:

| Function | Native entry | Ordered declarations |
| --- | --- | ---: |
| `Register_006F42E0(Registrar: TScriptRegistrar): Boolean` | `006F42E0` | 175 |
| `Register_005FB8C8(Registrar: TScriptRegistrar): Boolean` | `005FB8C8` | 150 |

The names retain the native entry addresses because the original module names
are unresolved. Declarations are readable Pascal string literals in execution
order. They include platform/runtime and camera/view APIs; this increment recovers
the declaration catalogs, not the implementations of those APIs.

`Registrar` borrows the existing native registration receiver and its original
VMT. Only VMT@0 and `RegisterFunction` at virtual offset `$30` are used. The view
does not authorize creating, copying or destroying native compiler/VM objects.
Each function forwards declaration text and the retained native handler pointer,
returns `True` after all calls, and lets registration exceptions propagate.
There is no local rollback. The registrar owns any copies it retains.

`TNativeHandlerIdentity` is a source-only symbolic linkage cell. Its marker and
address are checked and bound to the exact executable native callback entry.
No cell, VMT, callback facade or handler body is installed or counted as recovered
source. Script signatures do not establish the native callback calling convention.
Do not dereference or invoke handler identities as a callback implementation.

Supported demonstrated edit: change the first catalog's completion result from
`True` to `False`; the full EXE changes exactly two bytes and both complete mapped
catalogs preserve all 325 registrations while the first result changes. Editing
declarations or handler mapping requires a new strict proof and behavior contract;
the result edit alone does not demonstrate those changes or native VM execution.

Source tests use an owned recording registrar and check every declaration,
handler, order, result and abort at the first/last entry. The complete-EXE test
uses an owned registrar VMT with relocated native handler addresses and never
calls the handler bodies, platform/Steam/camera APIs, PE entry or game.
See the [proof workflow](../../experiments/script-registry-71/README.md).
