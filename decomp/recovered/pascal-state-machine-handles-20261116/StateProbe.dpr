library StateProbe;
uses StateMachineHandles;
var Keep: array[0..12] of Pointer;
begin
  Keep[0] := @StateMachineHandles.StateMachineClear;
  Keep[1] := @StateMachineHandles.StateMachineClearStates;
  Keep[2] := @StateMachineHandles.StateMachineClearVariables;
  Keep[3] := @StateMachineHandles.StateMachineGetArgsCount;
  Keep[4] := Pointer(TStateMachineView);
  Keep[5] := Pointer(TVariablesView);
  Keep[6] := Pointer(TArgsView);
  Keep[7] := Pointer(TStateRuntimeView);
  Keep[8] := @StateMachineHandles.StateRuntime;
  Keep[9] := @StateMachineHandles.StateMachineGetArgDataByInd;
  Keep[10] := @StateMachineHandles.StateMachineGetArgIndByKey;
  Keep[11] := @StateMachineHandles.StateMachineGetStateIndByName;
  Keep[12] := @StateMachineHandles.StateMachineExecuteState;
end.
