// addr:     007c32ec
// name:     FUN_007c32ec
// signature: (none)
// body_size: 32
// callers:   FUN_0061804c, FUN_00618f68, FUN_007352b0, FUN_007359f0, FUN_007908e0, FUN_00790af0, FUN_007c342c, FUN_007c6e28, FUN_007c81a4, FUN_007c965c, GObjDoProcFrndsStLog2, GameObjectChildToParent, GameObjectClearVariablesByHandle, GameObjectCreateProgressStateMachineBehaviour, GameObjectDelayExecuteStateByHandle, GameObjectDoProcessFriendsStateLogic1, GameObjectMyChildToParent, GameObjectMyDelayExecuteState, GetGameObjectBoolValueByHandle, GetGameObjectBoolValueIndByHandle, GetGameObjectDelayExecuteStateNameByHandle, GetGameObjectDoFindEnemyStateLogic0, GetGameObjectFloatValueByHandle, GetGameObjectFloatValueIndByHandle, GetGameObjectIntValueByHandle, GetGameObjectIntValueIndByHandle, GetGameObjectKeyNameIndByHandle, GetGameObjectMyBoolValue, GetGameObjectMyBoolValueInd, GetGameObjectMyFloatValueInd, GetGameObjectMyIntValueInd, GetGameObjectMyKeyNameInd, GetGameObjectMyValueInd, GetGameObjectMyValueIndExisted, GetGameObjectMyVarsCount, GetGameObjectStateMachineHandle, GetGameObjectValueByHandle, GetGameObjectValueIndByHandle, GetGameObjectValueIndExistedByHandle, GetGameObjectVarsCountByHandle, ParserCreateGameObject, ParserFreeGameObject, ParserSelectGameObject, RecordCustomBeginTagObject, RecordSynchBeginByHandle, SetGameObjectBoolValueByHandle, SetGameObjectBoolValueIndByHandle, SetGameObjectFloatValueByHandle, SetGameObjectFloatValueIndByHandle, SetGameObjectIntValueByHandle, SetGameObjectIntValueIndByHandle, SetGameObjectKeyNameIndByHandle, SetGameObjectMyBoolValue, SetGameObjectMyBoolValueInd, SetGameObjectMyFloatValueInd, SetGameObjectMyIntValueInd, SetGameObjectMyKeyNameInd, SetGameObjectMyValueInd, SetGameObjectMyVarsCount, SetGameObjectValueByHandle, SetGameObjectValueIndByHandle, SetGameObjectVarsCountByHandle, SetGroupGameObjectsBoolValueByHandle, SetGroupGameObjectsBoolValueIndByHandle, SetGroupGameObjectsFloatValueByHandle, SetGroupGameObjectsFloatValueIndByHandle, SetGroupGameObjectsIntValueByHandle, SetGroupGameObjectsIntValueIndByHandle, SetGroupGameObjectsValueByHandle, SetGroupGameObjectsValueIndByHandle
// callees:   FUN_007c330c
// ----------------------------------------------------------------------


undefined4 FUN_007c32ec(int param_1)

{
  char cVar1;
  
  cVar1 = FUN_007c330c(param_1);
  if (cVar1 != '\0') {
    return *(undefined4 *)(*(int *)(*(int *)(param_1 + 200) + 0x28) + 0x10);
  }
  return 0;
}

