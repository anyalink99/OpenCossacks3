// addr:     006ac264
// name:     GetMapGeneratorRandomKey
// signature: DWS-native: procedure GetMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer)
// body_size: 38
// callers:   (none)
// callees:   GetDMScriptRoot, _System_UnpackInt64
// ----------------------------------------------------------------------


/* DWS-native: procedure GetMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer) */

void __stdcall GetMapGeneratorRandomKey(int *randkey0,int *randkey1)

{
  int iVar1;
  int _unused_ecx;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x1a8);
  _System_UnpackInt64(randkey0,randkey1,_unused_ecx,*(int *)(iVar1 + 0x18),*(int *)(iVar1 + 0x1c));
  return;
}

