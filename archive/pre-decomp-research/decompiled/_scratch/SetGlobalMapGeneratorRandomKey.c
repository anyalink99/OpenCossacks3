// addr:     006ac2e0
// name:     SetGlobalMapGeneratorRandomKey
// signature: DWS-native: procedure SetGlobalMapGeneratorRandomKey(const randkey0, randkey1: Integer)
// body_size: 46
// callers:   (none)
// callees:   GetDMScriptRoot, _System_PackInt64
// ----------------------------------------------------------------------


/* DWS-native: procedure SetGlobalMapGeneratorRandomKey(const randkey0, randkey1: Integer) */

void __stdcall SetGlobalMapGeneratorRandomKey(int randkey0,int randkey1)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_EDX;
  
  uVar1 = _System_PackInt64(randkey0,randkey1);
  iVar2 = GetDMScriptRoot();
  iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1b0);
  *(undefined4 *)(iVar2 + 0x108) = uVar1;
  *(undefined4 *)(iVar2 + 0x10c) = extraout_EDX;
  return;
}

