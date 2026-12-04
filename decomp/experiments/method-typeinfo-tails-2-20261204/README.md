# tkMethod TypeInfo tails, version 2: types without TypeInfo (wave 13 TINFO2)

Versioned follow-up of [method-typeinfo-tails-20261130](../method-typeinfo-tails-20261130/README.md) (installed,
SHA-pinned; its declare.py and witness.py are loaded unchanged). Version 1 computes the tkMethod tail
(ResultTypeRef, TCallConv byte, one ParamTypeRef per parameter) of the 23 signatures declared by
[editor-typeinfo-signatures-20261128](../editor-typeinfo-signatures-20261128/README.md) and left out every method
that names a type without TypeInfo, because a record or static array without managed fields has no TypeInfo record
and Delphi 7 writes nil for its reference. This version adds exactly that name source:

* [typeless.json](typeless.json): `TVector4f` (VectorTypes), `TTexPoint` (VectorGeometry) and `TRenderContextInfo`
  (GLTexture of the accepted layer pascal-glscene-native-render-context) resolve to nil. Each is declared in that
  accepted source (no game record copied). A name that is also a placed TypeInfo is refused.
* Everything else is version 1: offsets from the declared signature lengths, placed cells (Single, Boolean and
  TObject were already placed there), the accepted editor-type-declarations emitter and replay. New chunk prefix
  `method_typeinfo_tails_32/`.

## Witness ([witness.py](witness.py))

Version 1's fixture, then a fresh DCC32 compile of the accepted layer
(`project-manifest/layers/0936-pascal-glscene-native-render-context.json`, every source SHA-checked against the
layer) with [witness/MethodTails2.dpr](witness/MethodTails2.dpr), which declares the three game event types with
their GLScene signatures (`var color: TColorVector; var texPoint: TTexPoint`, `var rci: TRenderContextInfo`).
verify.py requires:

* no TypeInfo record of a typeless name in the witness, nor in the native CODE section;
* every reference to a typeless type is nil; every other reference names the record of its declared type;
* the compiled parameter list of each selected method equals the native one (owned by the accepted signature
  route), so the alias `TColorVector` compiles to the native type name `TVector4f`;
* every selected field computed from the declarations equals the native bytes.

## Selection (inventory v6 of main 082211925, C:/Temp/integ10/inv-m10): 17 fields, 59 B

| Record | Tail | Bytes |
| --- | --- | ---: |
| THeightFieldGetHeightEvent (0x5419E9) | CC, 3 x Single, nil, nil | 21 |
| THeightFieldGetHeight2Event (0x541A76) | CC, TObject, 3 x Single, nil, nil | 25 |
| TOSWVisibilityDeterminationEvent (0x873948) | ResultTypeRef Boolean, CC, TObject, nil | 13 |

Still unresolved (their tails are owned by other families or need other types): TGetVirtualItemEvent (Pointer),
TItemSelectedEvent (TControl), TMouseCursorEvent (TBufferCoord, TCursor), TOnCustomPerspective (TRectangle).
The code fill after each tail (0x5419FE 2 B, 0x541A8F 1 B, 0x873955 3 B) is not TypeInfo: the typed fill family
takes it after installation.

## Tests ([tests.py](tests.py), 7/7)

Positive control; refused: a typeless name that is a placed TypeInfo (TObject); a typeless name with a native
TypeInfo record (TLexeme); TRenderContextInfo with a managed field in its accepted unit (gets TypeInfo); another
parameter type in the probe (parameter list differs); a typeless name not declared in its source; a nil
reference compiled as a class.

Full EXE checkpoint, source-edit and runtime stages are pending (as for version 1).
