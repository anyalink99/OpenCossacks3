// addr:     006ac2b4
// name:     GetGlobalMapGeneratorRandomKey
// signature: DWS-native: procedure GetGlobalMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer)
// body_size: 44
// callers:   (none)
// callees:   GetGameManager, _System_UnpackInt64
// ----------------------------------------------------------------------


/* DWS-native: procedure GetGlobalMapGeneratorRandomKey(var randkey0: Integer; var randkey1:
   Integer) */

void __stdcall GetGlobalMapGeneratorRandomKey(int *randkey0,int *randkey1)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = GetGameManager();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x1b0);
  _System_UnpackInt64(randkey0,randkey1,extraout_ECX,*(undefined4 *)(iVar1 + 0x108),
                      *(undefined4 *)(iVar1 + 0x10c));
  return;
}

