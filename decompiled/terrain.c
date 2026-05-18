// =============================================================== //
// Bucket: terrain
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   GetTerrainBordersEnabled                                     @ 006af8fc  body=26, c=0/2
//   GetTerrainBordersStep                                        @ 006af864  body=34, c=0/2
//   GetTerrainBordersVisible                                     @ 006b3910  body=23, c=0/2
//   GetTerrainColorData                                          @ 006b3484  body=339, c=0/4
//   GetTerrainColorMode                                          @ 006b3428  body=41, c=0/2
//   GetTerrainRayCastPrecison                                    @ 006b39f4  body=28, c=0/2
//   GetTerrainVisible                                            @ 006b39bc  body=23, c=0/2
//   SetTerrainBordersEnabled                                     @ 006af8d8  body=34, c=0/3
//   SetTerrainBordersStep                                        @ 006af840  body=34, c=0/3
//   SetTerrainBordersVisible                                     @ 006b38ec  body=34, c=0/2
//   SetTerrainColorData                                          @ 006b35d8  body=327, c=0/5
//   SetTerrainColorMode                                          @ 006b3454  body=45, c=0/3
//   SetTerrainRayCastPrecison                                    @ 006b39d4  body=29, c=0/2
//   SetTerrainVisible                                            @ 006b3928  body=146, c=0/2
//   TerrainBordersNormalize                                      @ 006af8bc  body=25, c=0/3
//   TerrainBordersSmooth                                         @ 006af888  body=49, c=0/4
//   TerrainUpdate                                                @ 006b3720  body=138, c=0/4
//
// =============================================================== //

// --- GetTerrainBordersEnabled  @006af8fc  body=26  c=0/2 ---
//   callees: FUN_007101f8, GetDMScriptRoot


/* DWS-native: function GetTerrainBordersEnabled: Boolean */

bool __stdcall GetTerrainBordersEnabled(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar2 + 0xe8) + 0x15c);
}


// --- GetTerrainBordersStep  @006af864  body=34  c=0/2 ---
//   callees: FUN_007101f8, GetDMScriptRoot


/* DWS-native: function GetTerrainBordersStep: Float */

float __stdcall GetTerrainBordersStep(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
  return *(float *)(*(int *)(iVar2 + 0xe8) + 0x11c);
}


// --- GetTerrainBordersVisible  @006b3910  body=23  c=0/2 ---
//   callees: FUN_007101f8, GetDMScriptRoot


/* DWS-native: function GetTerrainBordersVisible: Boolean */

bool __stdcall GetTerrainBordersVisible(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar2 + 0xe8) + 100);
}


// --- GetTerrainColorData  @006b3484  body=339  c=0/4 ---
//   callees: FUN_004a6b30, FUN_007101f8, FUN_0082ebc0, GetDMScriptRoot


/* DWS-native: procedure GetTerrainColorData(const x, y: Integer; var r: Float; var g: Float; var b:
   Float; var a: Float) */

void __stdcall GetTerrainColorData(int x,int y,float *r,float *g,float *b,float *a)

{
  uint uVar1;
  char cVar2;
  undefined *puVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  float *pfVar7;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  puVar3 = GetDMScriptRoot();
  if (*(int *)(puVar3 + 0x4c) != 0) {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar2 = FUN_004a6b30();
    if (cVar2 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar2 = FUN_004a6b30();
      if (cVar2 != '\0') {
        puVar3 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x5c) + 8);
        iVar4 = (int)uVar1 >> 1;
        if (iVar4 < 0) {
          iVar4 = iVar4 + (uint)((uVar1 & 1) != 0);
        }
        puVar3 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x5c) + 0xc);
        iVar5 = (int)uVar1 >> 1;
        if (iVar5 < 0) {
          iVar5 = iVar5 + (uint)((uVar1 & 1) != 0);
        }
        pfVar7 = &local_14;
        puVar3 = GetDMScriptRoot();
        iVar6 = FUN_007101f8(*(undefined4 *)(puVar3 + 0x4c));
        FUN_0082ebc0(*(undefined4 *)(iVar6 + 200),x + iVar4,iVar5 - y,pfVar7);
        *r = local_14;
        *g = local_10;
        *b = local_c;
        *a = local_8;
      }
    }
  }
  return;
}


// --- GetTerrainColorMode  @006b3428  body=41  c=0/2 ---
//   callees: FUN_007101f8, GetDMScriptRoot


/* DWS-native: function GetTerrainColorMode: Integer */

int __stdcall GetTerrainColorMode(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
    return (uint)*(byte *)(*(int *)(iVar2 + 0xcc) + 0x150);
  }
  return 0;
}


// --- GetTerrainRayCastPrecison  @006b39f4  body=28  c=0/2 ---
//   callees: FUN_007101f8, GetDMScriptRoot


/* DWS-native: function GetTerrainRayCastPrecison: Float */

float __stdcall GetTerrainRayCastPrecison(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
  return *(float *)(iVar2 + 0xec);
}


// --- GetTerrainVisible  @006b39bc  body=23  c=0/2 ---
//   callees: FUN_007101f8, GetDMScriptRoot


/* DWS-native: function GetTerrainVisible: Boolean */

bool __stdcall GetTerrainVisible(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar2 + 0xcc) + 100);
}


// --- SetTerrainBordersEnabled  @006af8d8  body=34  c=0/3 ---
//   callees: FUN_007101f8, FUN_007790e4, GetDMScriptRoot


/* DWS-native: procedure SetTerrainBordersEnabled(enabled: Boolean) */

void __stdcall SetTerrainBordersEnabled(bool enabled)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
  FUN_007790e4(*(undefined4 *)(iVar2 + 0xe8),enabled);
  return;
}


// --- SetTerrainBordersStep  @006af840  body=34  c=0/3 ---
//   callees: FUN_007101f8, FUN_007790bc, GetDMScriptRoot


/* DWS-native: procedure SetTerrainBordersStep(step: Float) */

void __stdcall SetTerrainBordersStep(float step)

{
  undefined *puVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c),extraout_EDX,extraout_ECX,step);
  FUN_007790bc(*(undefined4 *)(iVar2 + 0xe8),extraout_EDX_00,extraout_ECX_00,step);
  return;
}


// --- SetTerrainBordersVisible  @006b38ec  body=34  c=0/2 ---
//   callees: FUN_007101f8, GetDMScriptRoot


/* DWS-native: procedure SetTerrainBordersVisible(const val: Boolean) */

void __stdcall SetTerrainBordersVisible(bool val)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
  (**(code **)(**(int **)(iVar2 + 0xe8) + 0x38))(*(int **)(iVar2 + 0xe8),val);
  return;
}


// --- SetTerrainColorData  @006b35d8  body=327  c=0/5 ---
//   callees: FUN_004a225c, FUN_004a6b30, FUN_007101f8, FUN_0082ec0c, GetDMScriptRoot


/* DWS-native: procedure SetTerrainColorData(const x, y: Integer; const r, g, b, a: Float) */

void __stdcall SetTerrainColorData(int x,int y,float r,float g,float b,float a)

{
  uint uVar1;
  char cVar2;
  undefined *puVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined1 *puVar7;
  undefined1 local_14 [16];
  
  puVar3 = GetDMScriptRoot();
  if (*(int *)(puVar3 + 0x4c) != 0) {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar2 = FUN_004a6b30();
    if (cVar2 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar2 = FUN_004a6b30();
      if (cVar2 != '\0') {
        puVar3 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x5c) + 8);
        iVar4 = (int)uVar1 >> 1;
        if (iVar4 < 0) {
          iVar4 = iVar4 + (uint)((uVar1 & 1) != 0);
        }
        puVar3 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x5c) + 0xc);
        iVar5 = (int)uVar1 >> 1;
        if (iVar5 < 0) {
          iVar5 = iVar5 + (uint)((uVar1 & 1) != 0);
        }
        FUN_004a225c(local_14);
        puVar7 = local_14;
        puVar3 = GetDMScriptRoot();
        iVar6 = FUN_007101f8(*(undefined4 *)(puVar3 + 0x4c));
        FUN_0082ec0c(*(undefined4 *)(iVar6 + 200),x + iVar4,iVar5 - y,puVar7);
      }
    }
  }
  return;
}


// --- SetTerrainColorMode  @006b3454  body=45  c=0/3 ---
//   callees: FUN_007101f8, FUN_00818690, GetDMScriptRoot


/* DWS-native: procedure SetTerrainColorMode(const mode: Integer) */

void __stdcall SetTerrainColorMode(int mode)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
    FUN_00818690(*(undefined4 *)(iVar2 + 0xcc),(undefined1)mode);
  }
  return;
}


// --- SetTerrainRayCastPrecison  @006b39d4  body=29  c=0/2 ---
//   callees: FUN_007101f8, GetDMScriptRoot


/* DWS-native: procedure SetTerrainRayCastPrecison(const val: Float) */

void __stdcall SetTerrainRayCastPrecison(float val)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
  *(float *)(iVar2 + 0xec) = val;
  return;
}


// --- SetTerrainVisible  @006b3928  body=146  c=0/2 ---
//   callees: FUN_007101f8, GetDMScriptRoot


/* DWS-native: procedure SetTerrainVisible(const val: Boolean) */

void __stdcall SetTerrainVisible(bool val)

{
  undefined *puVar1;
  int iVar2;
  
  if (val) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
    *(undefined1 *)(*(int *)(iVar2 + 0xcc) + 0xc9) = 0;
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
    (**(code **)(**(int **)(iVar2 + 0xcc) + 0x38))(*(int **)(iVar2 + 0xcc),1);
  }
  else {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
    *(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x14c) = 0;
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
    *(undefined1 *)(*(int *)(iVar2 + 0xcc) + 0xc9) = 2;
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
    (**(code **)(**(int **)(iVar2 + 0xcc) + 0x38))(*(int **)(iVar2 + 0xcc),0);
  }
  return;
}


// --- TerrainBordersNormalize  @006af8bc  body=25  c=0/3 ---
//   callees: FUN_007101f8, FUN_007893c8, GetDMScriptRoot


/* DWS-native: procedure TerrainBordersNormalize */

void __stdcall TerrainBordersNormalize(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
  FUN_007893c8(*(undefined4 *)(iVar2 + 0xe8));
  return;
}


// --- TerrainBordersSmooth  @006af888  body=49  c=0/4 ---
//   callees: FUN_007101f8, FUN_0077aa2c, FUN_0077b6e4, GetDMScriptRoot


/* DWS-native: procedure TerrainBordersSmooth */

void __stdcall TerrainBordersSmooth(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
  FUN_0077b6e4(*(undefined4 *)(iVar2 + 0xe8));
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f8(*(undefined4 *)(puVar1 + 0x4c));
  FUN_0077aa2c(*(undefined4 *)(iVar2 + 0xe8));
  return;
}


// --- TerrainUpdate  @006b3720  body=138  c=0/4 ---
//   callees: FUN_00778268, FUN_0080d024, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure TerrainUpdate(const terrainupdate, horizontexture: Boolean) */

void __stdcall TerrainUpdate(bool terrainupdate,bool horizontexture)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) != 0) {
    if (terrainupdate) {
      puVar1 = GetDMScriptRoot();
      puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
      FUN_0080d024(*(undefined4 *)(puVar1 + 0xb4));
    }
    if (horizontexture) {
      puVar1 = GetDMScriptRoot();
      puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
      if (*(char *)(*(int *)(puVar1 + 0x144) + 0x104) != '\0') {
        puVar1 = GetDMScriptRoot();
        puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
        *(undefined1 *)(*(int *)(*(int *)(puVar1 + 0xb4) + 0xcc) + 0x169) = 1;
        puVar1 = GetDMScriptRoot();
        puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
        FUN_00778268(*(undefined4 *)(puVar1 + 0x144));
      }
    }
  }
  return;
}


