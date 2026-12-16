// addr:     006dda04
// name:     GetBehaviourCount
// signature: DWS-native: function GetBehaviourCount(gohnd: Integer): Integer
// body_size: 53
// callers:   (none)
// callees:   GameObjectHasBehaviours, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetBehaviourCount(gohnd: Integer): Integer */

int __stdcall GetBehaviourCount(int gohnd)

{
  char cVar1;
  undefined *root;
  TGameObject *pTVar2;
  int iVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(root,gohnd);
  if ((pTVar2 != (TGameObject *)0x0) && (cVar1 = GameObjectHasBehaviours(pTVar2), cVar1 != '\0')) {
    iVar3 = GetGameObjectBehaviours(pTVar2);
    return *(int *)(iVar3 + 0xc);
  }
  return 0;
}

