// addr:     006ecb20
// name:     DebugTextIndexByID
// signature: DWS-native: function DebugTextIndexByID(const id: String): Integer
// body_size: 84
// callers:   (none)
// callees:   _System_LStrEqu, _TGameObject_GetChildByIndex, _TGameObject_GetChildCount
// ----------------------------------------------------------------------


/* DWS-native: function DebugTextIndexByID(const id: String): Integer */

int __stdcall DebugTextIndexByID(char *id)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  
  if (DAT_008fa4e0 != 0) {
    iVar2 = _TGameObject_GetChildCount(DAT_008fa4e0);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        iVar3 = _TGameObject_GetChildByIndex(DAT_008fa4e0,iVar2);
        bVar1 = _System_LStrEqu(*(char **)(iVar3 + 8),id);
        if (bVar1) {
          return iVar2;
        }
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return -1;
}

