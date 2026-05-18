// addr:     006570c0
// name:     GameObjectDoProgressDeltaByHandle
// signature: DWS-native: procedure GameObjectDoProgressDeltaByHandle(const gohnd: Integer; delta: Float)
// body_size: 82
// callers:   (none)
// callees:   FUN_0050b6d4, GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: procedure GameObjectDoProgressDeltaByHandle(const gohnd: Integer; delta: Float) */

void __stdcall GameObjectDoProgressDeltaByHandle(int gohnd,float delta)

{
  undefined *puVar1;
  TGameObject *pTVar2;
  double local_14;
  double local_c;
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(puVar1,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    puVar1 = GetDMScriptRoot();
    FUN_0050b6d4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x70),&local_14);
    *(double *)&pTVar2->field_0x148 = local_c - (double)delta;
    local_14 = (double)delta;
    (**(code **)(*(int *)pTVar2 + 0x30))(pTVar2,&local_14);
  }
  return;
}

