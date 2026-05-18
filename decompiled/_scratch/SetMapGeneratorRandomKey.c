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
  MapGenState *pMVar1;
  int iVar2;
  DMScriptRoot *pDVar3;
  int extraout_EDX;
  
  iVar2 = _System_PackInt64(randkey0,randkey1);
  pDVar3 = GetDMScriptRoot();
  pMVar1 = pDVar3->submanager->mapgen_state;
  pMVar1->seed_lo = iVar2;
  pMVar1->seed_hi = extraout_EDX;
  return;
}

