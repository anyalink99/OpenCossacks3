// =============================================================== //
// Bucket: random
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GetRandomExtKey64                                            @ 0060f6bc  body=30, c=0/1
//   GetRandomKey                                                 @ 0060f69c  body=6, c=0/0
//   MakeRandomClouds                                             @ 0060398c  body=22, c=0/3
//   Random                                                       @ 0060e47c  body=15, c=0/1
//   RandomExt                                                    @ 0060f64c  body=75, c=0/2
//   RandomHeightTerrain                                          @ 006b3120  body=53, c=0/3
//   SetRandomExtKey64                                            @ 0060f6dc  body=30, c=0/1
//   SetRandomKey                                                 @ 0060f6a4  body=23, c=0/0
//
// =============================================================== //

// --- GetRandomExtKey64  @0060f6bc  body=30  c=0/1 ---
//   callees: _System_UnpackInt64


/* DWS-native: procedure GetRandomExtKey64(var key0: Integer; var key1: Integer) */

void __stdcall GetRandomExtKey64(int *key0,int *key1)

{
  int in_ECX;
  
  _System_UnpackInt64(key0,key1,in_ECX,DAT_009048d4,DAT_009048d8);
  return;
}


// --- GetRandomKey  @0060f69c  body=6  c=0/0 ---


/* DWS-native: function GetRandomKey: Integer */

int __stdcall GetRandomKey(void)

{
  return DAT_009048d4;
}


// --- MakeRandomClouds  @0060398c  body=22  c=0/3 ---
//   callees: FUN_00591534, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure MakeRandomClouds */

void __stdcall MakeRandomClouds(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  FUN_00591534(*(undefined4 *)(iVar1 + 0xb4));
  return;
}


// --- Random  @0060e47c  body=15  c=0/1 ---
//   callees: _System_Random


/* DWS-native: function Random: Float */

float __stdcall Random(void)

{
  float fVar1;
  
  fVar1 = (float)_System_Random();
  return fVar1;
}


// --- RandomExt  @0060f64c  body=75  c=0/2 ---
//   callees: _System_Add64, _System_Mul64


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


// --- RandomHeightTerrain  @006b3120  body=53  c=0/3 ---
//   callees: FUN_007101f8, FUN_0080f978, GetDMScriptRoot


/* DWS-native: procedure RandomHeightTerrain(const x, y: Integer; const round: Boolean; const mb:
   Integer; const delta: Float) */

void __stdcall RandomHeightTerrain(int x,int y,bool round,int mb,float delta)

{
  DMScriptRoot *pDVar1;
  uint uVar2;
  uint uVar3;
  undefined4 uVar4;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    uVar2 = (uint)round;
    uVar3 = mb & 0xff;
    pDVar1 = GetDMScriptRoot();
    uVar4 = FUN_007101f8(pDVar1->submanager);
    FUN_0080f978(uVar4,x,y,delta,uVar3,uVar2);
  }
  return;
}


// --- SetRandomExtKey64  @0060f6dc  body=30  c=0/1 ---
//   callees: _System_PackInt64


/* DWS-native: procedure SetRandomExtKey64(const key0, key1: Integer) */

void __stdcall SetRandomExtKey64(int key0,int key1)

{
  undefined4 extraout_EDX;
  
  DAT_009048d4 = _System_PackInt64(key0,key1);
  DAT_009048d8 = extraout_EDX;
  return;
}


// --- SetRandomKey  @0060f6a4  body=23  c=0/0 ---


/* DWS-native: procedure SetRandomKey(key: Integer) */

void __stdcall SetRandomKey(int key)

{
  DAT_009048d4 = key;
  DAT_009048d8 = key >> 0x1f;
  return;
}


