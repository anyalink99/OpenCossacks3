// addr:     006ec824
// name:     DebugTextClean
// signature: DWS-native: procedure DebugTextClean(const id: string)
// body_size: 96
// callers:   (none)
// callees:   _System_LStrEqu, _TGameObject_GetChildByIndex, _TGameObject_GetChildCount
// ----------------------------------------------------------------------


/* DWS-native: procedure DebugTextClean(const id: string) */

void __stdcall DebugTextClean(char *id)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  
  if (DAT_008fa4e0 != 0) {
    iVar2 = _TGameObject_GetChildCount(DAT_008fa4e0);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        if (id == (char *)0x0) {
LAB_006ec865:
          piVar4 = (int *)_TGameObject_GetChildByIndex(DAT_008fa4e0,iVar2);
          (**(code **)(*piVar4 + -4))(piVar4,1);
        }
        else {
          iVar3 = _TGameObject_GetChildByIndex(DAT_008fa4e0,iVar2);
          bVar1 = _System_LStrEqu(*(char **)(iVar3 + 8),id);
          if (bVar1) goto LAB_006ec865;
        }
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}

