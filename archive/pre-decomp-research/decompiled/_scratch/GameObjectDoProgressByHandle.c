// addr:     00657080
// name:     GameObjectDoProgressByHandle
// signature: DWS-native: procedure GameObjectDoProgressByHandle(const gohnd: Integer)
// body_size: 62
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle, _TCadencer_GetCurrentDelta
// ----------------------------------------------------------------------


/* DWS-native: procedure GameObjectDoProgressByHandle(const gohnd: Integer) */

void __stdcall GameObjectDoProgressByHandle(int gohnd)

{
  undefined *puVar1;
  TGameObject *pTVar2;
  undefined1 local_14 [16];
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(puVar1,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    puVar1 = GetDMScriptRoot();
    _TCadencer_GetCurrentDelta(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x70),local_14);
    (*(code *)pTVar2->vtable->Progress)(pTVar2,local_14);
  }
  return;
}

