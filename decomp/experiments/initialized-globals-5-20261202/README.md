# Initialized DATA globals, batch 5: named objects from a fresh compile of their declaring layer

Batch 5 of the initialized-globals families ([batch 4](../initialized-globals-4-20261201/README.md),
[batch 3](../initialized-globals-3-20261201/README.md)). Batches 1-4 declare `G<VA>` typed constants in a generated
unit; this batch owns DATA objects that the **real declaring unit** already declares, with the values of a fresh
DCC32 compile of the installed layer that reads them, exactly as
[compiled-data-values-20261130](../compiled-data-values-20261130/README.md) does (its discover/plan/data/physical/
verify modules are copied here as a versioned family; the compiled-typeinfo-tails-20261130 modules they import stay
SHA-pinned). The objects are the named candidates that the wave-10 POOLS worker left
(`ThemeDataNames`, `HintWindowClass`, `DefaultDockTreeClass`, `ThemeServicesClass`, the conversion formats,
`KnownReadFlag`, `ConvertedReadFlag`, `UseSharedBuffer`, the `UTF8*` constants, ...): typed constants that installed
bodies read by address.

The bytes are emitted as fixed-address NASM chunk rows `initialized_globals_5_01/<va>.asm`, generated from
selection.json and placements.json only (no byte is read from the native image except for comparison).

## Rules (differences from compiled-data-values-20261130)

1. **Declaring unit, not a stand-in.** The object is the compiled public at the compiled target of a pinned
   non-relative patch of an installed body (CDV's pairing). A public named `dep_<VA>` (template dependency
   stand-in) never names an object; targets that the first layer cover reaches only through `dep_` publics are
   covered again by the remaining reader layers (e.g. `DDSBuffers88.UseSharedBuffer` is read by two template
   layers through `dep_008FB064` and by `pascal-assets-88`, which declares it).
2. **Pointer cells only through proved correspondences.** A relocated compiled dword C becomes the native address T
   * `patch` / `entry`: (C, T) is a pinned patch or an installed body entry of the same layer (CDV), or `rel`: C
     points into the object itself (CDV);
   * `object` (new): C lies inside the compiled copy of an object that a proved family owns (guarded inventory,
     `source_owned_data` with an evidence proof): an anchor of the same layer (patch or entry, compiled A ->
     native Ta) with Ts <= Ta <= Ts+n places the compiled copy at Cs = A - (Ta - Ts); the compiled bytes
     [Cs, Cs+n) have the owned object's relocation layout and bytes; every anchor within 4 KiB that reaches an
     owned object must give the same T = Ts + (C - Cs). This is the correspondence the owner family itself proved
     (e.g. compiled-body-heads-20261201: the bytes in front of a body equal in the layer's compile and natively).
     Themes' WideString table in front of `ThemeServices` (`head@004609d7.ThemeServices`) binds the 24
     `ThemeDataNames` cells through the vcl-136 patch to `ThemeServices`;
   * `class` (new): C is a compiled class reference (VMT with relocated `vmtSelfPtr` = C) of class `Unit.Name`:
     `vmtClassName`, and the module of the detailed MAP's CODE segment holding C, which must equal the tkClass
     TypeInfo's `UnitName` (with `ClassType` = C) when the class has TypeInfo; the guarded inventory has exactly
     one owner `Unit.Name.instance_size` (a class-metadata-witness proof: its witness compile placed class
     `Unit.Name` at T), and natively [T-76] = T (relocated), the class name, the instance size and the presence of
     TypeInfo (and then its unit) equal the compiled ones. Examples: `Forms.HintWindowClass = THintWindow` ->
     `Controls.THintWindow` at 0x487F3C; `Controls.DefaultDockTreeClass = TDockTree` (no TypeInfo; MAP module
     `Controls`) -> 0x4884F0.
   Any other relocated cell stays native (the object is cut around it, as in CDV).
3. **Ownership and route producers.** Fields lie in file-backed DATA, are unowned in the guarded inventory, outside
   every chunk row, Pascal body, excluded reservation and mixed-build route producer (EPSILON2, `ComCtrls.DownMessage`
   via the vcl-setdown layer); `verify.ownership` and the adapter refuse any row over them.
4. **Owner records.** The owner record (va, size, symbol, evidence) of every `object`/`class` placement is kept in
   placements.json and its evidence proof is pinned in inputs-sha256.json. `verify.py` re-derives the bindings
   from these records; with `--inventory INV` (required for `--install`) every recorded owner must be a row of the
   guarded inventory and the derivation is repeated with all of its owners (an extra owned object reachable from
   another anchor makes a binding ambiguous and is refused).

## What this batch owns (scratch base bc8ad985a)

**6 objects, 29 pointer cells, 116 B** of DATA from 4 installed layers (all bytes are pointer cells; every
non-pointer byte of these objects was already owned):

| Object (declaring unit, reader layer) | Bytes | Rule | Native target |
|---|---:|---|---|
| `ComCtrls.RTFConversionFormat.ConversionClass` (pascal-vcl-window-graphics) | 4 | class | `ComCtrls.TConversion` 0x44E568 |
| `ComCtrls.TextConversionFormat.ConversionClass` (pascal-vcl-window-graphics) | 4 | class | `ComCtrls.TConversion` 0x44E568 |
| `Themes.ThemeServicesClass` (pascal-vcl-133) | 4 | class | `Themes.TThemeServices` 0x4609C0 |
| `Themes.ThemeDataNames` (24 PWideChar, pascal-vcl-136) | 96 | object | WideString table `head@004609d7.ThemeServices` (compiled-body-heads), anchor: vcl-136 patch to `ThemeServices` |
| `StdCtrls.Empty` (pascal-vcl-142) | 4 | object | `head@00469213.TMemoStrings.Delete` (anchor: vcl-142 entry of `TMemoStrings.Delete`) |
| `Controls.DefaultDockTreeClass` (pascal-vcl-142) | 4 | class | `Controls.TDockTree` 0x4884F0 (no TypeInfo; MAP module `Controls`) |

## What remains

* `Forms.HintWindowClass` (0x8F3C14, 4 B): the class binding works (`Controls.THintWindow` 0x487F3C, readers
  pascal-fast-vcl-111 and pascal-vcl-142), but the mixed build already produces these bytes from the hand-written
  chunk row `asm/delphi_hint_window_class.asm` (ASM, no source credit). A new row may not overlap it; owning it
  needs a route that replaces that chunk row.
* Cells without a proved correspondence stay native: the `Extension` literals `'rtf'`/`'txt'` of the two
  conversion formats (their owned head lies in front of `InitCommonControl`, which has no anchor in the reading
  layer pascal-vcl-window-graphics), `jpeg_std_error`'s procedure pointers (bodies installed only in template
  layers, one not owned at all), `ScriptMapPlayers.NativeSlot_008FCCE8` (target 0x8F4C90 not owned).
* Plain values that the declaring layer does not reproduce: `C3OSWSerialization.UTF8Replacement/Mask/High/Low`
  and `DDSBuffers88.UseSharedBuffer` are BSS variables in their layers' compiles (no initial value: the
  declarations are not typed constants); 0x8FA4F8/0x8FA4FC are declared differently by two layers
  (`C3KnownLoad.KnownReadFlag` 1 B in pascal-serialization-kernels, `DirectReadFlag`/`ConvertedReadFlag` 4 B in
  pascal-typed-state) and the compiled fill (`8d 40 00`) differs from the native zero bytes.
* Source-edit build and runtime behaviour are not tested; full EXE checkpoint pending.
