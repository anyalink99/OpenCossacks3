# tkMethod TypeInfo tails from the declared signatures (owner decision 2026-11-30)

[editor-typeinfo-signatures-20261128](../editor-typeinfo-signatures-20261128/README.md) declares 23 method
types: method kind, parameter flags, names and type names, and result type. Its emitter stops at the end of
the parameter list. Delphi 7 continues each tkMethod record with a tail (layout shown by [witness.py](witness.py)):

* `ResultTypeRef`: the PPTypeInfo of the result type, for functions only;
* the `TCallConv` byte: 0 = register, the default for a declaration without a directive;
* one `ParamTypeRefs` PPTypeInfo per parameter.

The census measured this tail as 1,685 B in all; 412 B of it belongs to the declared types.

This family computes the tail from the declarations ([declare.py](declare.py)). It emits **62 fields,
203 bytes**, for 15 of the 23 declared method types:

* **Offset.** The parameter_count field + 1, plus for each parameter 1 + (1 + name length) +
  (1 + type-name length), plus the ResultType for a function. Declared lengths only.
* **References.** A type name resolves only when exactly one declared and placed type carries it:
  * the class placements of the two predecessor type lists;
  * TObject of class-typeinfo-counts-20261130;
  * the signature bindings;
  * three System cells in [builtins-v2.json](builtins-v2.json): `String` 0x401118, `Double` 0x401108,
    `Cardinal` 0x4010C4. verify.py checks each one structurally: the self cell, kind and name.
* **Unresolved types.** The 8 other method types are left out whole. They need a type without
  TypeInfo (`Pointer`, records without managed fields such as `TVector4f`, `TTexPoint`,
  `TRenderContextInfo`, `TRectangle`, `TBufferCoord`, which take nil) or an unplaced class (`TControl`,
  `TCursor`).

## Checks run on a scratch copy

* `verify.py --install` runs these checks, then installs (scratch install order 1, 2, 3, then this family):
  * pins;
  * the fresh DCC32 witness: a procedure and a function `of object` without a directive; each
    reference names the declared type's record;
  * the System cell bindings;
  * every value equals the image;
  * the accepted verifier inverts every byte and reassembles the chunks.
* Negative tests refuse each of these changes:
  * a moved System cell;
  * a renamed parameter type, which moves the layout so the selection is no longer derivable;
  * an edited signature list (pin).
* Edit test: TNotifyEvent's parameter is declared as another placed class with a name of equal
  length. Exactly that one reference changes, and through the emitter only its bytes differ from
  native.

## Not covered

* 1,376 B of tails of undeclared event types, for example TProgressEvent, TCanResizeEvent and
  TDragOverEvent. These need declarations from the VCL and game sources, plus placements.
* The code fill after each tail. Rerun linker-alignment-fill-typed's generator after installation.
