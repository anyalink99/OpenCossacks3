// =============================================================== //
// Bucket: terrain
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   GetTerrainBordersEnabled                                     @ 006af8fc  body=26, callers=0
//   GetTerrainBordersStep                                        @ 006af864  body=34, callers=0
//   GetTerrainBordersVisible                                     @ 006b3910  body=23, callers=0
//   GetTerrainColorData                                          @ 006b3484  body=339, callers=0
//   GetTerrainColorMode                                          @ 006b3428  body=41, callers=0
//   GetTerrainRayCastPrecison                                    @ 006b39f4  body=28, callers=0
//   GetTerrainVisible                                            @ 006b39bc  body=23, callers=0
//   SetTerrainBordersEnabled                                     @ 006af8d8  body=34, callers=0
//   SetTerrainBordersStep                                        @ 006af840  body=34, callers=0
//   SetTerrainBordersVisible                                     @ 006b38ec  body=34, callers=0
//   SetTerrainColorData                                          @ 006b35d8  body=327, callers=0
//   SetTerrainColorMode                                          @ 006b3454  body=45, callers=0
//   SetTerrainRayCastPrecison                                    @ 006b39d4  body=29, callers=0
//   SetTerrainVisible                                            @ 006b3928  body=146, callers=0
//   TerrainBordersNormalize                                      @ 006af8bc  body=25, callers=0
//   TerrainBordersSmooth                                         @ 006af888  body=49, callers=0
//   TerrainUpdate                                                @ 006b3720  body=138, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006af8fc
// name:      GetTerrainBordersEnabled
// signature: DWS-native: function GetTerrainBordersEnabled: Boolean
// body_size: 26
// callers (0): (none)
// callees (2): FUN_007101f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTerrainBordersEnabled: Boolean */

bool __stdcall GetTerrainBordersEnabled(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 0xe8) + 0x15c);
}


// ====================================================================== //
// addr:      006af864
// name:      GetTerrainBordersStep
// signature: DWS-native: function GetTerrainBordersStep: Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTerrainBordersStep: Float */

float __stdcall GetTerrainBordersStep(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(*(int *)(iVar1 + 0xe8) + 0x11c);
}


// ====================================================================== //
// addr:      006b3910
// name:      GetTerrainBordersVisible
// signature: DWS-native: function GetTerrainBordersVisible: Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_007101f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTerrainBordersVisible: Boolean */

bool __stdcall GetTerrainBordersVisible(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 0xe8) + 100);
}


// ====================================================================== //
// addr:      006b3484
// name:      GetTerrainColorData
// signature: DWS-native: procedure GetTerrainColorData(const x, y: Integer; var r: Float; var g: Float; var b: Float; var a: Float)
// body_size: 339
// callers (0): (none)
// callees (4): FUN_004a6b30, FUN_007101f8, FUN_0082ebc0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetTerrainColorData(const x, y: Integer; var r: Float; var g: Float; var b:
   Float; var a: Float) */

void __stdcall GetTerrainColorData(int x,int y,float *r,float *g,float *b,float *a)

{
  uint uVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  float *pfVar6;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  iVar3 = GetDMScriptRoot();
  if (*(int *)(iVar3 + 0x4c) != 0) {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar2 = FUN_004a6b30();
    if (cVar2 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar2 = FUN_004a6b30();
      if (cVar2 != '\0') {
        iVar3 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 8);
        iVar3 = (int)uVar1 >> 1;
        if (iVar3 < 0) {
          iVar3 = iVar3 + (uint)((uVar1 & 1) != 0);
        }
        iVar4 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x5c) + 0xc);
        iVar4 = (int)uVar1 >> 1;
        if (iVar4 < 0) {
          iVar4 = iVar4 + (uint)((uVar1 & 1) != 0);
        }
        pfVar6 = &local_14;
        iVar5 = GetDMScriptRoot();
        iVar5 = FUN_007101f8(*(undefined4 *)(iVar5 + 0x4c));
        FUN_0082ebc0(*(undefined4 *)(iVar5 + 200),x + iVar3,iVar4 - y,pfVar6);
        *r = local_14;
        *g = local_10;
        *b = local_c;
        *a = local_8;
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b3428
// name:      GetTerrainColorMode
// signature: DWS-native: function GetTerrainColorMode: Integer
// body_size: 41
// callers (0): (none)
// callees (2): FUN_007101f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTerrainColorMode: Integer */

int __stdcall GetTerrainColorMode(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    return (uint)*(byte *)(*(int *)(iVar1 + 0xcc) + 0x150);
  }
  return 0;
}


// ====================================================================== //
// addr:      006b39f4
// name:      GetTerrainRayCastPrecison
// signature: DWS-native: function GetTerrainRayCastPrecison: Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_007101f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTerrainRayCastPrecison: Float */

float __stdcall GetTerrainRayCastPrecison(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0xec);
}


// ====================================================================== //
// addr:      006b39bc
// name:      GetTerrainVisible
// signature: DWS-native: function GetTerrainVisible: Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_007101f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTerrainVisible: Boolean */

bool __stdcall GetTerrainVisible(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 0xcc) + 100);
}


// ====================================================================== //
// addr:      006af8d8
// name:      SetTerrainBordersEnabled
// signature: DWS-native: procedure SetTerrainBordersEnabled(enabled: Boolean)
// body_size: 34
// callers (0): (none)
// callees (3): FUN_007101f8, FUN_007790e4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTerrainBordersEnabled(enabled: Boolean) */

void __stdcall SetTerrainBordersEnabled(bool enabled)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007790e4(*(undefined4 *)(iVar1 + 0xe8),enabled);
  return;
}


// ====================================================================== //
// addr:      006af840
// name:      SetTerrainBordersStep
// signature: DWS-native: procedure SetTerrainBordersStep(step: Float)
// body_size: 34
// callers (0): (none)
// callees (3): FUN_007101f8, FUN_007790bc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTerrainBordersStep(step: Float) */

void __stdcall SetTerrainBordersStep(float step)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,step);
  FUN_007790bc(*(undefined4 *)(iVar1 + 0xe8),extraout_EDX_00,extraout_ECX_00,step);
  return;
}


// ====================================================================== //
// addr:      006b38ec
// name:      SetTerrainBordersVisible
// signature: DWS-native: procedure SetTerrainBordersVisible(const val: Boolean)
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTerrainBordersVisible(const val: Boolean) */

void __stdcall SetTerrainBordersVisible(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
  (**(code **)(**(int **)(iVar1 + 0xe8) + 0x38))(*(int **)(iVar1 + 0xe8),val);
  return;
}


// ====================================================================== //
// addr:      006b35d8
// name:      SetTerrainColorData
// signature: DWS-native: procedure SetTerrainColorData(const x, y: Integer; const r, g, b, a: Float)
// body_size: 327
// callers (0): (none)
// callees (5): FUN_004a225c, FUN_004a6b30, FUN_007101f8, FUN_0082ec0c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTerrainColorData(const x, y: Integer; const r, g, b, a: Float) */

void __stdcall SetTerrainColorData(int x,int y,float r,float g,float b,float a)

{
  uint uVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 local_14 [16];
  
  iVar3 = GetDMScriptRoot();
  if (*(int *)(iVar3 + 0x4c) != 0) {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar2 = FUN_004a6b30();
    if (cVar2 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar2 = FUN_004a6b30();
      if (cVar2 != '\0') {
        iVar3 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 8);
        iVar3 = (int)uVar1 >> 1;
        if (iVar3 < 0) {
          iVar3 = iVar3 + (uint)((uVar1 & 1) != 0);
        }
        iVar4 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x5c) + 0xc);
        iVar4 = (int)uVar1 >> 1;
        if (iVar4 < 0) {
          iVar4 = iVar4 + (uint)((uVar1 & 1) != 0);
        }
        FUN_004a225c(local_14);
        puVar6 = local_14;
        iVar5 = GetDMScriptRoot();
        iVar5 = FUN_007101f8(*(undefined4 *)(iVar5 + 0x4c));
        FUN_0082ec0c(*(undefined4 *)(iVar5 + 200),x + iVar3,iVar4 - y,puVar6);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b3454
// name:      SetTerrainColorMode
// signature: DWS-native: procedure SetTerrainColorMode(const mode: Integer)
// body_size: 45
// callers (0): (none)
// callees (3): FUN_007101f8, FUN_00818690, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTerrainColorMode(const mode: Integer) */

void __stdcall SetTerrainColorMode(int mode)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    FUN_00818690(*(undefined4 *)(iVar1 + 0xcc),(undefined1)mode);
  }
  return;
}


// ====================================================================== //
// addr:      006b39d4
// name:      SetTerrainRayCastPrecison
// signature: DWS-native: procedure SetTerrainRayCastPrecison(const val: Float)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_007101f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTerrainRayCastPrecison(const val: Float) */

void __stdcall SetTerrainRayCastPrecison(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0xec) = val;
  return;
}


// ====================================================================== //
// addr:      006b3928
// name:      SetTerrainVisible
// signature: DWS-native: procedure SetTerrainVisible(const val: Boolean)
// body_size: 146
// callers (0): (none)
// callees (2): FUN_007101f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTerrainVisible(const val: Boolean) */

void __stdcall SetTerrainVisible(bool val)

{
  int iVar1;
  
  if (val) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    *(undefined1 *)(*(int *)(iVar1 + 0xcc) + 0xc9) = 0;
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    (**(code **)(**(int **)(iVar1 + 0xcc) + 0x38))(*(int **)(iVar1 + 0xcc),1);
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    *(undefined4 *)(*(int *)(iVar1 + 0xcc) + 0x14c) = 0;
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    *(undefined1 *)(*(int *)(iVar1 + 0xcc) + 0xc9) = 2;
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
    (**(code **)(**(int **)(iVar1 + 0xcc) + 0x38))(*(int **)(iVar1 + 0xcc),0);
  }
  return;
}


// ====================================================================== //
// addr:      006af8bc
// name:      TerrainBordersNormalize
// signature: DWS-native: procedure TerrainBordersNormalize
// body_size: 25
// callers (0): (none)
// callees (3): FUN_007101f8, FUN_007893c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TerrainBordersNormalize */

void __stdcall TerrainBordersNormalize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007893c8(*(undefined4 *)(iVar1 + 0xe8));
  return;
}


// ====================================================================== //
// addr:      006af888
// name:      TerrainBordersSmooth
// signature: DWS-native: procedure TerrainBordersSmooth
// body_size: 49
// callers (0): (none)
// callees (4): FUN_007101f8, FUN_0077aa2c, FUN_0077b6e4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TerrainBordersSmooth */

void __stdcall TerrainBordersSmooth(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0077b6e4(*(undefined4 *)(iVar1 + 0xe8));
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0077aa2c(*(undefined4 *)(iVar1 + 0xe8));
  return;
}


// ====================================================================== //
// addr:      006b3720
// name:      TerrainUpdate
// signature: DWS-native: procedure TerrainUpdate(const terrainupdate, horizontexture: Boolean)
// body_size: 138
// callers (0): (none)
// callees (4): FUN_007101f0, FUN_00778268, FUN_0080d024, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TerrainUpdate(const terrainupdate, horizontexture: Boolean) */

void __stdcall TerrainUpdate(bool terrainupdate,bool horizontexture)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    if (terrainupdate) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
      FUN_0080d024(*(undefined4 *)(iVar1 + 0xb4));
    }
    if (horizontexture) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
      if (*(char *)(*(int *)(iVar1 + 0x144) + 0x104) != '\0') {
        iVar1 = GetDMScriptRoot();
        iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
        *(undefined1 *)(*(int *)(*(int *)(iVar1 + 0xb4) + 0xcc) + 0x169) = 1;
        iVar1 = GetDMScriptRoot();
        iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
        FUN_00778268(*(undefined4 *)(iVar1 + 0x144));
      }
    }
  }
  return;
}


