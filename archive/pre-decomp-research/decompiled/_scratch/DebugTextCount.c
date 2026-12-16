// addr:     006ec884
// name:     DebugTextCount
// signature: DWS-native: function DebugTextCount: Integer
// body_size: 23
// callers:   (none)
// callees:   _TGameObject_GetChildCount
// ----------------------------------------------------------------------


/* DWS-native: function DebugTextCount: Integer */

int __stdcall DebugTextCount(void)

{
  int iVar1;
  
  if (DAT_008fa4e0 != 0) {
    iVar1 = _TGameObject_GetChildCount(DAT_008fa4e0);
    return iVar1;
  }
  return 0;
}

