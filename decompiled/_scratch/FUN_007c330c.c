// addr:     007c330c
// name:     FUN_007c330c
// signature: (none)
// body_size: 25
// callers:   FUN_00760e40, FUN_007c32ec, FUN_007c342c, FUN_007c37b4, GetGameObjectFloatValueByHandle, GetGameObjectIntValueByHandle, GetGameObjectIntValueIndByHandle, GetGameObjectMyIntValueInd, GetGameObjectOnStateDestroyByHandle, GetGameObjectStateMachineEnabledByHandle, GetGameObjectValueByHandle, SetGameObjectExecuteStateCollidedGameObjectsByHandle, SetGameObjectFloatValueByHandle, SetGameObjectIntValueByHandle, SetGameObjectIntValueIndByHandle, SetGameObjectMyExecuteStateCollidedGameObjects, SetGameObjectMyIntValueInd, SetGameObjectOnStateDestroyByHandle, SetGameObjectValueByHandle
// callees:   (none)
// ----------------------------------------------------------------------


undefined4 FUN_007c330c(int param_1)

{
  int iVar1;
  
  iVar1 = *(int *)(*(int *)(param_1 + 200) + 0x28);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 8) != '\0')) {
    return 1;
  }
  return 0;
}

