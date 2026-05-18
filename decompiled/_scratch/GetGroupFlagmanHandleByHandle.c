// addr:     00664c20
// name:     GetGroupFlagmanHandleByHandle
// signature: DWS-native: function GetGroupFlagmanHandleByHandle(grhandle: Integer): Integer
// body_size: 34
// callers:   (none)
// callees:   GetDMScriptRoot, ResolveTaggedHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGroupFlagmanHandleByHandle(grhandle: Integer): Integer */

int __stdcall GetGroupFlagmanHandleByHandle(int grhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(puVar1 + 0x164);
  }
  return iVar2;
}

