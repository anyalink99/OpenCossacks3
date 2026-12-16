// addr:     004cc3e4
// name:     FUN_004cc3e4
// signature: (none)
// body_size: 40
// callers:   BaseObjectBehaviourClear, BaseObjectBehaviourCreate, BaseObjectBehaviourCreateWithKey, BaseObjectBehavioursAssign, BehaviourClear, BehaviourClearRequested, BehaviourCreate, BehaviourCreateWithKey, FUN_004c9b7c, FUN_004c9bd8, FUN_004cab18, FUN_005149b0, FUN_00514a20, FUN_005f1648, FUN_007c5fe8, FUN_007c965c, FUN_00828264, FUN_00833d1c, FreeToPoolGameObjectTimeoutHandle, GameObjectCreateProgressStateMachineBehaviour, GameObjectCreateTLFAnimationBehaviour, GameObjectCreateTLFAnimationChildrenBehaviour, GameObjectDestroyProgressStateMachineBehaviour, GameObjectDestroyTLFAnimationBehaviour, GameObjectDestroyTLFAnimationChildrenBehaviour, GameObjectPCBAddPOByHandle, GameObjectPCBClearPOByHandle, GameObjectPCBCountPOByHandle, GameObjectPCBDeletePOByHandle, GameObjectPCBGetPOByHandle, GameObjectPCBIndexOfPOByHandle, GameObjectPCBRemovePOByHandle, GetBaseObjectBehaviourByClassName, GetBaseObjectBehaviourByIndex, GetBaseObjectBehaviourByKey, GetBaseObjectBehaviourCount, GetBehaviourByClassName, GetBehaviourByIndex, GetBehaviourByKey, GetBehaviourCount, GetBehavioursCanAdd, GetGameObjectCountInTLFAnimationBehaviour, GetGameObjectCountInTLFAnimationChildrenBehaviour, GetGameObjectPCBFullProgressByHandle, ReloadGameObjectBaseName, ReloadGameObjectProperties, SetGameObjectPCBFullProgressByHandle, SetGameObjectVisualPropertiesByHandle, SndRemoveSound
// callees:   FUN_004cc7cc
// ----------------------------------------------------------------------


undefined4 FUN_004cc3e4(int param_1)

{
  undefined4 uVar1;
  
  if (*(int *)(param_1 + 0x90) == 0) {
    uVar1 = FUN_004cc7cc(&PTR_FUN_004c68f8,1,param_1);
    *(undefined4 *)(param_1 + 0x90) = uVar1;
  }
  return *(undefined4 *)(param_1 + 0x90);
}

