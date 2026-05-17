// addr:     006ac28c
// name:     SetMapGeneratorRandomKey
// signature: DWS-native: procedure SetMapGeneratorRandomKey(const randkey0, randkey1: Integer)
// body_size: 40
// callers:   (none)
// callees:   GetDMScriptRoot, _System_PackInt64
// ----------------------------------------------------------------------


/* DWS-native: procedure SetMapGeneratorRandomKey(const randkey0, randkey1: Integer) */

void __stdcall SetMapGeneratorRandomKey(int randkey0,int randkey1)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_EDX;
  
  uVar1 = _System_PackInt64(randkey0,randkey1);
  iVar2 = GetDMScriptRoot();
  iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8);
  *(undefined4 *)(iVar2 + 0x18) = uVar1;
  *(undefined4 *)(iVar2 + 0x1c) = extraout_EDX;
  return;
}

