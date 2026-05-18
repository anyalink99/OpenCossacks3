// =============================================================== //
// Bucket: gui/mini
// Functions: 41
// =============================================================== //
//
// Table of contents:
//   CreateGUIMiniMapPrimitive                                    @ 006760a0  body=46, c=0/3
//   GUIMiniMapExcludePlayersAdd                                  @ 0067dee0  body=169, c=0/5
//   GUIMiniMapExcludePlayersClear                                @ 0067dec0  body=31, c=0/2
//   GUIMiniMapIncludePlayersAdd                                  @ 0067dfb8  body=169, c=0/5
//   GUIMiniMapIncludePlayersClear                                @ 0067df98  body=31, c=0/2
//   GUIMiniMapLoadCustomMaterialFromTextFile                     @ 00674d6c  body=34, c=0/3
//   GUIMiniMapLoadCustomTextureFromImageFile                     @ 00674d90  body=34, c=0/3
//   GUIMiniMapPrimitivesClear                                    @ 00676248  body=25, c=0/3
//   GUIMiniMapSaveToBitmap                                       @ 00674d08  body=34, c=0/3
//   GUIMiniMapUpdate                                             @ 00674be4  body=27, c=0/2
//   GetGUIMiniMapHAlign                                          @ 00674ddc  body=40, c=0/3
//   GetGUIMiniMapHeight                                          @ 00674c24  body=34, c=0/2
//   GetGUIMiniMapLayer                                           @ 0067e070  body=25, c=0/3
//   GetGUIMiniMapPositionX                                       @ 00674e5c  body=34, c=0/2
//   GetGUIMiniMapPositionY                                       @ 00674e80  body=34, c=0/2
//   GetGUIMiniMapPositionZ                                       @ 00674ea4  body=34, c=0/2
//   GetGUIMiniMapPrimitiveIndexOfTag                             @ 0067631c  body=90, c=0/4
//   GetGUIMiniMapPrimitiveTag                                    @ 006762a0  body=45, c=0/3
//   GetGUIMiniMapPrimitiveVisible                                @ 006762d0  body=45, c=0/3
//   GetGUIMiniMapPrimitivesCount                                 @ 00676300  body=25, c=0/3
//   GetGUIMiniMapTextureHeight                                   @ 00674cec  body=26, c=0/2
//   GetGUIMiniMapTextureWidth                                    @ 00674cd0  body=26, c=0/2
//   GetGUIMiniMapUseCustomMaterial                               @ 00674d2c  body=26, c=0/2
//   GetGUIMiniMapVAlign                                          @ 00674db4  body=40, c=0/3
//   GetGUIMiniMapVisible                                         @ 00674a38  body=23, c=0/2
//   GetGUIMiniMapWidth                                           @ 00674c00  body=34, c=0/2
//   SetGUIMiniMapHAlign                                          @ 00674e30  body=44, c=0/3
//   SetGUIMiniMapHeight                                          @ 00674c6c  body=34, c=0/3
//   SetGUIMiniMapLayer                                           @ 0067e08c  body=34, c=0/3
//   SetGUIMiniMapPosition                                        @ 00674ec8  body=109, c=0/3
//   SetGUIMiniMapPrimitiveBlink                                  @ 006761c4  body=82, c=0/5
//   SetGUIMiniMapPrimitiveDirection                              @ 00676104  body=49, c=0/4
//   SetGUIMiniMapPrimitiveName                                   @ 00676164  body=93, c=0/5
//   SetGUIMiniMapPrimitivePosition                               @ 006760d0  body=49, c=0/4
//   SetGUIMiniMapPrimitiveTag                                    @ 00676138  body=44, c=0/3
//   SetGUIMiniMapPrimitiveVisible                                @ 0067621c  body=44, c=0/3
//   SetGUIMiniMapTextureSize                                     @ 00674c90  body=61, c=0/4
//   SetGUIMiniMapUseCustomMaterial                               @ 00674d48  body=35, c=0/2
//   SetGUIMiniMapVAlign                                          @ 00674e04  body=44, c=0/3
//   SetGUIMiniMapVisible                                         @ 00674a50  body=34, c=0/2
//   SetGUIMiniMapWidth                                           @ 00674c48  body=34, c=0/3
//
// =============================================================== //

// --- CreateGUIMiniMapPrimitive  @006760a0  body=46  c=0/3 ---
//   callees: FUN_007744cc, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function CreateGUIMiniMapPrimitive(const name: String): Integer */

int __stdcall CreateGUIMiniMapPrimitive(char *name)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_007744cc(*(undefined4 *)(puVar1 + 700),name);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x44);
  }
  return iVar2;
}


// --- GUIMiniMapExcludePlayersAdd  @0067dee0  body=169  c=0/5 ---
//   callees: FUN_0040bd3c, FUN_0040c138, GetDMScriptRoot, GetGUIRoot, _System_LStrArrayClr


/* DWS-native: procedure GUIMiniMapExcludePlayersAdd(const playername: String) */

void __stdcall GUIMiniMapExcludePlayersAdd(char *playername)

{
  undefined4 uVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  local_14 = (char *)0x0;
  puStack_20 = &LAB_0067df89;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  FUN_0040bd3c(playername,&local_c);
  FUN_0040c138(local_c,&local_8);
  uVar1 = local_8;
  puVar2 = GetDMScriptRoot();
  puVar2 = GetGUIRoot(*(undefined **)(puVar2 + 0x4c));
  iVar3 = (**(code **)(**(int **)(*(int *)(puVar2 + 700) + 0x23c) + 0x54))
                    (*(int **)(*(int *)(puVar2 + 700) + 0x23c),uVar1);
  if (iVar3 == -1) {
    FUN_0040bd3c(playername,&local_14);
    FUN_0040c138(local_14,&local_10);
    uVar1 = local_10;
    puVar2 = GetDMScriptRoot();
    puVar2 = GetGUIRoot(*(undefined **)(puVar2 + 0x4c));
    (**(code **)(**(int **)(*(int *)(puVar2 + 700) + 0x23c) + 0x38))
              (*(int **)(*(int *)(puVar2 + 700) + 0x23c),uVar1);
  }
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0067df90;
  puStack_20 = (undefined1 *)0x67df88;
  _System_LStrArrayClr(&local_14,4);
  return;
}


// --- GUIMiniMapExcludePlayersClear  @0067dec0  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIMiniMapExcludePlayersClear */

void __stdcall GUIMiniMapExcludePlayersClear(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  (**(code **)(**(int **)(*(int *)(puVar1 + 700) + 0x23c) + 0x44))();
  return;
}


// --- GUIMiniMapIncludePlayersAdd  @0067dfb8  body=169  c=0/5 ---
//   callees: FUN_0040bd3c, FUN_0040c138, GetDMScriptRoot, GetGUIRoot, _System_LStrArrayClr


/* DWS-native: procedure GUIMiniMapIncludePlayersAdd(const playername: String) */

void __stdcall GUIMiniMapIncludePlayersAdd(char *playername)

{
  undefined4 uVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  local_14 = (char *)0x0;
  puStack_20 = &LAB_0067e061;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  FUN_0040bd3c(playername,&local_c);
  FUN_0040c138(local_c,&local_8);
  uVar1 = local_8;
  puVar2 = GetDMScriptRoot();
  puVar2 = GetGUIRoot(*(undefined **)(puVar2 + 0x4c));
  iVar3 = (**(code **)(**(int **)(*(int *)(puVar2 + 700) + 0x240) + 0x54))
                    (*(int **)(*(int *)(puVar2 + 700) + 0x240),uVar1);
  if (iVar3 == -1) {
    FUN_0040bd3c(playername,&local_14);
    FUN_0040c138(local_14,&local_10);
    uVar1 = local_10;
    puVar2 = GetDMScriptRoot();
    puVar2 = GetGUIRoot(*(undefined **)(puVar2 + 0x4c));
    (**(code **)(**(int **)(*(int *)(puVar2 + 700) + 0x240) + 0x38))
              (*(int **)(*(int *)(puVar2 + 700) + 0x240),uVar1);
  }
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0067e068;
  puStack_20 = (undefined1 *)0x67e060;
  _System_LStrArrayClr(&local_14,4);
  return;
}


// --- GUIMiniMapIncludePlayersClear  @0067df98  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIMiniMapIncludePlayersClear */

void __stdcall GUIMiniMapIncludePlayersClear(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  (**(code **)(**(int **)(*(int *)(puVar1 + 700) + 0x240) + 0x44))();
  return;
}


// --- GUIMiniMapLoadCustomMaterialFromTextFile  @00674d6c  body=34  c=0/3 ---
//   callees: FUN_00775cb0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIMiniMapLoadCustomMaterialFromTextFile(const filename: String) */

void __stdcall GUIMiniMapLoadCustomMaterialFromTextFile(char *filename)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_00775cb0(*(undefined4 *)(puVar1 + 700),filename);
  return;
}


// --- GUIMiniMapLoadCustomTextureFromImageFile  @00674d90  body=34  c=0/3 ---
//   callees: FUN_00775d28, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIMiniMapLoadCustomTextureFromImageFile(const filename: String) */

void __stdcall GUIMiniMapLoadCustomTextureFromImageFile(char *filename)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_00775d28(*(undefined4 *)(puVar1 + 700),filename);
  return;
}


// --- GUIMiniMapPrimitivesClear  @00676248  body=25  c=0/3 ---
//   callees: FUN_00774594, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIMiniMapPrimitivesClear() */

void __stdcall GUIMiniMapPrimitivesClear(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_00774594(*(undefined4 *)(puVar1 + 700));
  return;
}


// --- GUIMiniMapSaveToBitmap  @00674d08  body=34  c=0/3 ---
//   callees: FUN_00773fd0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIMiniMapSaveToBitmap(const filename: String) */

void __stdcall GUIMiniMapSaveToBitmap(char *filename)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_00773fd0(*(undefined4 *)(puVar1 + 700),filename);
  return;
}


// --- GUIMiniMapUpdate  @00674be4  body=27  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIMiniMapUpdate() */

void __stdcall GUIMiniMapUpdate(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  *(undefined1 *)(*(int *)(puVar1 + 700) + 400) = 0;
  return;
}


// --- GetGUIMiniMapHAlign  @00674ddc  body=40  c=0/3 ---
//   callees: FUN_00846f04, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapHAlign(): String */

char * __stdcall GetGUIMiniMapHAlign(void)

{
  undefined *puVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  pcVar2 = (char *)FUN_00846f04(CONCAT31((int3)((uint)*(int *)(puVar1 + 700) >> 8),
                                         *(undefined1 *)(*(int *)(puVar1 + 700) + 0x20d)),
                                in_stack_00000004);
  return pcVar2;
}


// --- GetGUIMiniMapHeight  @00674c24  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapHeight(): Float */

float __stdcall GetGUIMiniMapHeight(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  return *(float *)(*(int *)(puVar1 + 700) + 0xac);
}


// --- GetGUIMiniMapLayer  @0067e070  body=25  c=0/3 ---
//   callees: FUN_004cb730, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapLayer: Integer */

int __stdcall GetGUIMiniMapLayer(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_004cb730(*(undefined4 *)(puVar1 + 700));
  return iVar2;
}


// --- GetGUIMiniMapPositionX  @00674e5c  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapPositionX(): Float */

float __stdcall GetGUIMiniMapPositionX(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  return *(float *)(*(int *)(*(int *)(puVar1 + 700) + 0x44) + 0x1c);
}


// --- GetGUIMiniMapPositionY  @00674e80  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapPositionY(): Float */

float __stdcall GetGUIMiniMapPositionY(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  return *(float *)(*(int *)(*(int *)(puVar1 + 700) + 0x44) + 0x20);
}


// --- GetGUIMiniMapPositionZ  @00674ea4  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapPositionZ(): Float */

float __stdcall GetGUIMiniMapPositionZ(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  return *(float *)(*(int *)(*(int *)(puVar1 + 700) + 0x44) + 0x24);
}


// --- GetGUIMiniMapPrimitiveIndexOfTag  @0067631c  body=90  c=0/4 ---
//   callees: FUN_007745b0, FUN_007745d0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapPrimitiveIndexOfTag(atag: Integer): Integer */

int __stdcall GetGUIMiniMapPrimitiveIndexOfTag(int atag)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_007745d0(*(undefined4 *)(puVar1 + 700));
  if (-1 < iVar2 + -1) {
    iVar4 = 0;
    do {
      puVar1 = GetDMScriptRoot();
      puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
      iVar3 = FUN_007745b0(*(undefined4 *)(puVar1 + 700),iVar4);
      if (atag == *(int *)(iVar3 + 0x3c)) {
        return iVar4;
      }
      iVar4 = iVar4 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  return -1;
}


// --- GetGUIMiniMapPrimitiveTag  @006762a0  body=45  c=0/3 ---
//   callees: FUN_007745b0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapPrimitiveTag(index: Integer): Integer */

int __stdcall GetGUIMiniMapPrimitiveTag(int index)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_007745b0(*(undefined4 *)(puVar1 + 700),index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x3c);
  }
  return iVar2;
}


// --- GetGUIMiniMapPrimitiveVisible  @006762d0  body=45  c=0/3 ---
//   callees: FUN_007745b0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapPrimitiveVisible(index: Integer): Boolean */

bool __stdcall GetGUIMiniMapPrimitiveVisible(int index)

{
  undefined1 uVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = GetGUIRoot(*(undefined **)(puVar2 + 0x4c));
  iVar3 = FUN_007745b0(*(undefined4 *)(puVar2 + 700),index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 4);
  }
  return (bool)uVar1;
}


// --- GetGUIMiniMapPrimitivesCount  @00676300  body=25  c=0/3 ---
//   callees: FUN_007745d0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapPrimitivesCount(): Integer */

int __stdcall GetGUIMiniMapPrimitivesCount(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_007745d0(*(undefined4 *)(puVar1 + 700));
  return iVar2;
}


// --- GetGUIMiniMapTextureHeight  @00674cec  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapTextureHeight(): Integer */

int __stdcall GetGUIMiniMapTextureHeight(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  return *(int *)(*(int *)(puVar1 + 700) + 0x198);
}


// --- GetGUIMiniMapTextureWidth  @00674cd0  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapTextureWidth(): Integer */

int __stdcall GetGUIMiniMapTextureWidth(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  return *(int *)(*(int *)(puVar1 + 700) + 0x194);
}


// --- GetGUIMiniMapUseCustomMaterial  @00674d2c  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapUseCustomMaterial: Boolean */

bool __stdcall GetGUIMiniMapUseCustomMaterial(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(puVar1 + 700) + 0x234);
}


// --- GetGUIMiniMapVAlign  @00674db4  body=40  c=0/3 ---
//   callees: FUN_00846ecc, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapVAlign(): String */

char * __stdcall GetGUIMiniMapVAlign(void)

{
  undefined *puVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  pcVar2 = (char *)FUN_00846ecc(CONCAT31((int3)((uint)*(int *)(puVar1 + 700) >> 8),
                                         *(undefined1 *)(*(int *)(puVar1 + 700) + 0x20c)),
                                in_stack_00000004);
  return pcVar2;
}


// --- GetGUIMiniMapVisible  @00674a38  body=23  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapVisible(): Boolean */

bool __stdcall GetGUIMiniMapVisible(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(puVar1 + 700) + 100);
}


// --- GetGUIMiniMapWidth  @00674c00  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapWidth(): Float */

float __stdcall GetGUIMiniMapWidth(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  return *(float *)(*(int *)(puVar1 + 700) + 0xa8);
}


// --- SetGUIMiniMapHAlign  @00674e30  body=44  c=0/3 ---
//   callees: FUN_00846f24, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapHAlign(const halign: String) */

void __stdcall SetGUIMiniMapHAlign(char *halign)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  uVar1 = FUN_00846f24(halign);
  puVar2 = GetDMScriptRoot();
  puVar2 = GetGUIRoot(*(undefined **)(puVar2 + 0x4c));
  *(undefined1 *)(*(int *)(puVar2 + 700) + 0x20d) = uVar1;
  return;
}


// --- SetGUIMiniMapHeight  @00674c6c  body=34  c=0/3 ---
//   callees: FUN_00876b9c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapHeight(height: Float) */

void __stdcall SetGUIMiniMapHeight(float height)

{
  undefined *puVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_00876b9c(*(undefined4 *)(puVar1 + 700),extraout_EDX,extraout_ECX,height);
  return;
}


// --- SetGUIMiniMapLayer  @0067e08c  body=34  c=0/3 ---
//   callees: FUN_004cb748, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapLayer(i: Integer) */

void __stdcall SetGUIMiniMapLayer(int i)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_004cb748(*(undefined4 *)(puVar1 + 700),i);
  return;
}


// --- SetGUIMiniMapPosition  @00674ec8  body=109  c=0/3 ---
//   callees: FUN_00890d34, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapPosition(x: Float; y: Float; z: Float) */

void __stdcall SetGUIMiniMapPosition(float x,float y,float z)

{
  undefined *puVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_00890d34(*(undefined4 *)(*(int *)(puVar1 + 700) + 0x44),0,extraout_ECX,x);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_00890d34(*(undefined4 *)(*(int *)(puVar1 + 700) + 0x44),1,extraout_ECX_00,y);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_00890d34(*(undefined4 *)(*(int *)(puVar1 + 700) + 0x44),2,extraout_ECX_01,z);
  return;
}


// --- SetGUIMiniMapPrimitiveBlink  @006761c4  body=82  c=0/5 ---
//   callees: FUN_007745b0, FUN_0077648c, FUN_007764b8, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapPrimitiveBlink(index: Integer; ainterval: Float; acount:
   Integer) */

void __stdcall SetGUIMiniMapPrimitiveBlink(int index,float ainterval,int acount)

{
  undefined *puVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_007745b0(*(undefined4 *)(puVar1 + 700),index);
  if (iVar2 != 0) {
    if ((ainterval <= 0.0) || (acount < 1)) {
      FUN_007764b8(iVar2);
    }
    else {
      FUN_0077648c(iVar2,acount,extraout_ECX,ainterval);
    }
  }
  return;
}


// --- SetGUIMiniMapPrimitiveDirection  @00676104  body=49  c=0/4 ---
//   callees: FUN_007745b0, FUN_00776478, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapPrimitiveDirection(index: Integer; x: Float; y: Float) */

void __stdcall SetGUIMiniMapPrimitiveDirection(int index,float x,float y)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_007745b0(*(undefined4 *)(puVar1 + 700),index);
  if (iVar2 != 0) {
    FUN_00776478();
  }
  return;
}


// --- SetGUIMiniMapPrimitiveName  @00676164  body=93  c=0/5 ---
//   callees: FUN_00425a7c, FUN_005a1f74, FUN_007745b0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapPrimitiveName(index: Integer; const aname: String) */

void __stdcall SetGUIMiniMapPrimitiveName(int index,char *aname)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_007745b0(*(undefined4 *)(puVar1 + 700),index);
  if (iVar2 != 0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
    iVar3 = FUN_005a1f74(*(undefined4 *)(*(int *)(puVar1 + 700) + 0x21c),aname);
    if (iVar3 != 0) {
      uVar4 = FUN_00425a7c(iVar3);
      *(undefined4 *)(iVar2 + 0x38) = uVar4;
    }
  }
  return;
}


// --- SetGUIMiniMapPrimitivePosition  @006760d0  body=49  c=0/4 ---
//   callees: FUN_007745b0, FUN_00776464, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapPrimitivePosition(index: Integer; x: Float; y: Float) */

void __stdcall SetGUIMiniMapPrimitivePosition(int index,float x,float y)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_007745b0(*(undefined4 *)(puVar1 + 700),index);
  if (iVar2 != 0) {
    FUN_00776464();
  }
  return;
}


// --- SetGUIMiniMapPrimitiveTag  @00676138  body=44  c=0/3 ---
//   callees: FUN_007745b0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapPrimitiveTag(index: Integer; tag: Integer) */

void __stdcall SetGUIMiniMapPrimitiveTag(int index,int tag)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_007745b0(*(undefined4 *)(puVar1 + 700),index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x3c) = tag;
  }
  return;
}


// --- SetGUIMiniMapPrimitiveVisible  @0067621c  body=44  c=0/3 ---
//   callees: FUN_007745b0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapPrimitiveVisible(index: Integer; vis: Boolean) */

void __stdcall SetGUIMiniMapPrimitiveVisible(int index,bool vis)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_007745b0(*(undefined4 *)(puVar1 + 700),index);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 4) = vis;
  }
  return;
}


// --- SetGUIMiniMapTextureSize  @00674c90  body=61  c=0/4 ---
//   callees: FUN_00774020, FUN_0077402c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapTextureSize(width, height: Integer) */

void __stdcall SetGUIMiniMapTextureSize(int width,int height)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_00774020(*(undefined4 *)(puVar1 + 700),width);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_0077402c(*(undefined4 *)(puVar1 + 700),height);
  return;
}


// --- SetGUIMiniMapUseCustomMaterial  @00674d48  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapUseCustomMaterial(const val: Boolean) */

void __stdcall SetGUIMiniMapUseCustomMaterial(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  *(bool *)(*(int *)(puVar1 + 700) + 0x234) = val;
  return;
}


// --- SetGUIMiniMapVAlign  @00674e04  body=44  c=0/3 ---
//   callees: FUN_00846eec, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapVAlign(const valign: String) */

void __stdcall SetGUIMiniMapVAlign(char *valign)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  uVar1 = FUN_00846eec(valign);
  puVar2 = GetDMScriptRoot();
  puVar2 = GetGUIRoot(*(undefined **)(puVar2 + 0x4c));
  *(undefined1 *)(*(int *)(puVar2 + 700) + 0x20c) = uVar1;
  return;
}


// --- SetGUIMiniMapVisible  @00674a50  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapVisible(visible: Boolean) */

void __stdcall SetGUIMiniMapVisible(bool visible)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  (**(code **)(**(int **)(puVar1 + 700) + 0x38))(*(int **)(puVar1 + 700),visible);
  return;
}


// --- SetGUIMiniMapWidth  @00674c48  body=34  c=0/3 ---
//   callees: FUN_00876b7c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapWidth(width: Float) */

void __stdcall SetGUIMiniMapWidth(float width)

{
  undefined *puVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_00876b7c(*(undefined4 *)(puVar1 + 700),extraout_EDX,extraout_ECX,width);
  return;
}


