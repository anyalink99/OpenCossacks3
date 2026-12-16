// addr:     00652d30
// name:     GetGameObjectIsVolumeClippedByHandle
// signature: DWS-native: function GetGameObjectIsVolumeClippedByHandle(const gohandle: Integer): Boolean
// body_size: 85
// callers:   (none)
// callees:   FUN_007101ec, GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectIsVolumeClippedByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectIsVolumeClippedByHandle(int gohandle)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  int iVar4;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 == (TGameObject *)0x0) {
    bVar1 = false;
  }
  else if (pTVar3->collision_radius_uses_vector == 0) {
    bVar1 = false;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar4 = FUN_007101ec(pDVar2->submanager);
    bVar1 = *(int *)(*(int *)(*(int *)(iVar4 + 0x34) + 0xb0) + 0x150) <=
            *(int *)(pTVar3->collision_data + 0x10);
  }
  return bVar1;
}

