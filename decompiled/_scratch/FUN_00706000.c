// addr:     00706000
// name:     FUN_00706000
// signature: (none)
// body_size: 58
// callers:   ArgumentsToSerialTypes, GetTagObjectByStateMachine, RecordCustomBeginStateMachine, StateDirectExecuteByHnd, StateDirectExecuteTagByHnd, StateExecuteByHnd, StateExecuteTagByHnd, StateGetArgDataByInd, StateMachineCurrentState, StateMachineDeleteVariableByIndex, StateMachineExecuteByInd, StateMachineExecuteState, StateMachineGetArgDataByInd, StateMachineGetArgIndByKey, StateMachineGetArgInfoByInd, StateMachineGetArgKeyByInd, StateMachineGetArgsCount, StateMachineGetBoolValueByIndex, StateMachineGetBoolValueByName, StateMachineGetFileScript, StateMachineGetFloatValueByIndex, StateMachineGetFloatValueByName, StateMachineGetIndexByName, StateMachineGetIntValueByIndex, StateMachineGetIntValueByName, StateMachineGetNameByIndex, StateMachineGetOwnerHndByHandle, StateMachineGetStateHndByInd, StateMachineGetStateHndByName, StateMachineGetStateIndByName, StateMachineGetStateNameByInd, StateMachineGetValueByIndex, StateMachineGetValueByName, StateMachineGetVarsCount, StateMachineGlobalVariablesLoadFromStack, StateMachineGlobalVariablesSaveToStack, StateMachineSetArgDataByInd, StateMachineSetBoolValueByIndex, StateMachineSetBoolValueByName, StateMachineSetFloatValueByIndex, StateMachineSetFloatValueByName, StateMachineSetIntValueByIndex, StateMachineSetIntValueByName, StateMachineSetNameByIndex, StateMachineSetValueByIndex, StateMachineSetValueByName, StateMachineSetVarsCount, StateMachineSwitchTo, StateSetArgDataByInd, SteamWorkshopCallback
// callees:   FUN_0040470c
// ----------------------------------------------------------------------


undefined4 FUN_00706000(undefined4 param_1,undefined4 param_2)

{
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00706033;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  cVar1 = FUN_0040470c(param_2,&DAT_008624a8);
  if (cVar1 == '\0') {
    param_2 = 0;
  }
  *in_FS_OFFSET = uStack_1c;
  return param_2;
}

