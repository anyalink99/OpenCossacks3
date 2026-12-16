// addr:     00660da4
// name:     GetGroupCountGameObjectsByHandle
// signature: DWS-native: function GetGroupCountGameObjectsByHandle(grhandle: Integer): Integer
// body_size: 33
// callers:   (none)
// callees:   GetDMScriptRoot, ResolveTaggedHandle, _Group_GetCount
// ----------------------------------------------------------------------


/* DWS-native: function GetGroupCountGameObjectsByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupCountGameObjectsByHandle(int grhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = _Group_GetCount();
  }
  return iVar2;
}

