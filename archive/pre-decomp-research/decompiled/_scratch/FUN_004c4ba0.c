// addr:     004c4ba0
// name:     FUN_004c4ba0
// signature: (none)
// body_size: 77
// callers:   BaseObjectBehaviourCreate, BehaviourCreate, EffectHighlightRemove, GetBaseObjectBehaviourByClassName, GetBaseObjectEffectByClassName, GetBehaviourByClassName, GetEffectByClassName, GetGameObjectCountInTLFAnimationBehaviour, GetGameObjectCountInTLFAnimationChildrenBehaviour
// callees:   FUN_00424d50, _System_IsClass
// ----------------------------------------------------------------------


undefined4 FUN_004c4ba0(int param_1,undefined *param_2)

{
  bool bVar1;
  undefined *obj;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = *(int *)(*(int *)(param_1 + 8) + 8);
  if (-1 < iVar4 + -1) {
    iVar3 = 0;
    do {
      obj = (undefined *)FUN_00424d50(*(undefined4 *)(param_1 + 8),iVar3);
      bVar1 = _System_IsClass(obj,param_2);
      if (bVar1) {
        uVar2 = FUN_00424d50(*(undefined4 *)(param_1 + 8),iVar3);
        return uVar2;
      }
      iVar3 = iVar3 + 1;
      iVar4 = iVar4 + -1;
    } while (iVar4 != 0);
  }
  return 0;
}

