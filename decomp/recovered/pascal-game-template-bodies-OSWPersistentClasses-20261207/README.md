# OSWPersistentClasses (source revision layer)

The persistence classes of the OSW fork of GLScene's PersistentClasses (unit OSWPersistentClasses; unit and class names
from the native RTTI): TVirtualReader, TVirtualWriter, IPersistentObject, TPersistentObject, TPersistentObjectList,
TBinaryReader, TBinaryWriter, EInvalidFileSignature. Installed body: `TPersistentObjectList.Create` (0x89DD0C, 64 B),
revised from game-template-bodies-12-20261123 (`GB0089DD0C.TV0089DD0C.Create`). Every other routine of the unit is
compiled with the layer but not installed from it (no credit; the other bodies stay with their own layers or native).

Source: the legacy recovered unit [../pascal/OSWPersistentClasses.pas](../pascal/OSWPersistentClasses.pas) with
* GLScene's `TVirtualWriter.WriteBoolean(Value: Boolean); virtual; abstract;` in the slot of the legacy placeholder
  MatchReservedSlotC (same slot);
* `TPersistentObjectList = class(TPersistentObject)` declared after TPersistentObject with the fields of its accepted
  class metadata (class-metadata-witness-7): FList +08 (PPointerObjectList), FCount +0C, FCapacity +10,
  FGrowthDelta +14, FOwnsItems +18 (Boolean), instance size $1C; constructor
  `FOwnsItems := True; inherited Create; FGrowthDelta := cDefaultListGrowthDelta` (16, GLScene's constant);
* `TVirtualReader.ReadTypeError` with its native body (0x89D6B8: `EReadError.CreateFmt('%s, read type error',
  [ClassName])`, GLScene's name) instead of the legacy MissingImplementation call; no Address_* helpers,
  LinkRecoveredTypes or CossacksSupport.

Companion unit: OSWApplicationFileIO, only the file-stream factory 0x4C32FC as the boundary `dep_004C32FC` (name not
evidenced; called by SaveToFile/LoadFromFile, not installed).

Layout: the declarations before TPersistentObject decide where DCC32 puts TPersistentObject's interface block
(five adjustor thunks, an int3 run, the IMT of IPersistentObject, the IntfTable). With these declarations the compile
puts the thunks at unit offset $100, an int3 run of 2, the IMT at an address 3 mod 4 and the VMT at unit offset $1BC,
as in the native image (unit start 0x89CF94, VMT 0x89D150; DCC32 7.1 and 7.0 oracle, wave 14 THUNK14/THUNK15). A
compiled-typeinfo batch owns the interface block from this compile.

Ownership: the list owns its items when FOwnsItems is set (GLScene semantics; the native Clean/Destroy bodies are
not part of this layer). Edits: changing a declaration before TPersistentObject moves the interface block; changing
the constructor changes the installed bytes; the verifier then refuses the layer until a new proof is made.
Source-edit and runtime stages: pending.
