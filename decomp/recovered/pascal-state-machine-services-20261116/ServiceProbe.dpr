library ServiceProbe;
uses StateMachineServices;
var Keep: array[0..18] of Pointer;
begin
  Keep[0] := @StateMachineServices.GetStateMachineFileName;
  Keep[1] := @StateMachineServices.StateMachineCurrentState;
  Keep[2] := @StateMachineServices.StateMachineLoadFromFile;
  Keep[3] := @StateMachineServices.StateMachineGlobalVariablesLoadFromStack;
  Keep[4] := @StateMachineServices.StateMachineGlobalVariablesSaveToStack;
  Keep[5] := @StateMachineServices.StateMachineLibraryCodeMD5Checksum;
  Keep[6] := @StateMachineServices.StateMachineLibraryInstrMD5Checksum;
  Keep[7] := Pointer(TStateNameView);
  Keep[8] := Pointer(TStateMachineServiceView);
  Keep[9] := Pointer(TStateLibraryView);
  Keep[10] := Pointer(TStateRuntimeServiceView);
  Keep[11] := @StateMachineServices.StateRuntimeService;
  Keep[12] := @StateMachineServices.StateMachineGlobalVariablesLoadFromParser;
  Keep[13] := @StateMachineServices.StateMachineGlobalVariablesSaveToParser;
  Keep[14] := @StateMachineServices.StateMachineGetArgKeyByInd;
  Keep[15] := Pointer(TArgEntryView);
  Keep[16] := Pointer(TArgsServiceView);
  Keep[17] := @StateMachineServices.StateMachineGetArgInfoByInd;
  Keep[18] := @StateMachineServices.StateMachineSetArgDataByInd;
end.
