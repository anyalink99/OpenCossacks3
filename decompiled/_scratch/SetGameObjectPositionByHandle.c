// addr:     00646edc
// name:     SetGameObjectPositionByHandle
// signature: DWS-native: procedure SetGameObjectPositionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)
// body_size: 79
// callers:   (none)
// callees:   FUN_004c9f24, GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: procedure SetGameObjectPositionByHandle(gohandle: Integer; x: Float; y: Float; z:
   Float) */

void __stdcall SetGameObjectPositionByHandle(int gohandle,float x,float y,float z)

{
  TTransform *pTVar1;
  undefined *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    pTVar1 = pTVar2->transform;
    pTVar1->position_x = x;
    pTVar1->position_y = y;
    pTVar1->position_z = z;
    (*(code *)pTVar2->vtable->BeforePositionChanged)();
    FUN_004c9f24(pTVar2);
    (*(code *)pTVar2->vtable->AfterPositionChanged)(pTVar2,pTVar2->transform);
  }
  return;
}

