# Class metadata from compiled class witnesses, fourth route (IDR unit segment as unit evidence)

Optional rule module (owner question, wave 8). Versioned copy of
[class-metadata-witness-3-20261130](../class-metadata-witness-3-20261130/README.md) (itself the installed second
route's code): the same witness compile, provenance kinds, natural() gate, ancestor rule, bindings, emitter and
replay; chunk prefix `class_metadata_witness_31a/`, measurement variables `CW4_*`.

## The rule

The declarations group may declare a class only in its native unit. The earlier routes take that unit from the
class's RTTI or from a unique IDR method prefix (`Unit.Class.Method`). Classes without TypeInfo and without named
methods have neither, so a natural declaration of them (exceptions, editors, small helper classes) is refused as
"no unit evidence" (DATA7 census: 196 classes).

[discover.py](discover.py) `segment_units` adds one source of evidence, for the `declarations` group only: a class
that has **no TypeInfo** (vmtTypeInfo = nil, so no unit name of it reaches the image) may take the IDR unit whose
code segment holds its VMT. The IDR symbol right after the VMT block names the unit; the symbol right before it is
of the same unit or is the preceding unit's `Initialization`/`Finalization` (the unit boundary). Unnamed `_UnitNNN`
segments are never evidence. This is the same IDR attribution as the accepted method-prefix rule (IDR names a
method's unit by the segment it lies in), applied to the VMT. Every other gate is unchanged; verify.py recompiles
and replays exactly as before (it does not depend on the unit rule).

## Declarations ([declarations/](declarations), evidence in [declarations.json](declarations.json))

| Unit (segment evidence) | Classes | Own fields |
| --- | --- | --- |
| OSWTexture | TOSWTextureImageEditor = class(TObject) | none (InstanceSize 4) |
| OSWProcTextures | TOSWProcTextureNoiseTIE = class(TOSWTextureImageEditor) | none |
| tga | ETGAException = class(Exception) | none |
| OSWAtmosphere | EOSWAtmosphereException = class(Exception) | none |
| XGui | TDelayTimeExec, TDelayTimeFree = class(TObject) | FDelay: Single, FCommand: string / FObject (creation 0x77102D / 0x770C21, updates 0x7711AC / 0x770C4C) |
| XBehaviours | TXDelayDestroyObject = class(TObject) | FDelay: Single, FObject (creation 0x62B5BE, update 0x62B52C) |
| XProgressBar | TXProgressBarTypeBase = class(TObject) and its five registered subclasses (StretchWidth, StretchHeight, OffsetWidth, OffsetHeight, Rotate) | FControl, FMin, FMax, FProgressBar (constructor 0x769FF8, XML 'min'/'max' load/save 0x76A030/0x76A074, creation 0x76ACD7..0x76ACE2) |

FControl, FProgressBar and the FObject fields are declared as `TObject`: their classes (an OSWGui control, the
progress bar, any freed object, a game object) are not declared in this group; width and alignment are the same.
Field names are descriptive (the image has none); every field's role is the code cited in declarations.json. Field names do not reach the image (no TypeInfo).

Result on the scratch proof: see the wave-8 META INTEGRATION.md. Full EXE, runtime and source-edit stages are pending.

## Not declared (why)

* XStretchBrush (TXStretchLogicBase, TXFormationLogicBase and eight own-field-less formation classes, about 340 B):
  TXFormationLogicBase's dword at 0x20 is read or written by none of its methods; without that evidence the class
  would need a placeholder member.
* TOSWBlankTIE / TOSWPersistentTIE / TOSWPicFileTIE, TXHash*, TOSW*Handle, ETextureCombinerError, EDDSException and
  the other `_UnitNNN` classes: unnamed segments, no unit evidence even under this rule.
