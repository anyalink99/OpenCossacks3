// addr:     004c4a80
// name:     FUN_004c4a80
// signature: (none)
// body_size: 46
// callers:   BaseObjectBehaviourCreate, BaseObjectBehaviourCreateWithKey, BaseObjectEffectCreate, BaseObjectEffectCreateWithKey, BehaviourCreate, BehaviourCreateWithKey, EffectCreate, EffectCreateWithKey, EffectHighlightGetOrCreate, FUN_007c5fe8, FreeToPoolGameObjectTimeoutHandle, GameObjectPCBAddPOByHandle, GameObjectPCBClearPOByHandle, GameObjectPCBCountPOByHandle, GameObjectPCBDeletePOByHandle, GameObjectPCBGetPOByHandle, GameObjectPCBIndexOfPOByHandle, GameObjectPCBRemovePOByHandle, GetGameObjectPCBFullProgressByHandle, SetGameObjectPCBFullProgressByHandle
// callees:   FUN_004c49a8, FUN_004c4b58
// ----------------------------------------------------------------------


void FUN_004c4a80(undefined4 param_1,int param_2)

{
  int iVar1;
  
  iVar1 = FUN_004c4b58(param_1,param_2);
  if (iVar1 < 0) {
    (**(code **)(param_2 + 0x1c))(param_2,1,param_1);
  }
  else {
    FUN_004c49a8(param_1,iVar1);
  }
  return;
}

