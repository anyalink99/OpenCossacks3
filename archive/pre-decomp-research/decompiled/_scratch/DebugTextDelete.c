// addr:     006ec89c
// name:     DebugTextDelete
// signature: DWS-native: procedure DebugTextDelete(const index: Integer)
// body_size: 58
// callers:   (none)
// callees:   _TGameObject_GetChildByIndex, _TGameObject_GetChildCount
// ----------------------------------------------------------------------


/* DWS-native: procedure DebugTextDelete(const index: Integer) */

void __stdcall DebugTextDelete(int index)

{
  int iVar1;
  int *piVar2;
  
  if ((DAT_008fa4e0 != 0) && (-1 < index)) {
    iVar1 = _TGameObject_GetChildCount(DAT_008fa4e0);
    if (index < iVar1) {
      piVar2 = (int *)_TGameObject_GetChildByIndex(DAT_008fa4e0,index);
      (**(code **)(*piVar2 + -4))(piVar2,1);
    }
  }
  return;
}

