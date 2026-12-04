library IntfThunkWitness2;

{ Interface thunk witness 2 (interface-thunk-witness-2-20261204): links the V1 witness classes. }

uses SystemThunks, ClassesThunks, OSWPersistentClassesThunks, VariantsThunks;

var
  Keep: array[0..3] of TClass;

begin
  Keep[0] := SystemThunks.TInterfacedObject;
  Keep[1] := ClassesThunks.TInterfacedPersistent;
  Keep[2] := OSWPersistentClassesThunks.TPersistentObject;
  Keep[3] := VariantsThunks.TCustomVariantType;
end.
