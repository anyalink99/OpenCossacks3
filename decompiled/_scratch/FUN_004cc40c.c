// addr:     004cc40c
// name:     FUN_004cc40c
// signature: (none)
// body_size: 11
// callers:   BaseObjectBehaviourClear, BehaviourClear, BehaviourClearRequested, FUN_007c965c, GameObjectDestroyProgressStateMachineBehaviour, GameObjectDestroyTLFAnimationBehaviour, GameObjectDestroyTLFAnimationChildrenBehaviour, GetBaseObjectBehaviourByClassName, GetBaseObjectBehaviourByIndex, GetBaseObjectBehaviourByKey, GetBaseObjectBehaviourCount, GetBehaviourByClassName, GetBehaviourByIndex, GetBehaviourByKey, GetBehaviourCount, GetGameObjectCountInTLFAnimationBehaviour, GetGameObjectCountInTLFAnimationChildrenBehaviour, ReloadGameObjectBaseName, ReloadGameObjectProperties, SetGameObjectVisualPropertiesByHandle
// callees:   (none)
// ----------------------------------------------------------------------


bool FUN_004cc40c(int param_1)

{
  return *(int *)(param_1 + 0x90) != 0;
}

