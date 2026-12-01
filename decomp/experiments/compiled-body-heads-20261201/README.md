# Body heads from a fresh compile of the installed layer

The counterpart of [compiled-body-trailers-20261201](../compiled-body-trailers-20261201/README.md) at the start of
a routine. In front of a procedure Delphi 7 places the previous routine's literal pool and its zero tail, the code
fill after code, or a unit constant table (Themes' WideString table in front of `ThemeServices`, SynEdit's
attribute tables). When the installed body's own layer compiles those bytes identically in front of the compiled
body, this family owns them from that compile.

* **Anchor**: an installed body of a compilable layer with a link-proof `compiled_va`; native start `va`,
  compiled start `compiled_va`.
* **Piece**: the maximal unowned run that ends exactly at the native body start, inside one opaque read,
  outside every excluded reservation.
* **Value**: the same number of bytes ending at the compiled body start. Selected only when equal to native.
  Emission through the accepted editor-type-declarations emitter (`compiled_body_heads_31/`); row format and
  checks of compiled-literal-operands-20261130 (anchor check: the row ends at an installed body start whose
  compiled start is the row's compiled address plus its width).

## What this batch owns (scratch base = 88a49837a + FRAG families 1-5)

**47 pieces, 633 B from 38 layers** (549 B `executable_unresolved`, 84 B `delphi_string_candidates`), the
largest the 404 B WideString table in front of Themes.ThemeServices (0x460A08).

## Not covered

256 pieces, 8,199 B, whose bytes differ in front of the compiled body (in the round DLL another routine of the
layer precedes it). These are mostly RTTI records and unaccepted code in front of installed bodies.
