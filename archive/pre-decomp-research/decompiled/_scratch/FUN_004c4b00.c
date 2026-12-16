// addr:     004c4b00
// name:     FUN_004c4b00
// signature: (none)
// body_size: 85
// callers:   BaseObjectBehaviourClear, BaseObjectEffectClear, BehaviourClear, EffectClear, FUN_004c46bc, FUN_004c48a4, FUN_007f0e10, GameObjectPFXClearByHandle, MyGameObjectPFXClear, ReloadGameObjectBaseName, ReloadGameObjectProperties, SetGameObjectVisualPropertiesByHandle
// callees:   FUN_00424d50, _TObject_Free
// ----------------------------------------------------------------------


void FUN_004c4b00(int *param_1)

{
  undefined *obj;
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  iVar2 = *(int *)(param_1[2] + 8);
  if (-1 < iVar2 + -1) {
    iVar3 = 0;
    do {
      obj = (undefined *)FUN_00424d50(param_1[2],iVar3);
      uVar1 = FUN_00424d50(param_1[2],iVar3);
      (**(code **)(*param_1 + 0xc))(param_1,uVar1);
      *(undefined4 *)(obj + 4) = 0;
      _TObject_Free(obj);
      iVar3 = iVar3 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  (**(code **)(*(int *)param_1[2] + 8))();
  param_1[3] = 0;
  return;
}

