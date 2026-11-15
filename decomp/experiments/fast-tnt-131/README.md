# Tnt Unicode131: strings and interface consumers

4 original Pascal bodies / 486 indexed bytes plus 72 owned
finally bytes. The layer builds unchanged TntUnicode2.3.0 sources in
pascal-fast-tnt-112 and installs AddStrings, two combo search functions and
GetButtonGlyph. The Pascal interface method recovered in128 is reused through
the original TObject register ABI. Stock Supports wrappers remain zero-credit
native dependencies, independently proved against their compiler implementations.

AddStrings mutates the receiver through its original virtual API and pairs its
update scope even on failure; combo functions borrow the control/window and
search text. Button glyph lookup retains the native bitmap/resource lifetime.
No borrowed object allocation or layout extension is introduced. Native globals,
interface RTTI/GUID storage, reference counting and VMT ownership remain external.
Standalone object ownership is deferred until those dependencies are restored.

Run python tools/recovery.py run --claim CLAIM -- python decomp/experiments/fast-tnt-131/verify.py.
For editing, change the original Tnt source and rebuild the recovered project
through CONTRIBUTING. New behavior requires collection-update/exception, Unicode
search and glyph lifetime fixtures; those source-edit/runtime stages remain
pending. Exact baseline proofs establish source correspondence, not a finished
standalone subsystem. ReturnAddr is ASM and earns no source credit.
