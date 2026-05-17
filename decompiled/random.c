// =============================================================== //
// Bucket: random
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GetRandomExtKey64                                            @ 0060f6bc  body=30, callers=0
//   GetRandomKey                                                 @ 0060f69c  body=6, callers=0
//   MakeRandomClouds                                             @ 0060398c  body=22, callers=0
//   Random                                                       @ 0060e47c  body=15, callers=0
//   RandomExt                                                    @ 0060f64c  body=75, callers=0
//   RandomHeightTerrain                                          @ 006b3120  body=53, callers=0
//   SetRandomExtKey64                                            @ 0060f6dc  body=30, callers=0
//   SetRandomKey                                                 @ 0060f6a4  body=23, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0060f6bc
// name:      GetRandomExtKey64
// signature: DWS-native: procedure GetRandomExtKey64(var key0: Integer; var key1: Integer)
// body_size: 30
// callers (0): (none)
// callees (1): _System_UnpackInt64
// ====================================================================== //


/* DWS-native: procedure GetRandomExtKey64(var key0: Integer; var key1: Integer) */

void __stdcall GetRandomExtKey64(int *key0,int *key1)

{
  int in_ECX;
  
  _System_UnpackInt64(key0,key1,in_ECX,DAT_009048d4,DAT_009048d8);
  return;
}


// ====================================================================== //
// addr:      0060f69c
// name:      GetRandomKey
// signature: DWS-native: function GetRandomKey: Integer
// body_size: 6
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetRandomKey: Integer */

int __stdcall GetRandomKey(void)

{
  return DAT_009048d4;
}


// ====================================================================== //
// addr:      0060398c
// name:      MakeRandomClouds
// signature: DWS-native: procedure MakeRandomClouds
// body_size: 22
// callers (0): (none)
// callees (3): FUN_00591534, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MakeRandomClouds */

void __stdcall MakeRandomClouds(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  FUN_00591534(*(undefined4 *)(iVar1 + 0xb4));
  return;
}


// ====================================================================== //
// addr:      0060e47c
// name:      Random
// signature: DWS-native: function Random: Float
// body_size: 15
// callers (0): (none)
// callees (1): _System_Random
// ====================================================================== //


/* DWS-native: function Random: Float */

float __stdcall Random(void)

{
  float fVar1;
  
  fVar1 = (float)_System_Random();
  return fVar1;
}


// ====================================================================== //
// addr:      0060f64c
// name:      RandomExt
// signature: DWS-native: function RandomExt(): Float
// body_size: 75
// callers (0): (none)
// callees (2): _System_Add64, _System_Mul64
// ====================================================================== //


/* DWS-native: function RandomExt(): Float */

float __stdcall RandomExt(void)

{
  uint uVar1;
  int in_ECX;
  int extraout_EDX;
  undefined4 extraout_EDX_00;
  
  uVar1 = _System_Mul64(0xfc0d,0,in_ECX,(int)DAT_009048d4,DAT_009048d8);
  DAT_009048d4 = (float)_System_Add64(uVar1 + 0x3c6ef35f,extraout_EDX + (uint)(0xc3910ca0 < uVar1));
  DAT_009048d8 = extraout_EDX_00;
  return DAT_009048d4;
}


// ====================================================================== //
// addr:      006b3120
// name:      RandomHeightTerrain
// signature: DWS-native: procedure RandomHeightTerrain(const x, y: Integer; const round: Boolean; const mb: Integer; const delta: Float)
// body_size: 53
// callers (0): (none)
// callees (3): FUN_007101f8, FUN_0080f978, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RandomHeightTerrain(const x, y: Integer; const round: Boolean; const mb:
   Integer; const delta: Float) */

void __stdcall RandomHeightTerrain(int x,int y,bool round,int mb,float delta)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  undefined4 uVar4;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    uVar2 = (uint)round;
    uVar3 = mb & 0xff;
    iVar1 = GetDMScriptRoot();
    uVar4 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    FUN_0080f978(uVar4,x,y,delta,uVar3,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      0060f6dc
// name:      SetRandomExtKey64
// signature: DWS-native: procedure SetRandomExtKey64(const key0, key1: Integer)
// body_size: 30
// callers (0): (none)
// callees (1): _System_PackInt64
// ====================================================================== //


/* DWS-native: procedure SetRandomExtKey64(const key0, key1: Integer) */

void __stdcall SetRandomExtKey64(int key0,int key1)

{
  undefined4 extraout_EDX;
  
  DAT_009048d4 = _System_PackInt64(key0,key1);
  DAT_009048d8 = extraout_EDX;
  return;
}


// ====================================================================== //
// addr:      0060f6a4
// name:      SetRandomKey
// signature: DWS-native: procedure SetRandomKey(key: Integer)
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SetRandomKey(key: Integer) */

void __stdcall SetRandomKey(int key)

{
  DAT_009048d4 = key;
  DAT_009048d8 = key >> 0x1f;
  return;
}


