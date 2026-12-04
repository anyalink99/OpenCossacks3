library IntfThunkWitness;

{ interface-thunk-witness-20261204: links every witness class (V1 interface method resolution to dep_<VA> boundaries). }

uses
  SysUtilsThunks, ClassesThunks, ComCtrlsThunks, HelpIntfsThunks, SynEditWordWrapThunks, ControlsThunks;

var
  Refs: array[0..5] of TClass;

begin
  Refs[0] := SysUtilsThunks.TMultiReadExclusiveWriteSynchronizer;
  Refs[1] := ClassesThunks.TStreamAdapter;
  Refs[2] := ComCtrlsThunks.TComboBoxExEnumerator;
  Refs[3] := HelpIntfsThunks.THelpManager;
  Refs[4] := SynEditWordWrapThunks.TSynWordWrapPlugin;
  Refs[5] := ControlsThunks.TDockTree;
end.
