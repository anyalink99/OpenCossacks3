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
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_007744cc(*(undefined4 *)(puVar2 + 700),name);
  if (iVar3 == 0) {
    iVar3 = -1;
  }
  else {
    iVar3 = *(int *)(iVar3 + 0x44);
  }
  return iVar3;
}


// --- GUIMiniMapExcludePlayersAdd  @0067dee0  body=169  c=0/5 ---
//   callees: FUN_0040bd3c, FUN_0040c138, GetDMScriptRoot, GetGUIRoot, _System_LStrArrayClr


/* DWS-native: procedure GUIMiniMapExcludePlayersAdd(const playername: String) */

void __stdcall GUIMiniMapExcludePlayersAdd(char *playername)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  int iVar4;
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
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
  iVar4 = (**(code **)(**(int **)(*(int *)(puVar3 + 700) + 0x23c) + 0x54))
                    (*(int **)(*(int *)(puVar3 + 700) + 0x23c),uVar1);
  if (iVar4 == -1) {
    FUN_0040bd3c(playername,&local_14);
    FUN_0040c138(local_14,&local_10);
    uVar1 = local_10;
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
    (**(code **)(**(int **)(*(int *)(puVar3 + 700) + 0x23c) + 0x38))
              (*(int **)(*(int *)(puVar3 + 700) + 0x23c),uVar1);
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
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  (**(code **)(**(int **)(*(int *)(puVar2 + 700) + 0x23c) + 0x44))();
  return;
}


// --- GUIMiniMapIncludePlayersAdd  @0067dfb8  body=169  c=0/5 ---
//   callees: FUN_0040bd3c, FUN_0040c138, GetDMScriptRoot, GetGUIRoot, _System_LStrArrayClr


/* DWS-native: procedure GUIMiniMapIncludePlayersAdd(const playername: String) */

void __stdcall GUIMiniMapIncludePlayersAdd(char *playername)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  int iVar4;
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
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
  iVar4 = (**(code **)(**(int **)(*(int *)(puVar3 + 700) + 0x240) + 0x54))
                    (*(int **)(*(int *)(puVar3 + 700) + 0x240),uVar1);
  if (iVar4 == -1) {
    FUN_0040bd3c(playername,&local_14);
    FUN_0040c138(local_14,&local_10);
    uVar1 = local_10;
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
    (**(code **)(**(int **)(*(int *)(puVar3 + 700) + 0x240) + 0x38))
              (*(int **)(*(int *)(puVar3 + 700) + 0x240),uVar1);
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
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  (**(code **)(**(int **)(*(int *)(puVar2 + 700) + 0x240) + 0x44))();
  return;
}


// --- GUIMiniMapLoadCustomMaterialFromTextFile  @00674d6c  body=34  c=0/3 ---
//   callees: FUN_00775cb0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIMiniMapLoadCustomMaterialFromTextFile(const filename: String) */

void __stdcall GUIMiniMapLoadCustomMaterialFromTextFile(char *filename)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00775cb0(*(undefined4 *)(puVar2 + 700),filename);
  return;
}


// --- GUIMiniMapLoadCustomTextureFromImageFile  @00674d90  body=34  c=0/3 ---
//   callees: FUN_00775d28, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIMiniMapLoadCustomTextureFromImageFile(const filename: String) */

void __stdcall GUIMiniMapLoadCustomTextureFromImageFile(char *filename)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00775d28(*(undefined4 *)(puVar2 + 700),filename);
  return;
}


// --- GUIMiniMapPrimitivesClear  @00676248  body=25  c=0/3 ---
//   callees: FUN_00774594, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIMiniMapPrimitivesClear() */

void __stdcall GUIMiniMapPrimitivesClear(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00774594(*(undefined4 *)(puVar2 + 700));
  return;
}


// --- GUIMiniMapSaveToBitmap  @00674d08  body=34  c=0/3 ---
//   callees: FUN_00773fd0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIMiniMapSaveToBitmap(const filename: String) */

void __stdcall GUIMiniMapSaveToBitmap(char *filename)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00773fd0(*(undefined4 *)(puVar2 + 700),filename);
  return;
}


// --- GUIMiniMapUpdate  @00674be4  body=27  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIMiniMapUpdate() */

void __stdcall GUIMiniMapUpdate(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  *(undefined1 *)(*(int *)(puVar2 + 700) + 400) = 0;
  return;
}


// --- GetGUIMiniMapHAlign  @00674ddc  body=40  c=0/3 ---
//   callees: FUN_00846f04, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapHAlign(): String */

char * __stdcall GetGUIMiniMapHAlign(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  pcVar3 = (char *)FUN_00846f04(CONCAT31((int3)((uint)*(int *)(puVar2 + 700) >> 8),
                                         *(undefined1 *)(*(int *)(puVar2 + 700) + 0x20d)),
                                in_stack_00000004);
  return pcVar3;
}


// --- GetGUIMiniMapHeight  @00674c24  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapHeight(): Float */

float __stdcall GetGUIMiniMapHeight(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(float *)(*(int *)(puVar2 + 700) + 0xac);
}


// --- GetGUIMiniMapLayer  @0067e070  body=25  c=0/3 ---
//   callees: FUN_004cb730, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapLayer: Integer */

int __stdcall GetGUIMiniMapLayer(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_004cb730(*(undefined4 *)(puVar2 + 700));
  return iVar3;
}


// --- GetGUIMiniMapPositionX  @00674e5c  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapPositionX(): Float */

float __stdcall GetGUIMiniMapPositionX(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(float *)(*(int *)(*(int *)(puVar2 + 700) + 0x44) + 0x1c);
}


// --- GetGUIMiniMapPositionY  @00674e80  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapPositionY(): Float */

float __stdcall GetGUIMiniMapPositionY(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(float *)(*(int *)(*(int *)(puVar2 + 700) + 0x44) + 0x20);
}


// --- GetGUIMiniMapPositionZ  @00674ea4  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapPositionZ(): Float */

float __stdcall GetGUIMiniMapPositionZ(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(float *)(*(int *)(*(int *)(puVar2 + 700) + 0x44) + 0x24);
}


// --- GetGUIMiniMapPrimitiveIndexOfTag  @0067631c  body=90  c=0/4 ---
//   callees: FUN_007745b0, FUN_007745d0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapPrimitiveIndexOfTag(atag: Integer): Integer */

int __stdcall GetGUIMiniMapPrimitiveIndexOfTag(int atag)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_007745d0(*(undefined4 *)(puVar2 + 700));
  if (-1 < iVar3 + -1) {
    iVar5 = 0;
    do {
      pDVar1 = GetDMScriptRoot();
      puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
      iVar4 = FUN_007745b0(*(undefined4 *)(puVar2 + 700),iVar5);
      if (atag == *(int *)(iVar4 + 0x3c)) {
        return iVar5;
      }
      iVar5 = iVar5 + 1;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
  }
  return -1;
}


// --- GetGUIMiniMapPrimitiveTag  @006762a0  body=45  c=0/3 ---
//   callees: FUN_007745b0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapPrimitiveTag(index: Integer): Integer */

int __stdcall GetGUIMiniMapPrimitiveTag(int index)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_007745b0(*(undefined4 *)(puVar2 + 700),index);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = *(int *)(iVar3 + 0x3c);
  }
  return iVar3;
}


// --- GetGUIMiniMapPrimitiveVisible  @006762d0  body=45  c=0/3 ---
//   callees: FUN_007745b0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapPrimitiveVisible(index: Integer): Boolean */

bool __stdcall GetGUIMiniMapPrimitiveVisible(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  int iVar4;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
  iVar4 = FUN_007745b0(*(undefined4 *)(puVar3 + 700),index);
  if (iVar4 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar4 + 4);
  }
  return (bool)uVar1;
}


// --- GetGUIMiniMapPrimitivesCount  @00676300  body=25  c=0/3 ---
//   callees: FUN_007745d0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapPrimitivesCount(): Integer */

int __stdcall GetGUIMiniMapPrimitivesCount(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_007745d0(*(undefined4 *)(puVar2 + 700));
  return iVar3;
}


// --- GetGUIMiniMapTextureHeight  @00674cec  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapTextureHeight(): Integer */

int __stdcall GetGUIMiniMapTextureHeight(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(int *)(*(int *)(puVar2 + 700) + 0x198);
}


// --- GetGUIMiniMapTextureWidth  @00674cd0  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapTextureWidth(): Integer */

int __stdcall GetGUIMiniMapTextureWidth(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(int *)(*(int *)(puVar2 + 700) + 0x194);
}


// --- GetGUIMiniMapUseCustomMaterial  @00674d2c  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapUseCustomMaterial: Boolean */

bool __stdcall GetGUIMiniMapUseCustomMaterial(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return (bool)*(undefined1 *)(*(int *)(puVar2 + 700) + 0x234);
}


// --- GetGUIMiniMapVAlign  @00674db4  body=40  c=0/3 ---
//   callees: FUN_00846ecc, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapVAlign(): String */

char * __stdcall GetGUIMiniMapVAlign(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  pcVar3 = (char *)FUN_00846ecc(CONCAT31((int3)((uint)*(int *)(puVar2 + 700) >> 8),
                                         *(undefined1 *)(*(int *)(puVar2 + 700) + 0x20c)),
                                in_stack_00000004);
  return pcVar3;
}


// --- GetGUIMiniMapVisible  @00674a38  body=23  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapVisible(): Boolean */

bool __stdcall GetGUIMiniMapVisible(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return (bool)*(undefined1 *)(*(int *)(puVar2 + 700) + 100);
}


// --- GetGUIMiniMapWidth  @00674c00  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIMiniMapWidth(): Float */

float __stdcall GetGUIMiniMapWidth(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(float *)(*(int *)(puVar2 + 700) + 0xa8);
}


// --- SetGUIMiniMapHAlign  @00674e30  body=44  c=0/3 ---
//   callees: FUN_00846f24, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapHAlign(const halign: String) */

void __stdcall SetGUIMiniMapHAlign(char *halign)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  uVar1 = FUN_00846f24(halign);
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
  *(undefined1 *)(*(int *)(puVar3 + 700) + 0x20d) = uVar1;
  return;
}


// --- SetGUIMiniMapHeight  @00674c6c  body=34  c=0/3 ---
//   callees: FUN_00876b9c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapHeight(height: Float) */

void __stdcall SetGUIMiniMapHeight(float height)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00876b9c(*(undefined4 *)(puVar2 + 700),extraout_EDX,extraout_ECX,height);
  return;
}


// --- SetGUIMiniMapLayer  @0067e08c  body=34  c=0/3 ---
//   callees: FUN_004cb748, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapLayer(i: Integer) */

void __stdcall SetGUIMiniMapLayer(int i)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_004cb748(*(undefined4 *)(puVar2 + 700),i);
  return;
}


// --- SetGUIMiniMapPosition  @00674ec8  body=109  c=0/3 ---
//   callees: FUN_00890d34, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapPosition(x: Float; y: Float; z: Float) */

void __stdcall SetGUIMiniMapPosition(float x,float y,float z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00890d34(*(undefined4 *)(*(int *)(puVar2 + 700) + 0x44),0,extraout_ECX,x);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00890d34(*(undefined4 *)(*(int *)(puVar2 + 700) + 0x44),1,extraout_ECX_00,y);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00890d34(*(undefined4 *)(*(int *)(puVar2 + 700) + 0x44),2,extraout_ECX_01,z);
  return;
}


// --- SetGUIMiniMapPrimitiveBlink  @006761c4  body=82  c=0/5 ---
//   callees: FUN_007745b0, FUN_0077648c, FUN_007764b8, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapPrimitiveBlink(index: Integer; ainterval: Float; acount:
   Integer) */

void __stdcall SetGUIMiniMapPrimitiveBlink(int index,float ainterval,int acount)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_007745b0(*(undefined4 *)(puVar2 + 700),index);
  if (iVar3 != 0) {
    if ((ainterval <= 0.0) || (acount < 1)) {
      FUN_007764b8(iVar3);
    }
    else {
      FUN_0077648c(iVar3,acount,extraout_ECX,ainterval);
    }
  }
  return;
}


// --- SetGUIMiniMapPrimitiveDirection  @00676104  body=49  c=0/4 ---
//   callees: FUN_007745b0, FUN_00776478, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapPrimitiveDirection(index: Integer; x: Float; y: Float) */

void __stdcall SetGUIMiniMapPrimitiveDirection(int index,float x,float y)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_007745b0(*(undefined4 *)(puVar2 + 700),index);
  if (iVar3 != 0) {
    FUN_00776478();
  }
  return;
}


// --- SetGUIMiniMapPrimitiveName  @00676164  body=93  c=0/5 ---
//   callees: FUN_00425a7c, FUN_005a1f74, FUN_007745b0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapPrimitiveName(index: Integer; const aname: String) */

void __stdcall SetGUIMiniMapPrimitiveName(int index,char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_007745b0(*(undefined4 *)(puVar2 + 700),index);
  if (iVar3 != 0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
    iVar4 = FUN_005a1f74(*(undefined4 *)(*(int *)(puVar2 + 700) + 0x21c),aname);
    if (iVar4 != 0) {
      uVar5 = FUN_00425a7c(iVar4);
      *(undefined4 *)(iVar3 + 0x38) = uVar5;
    }
  }
  return;
}


// --- SetGUIMiniMapPrimitivePosition  @006760d0  body=49  c=0/4 ---
//   callees: FUN_007745b0, FUN_00776464, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapPrimitivePosition(index: Integer; x: Float; y: Float) */

void __stdcall SetGUIMiniMapPrimitivePosition(int index,float x,float y)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_007745b0(*(undefined4 *)(puVar2 + 700),index);
  if (iVar3 != 0) {
    FUN_00776464();
  }
  return;
}


// --- SetGUIMiniMapPrimitiveTag  @00676138  body=44  c=0/3 ---
//   callees: FUN_007745b0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapPrimitiveTag(index: Integer; tag: Integer) */

void __stdcall SetGUIMiniMapPrimitiveTag(int index,int tag)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_007745b0(*(undefined4 *)(puVar2 + 700),index);
  if (iVar3 != 0) {
    *(int *)(iVar3 + 0x3c) = tag;
  }
  return;
}


// --- SetGUIMiniMapPrimitiveVisible  @0067621c  body=44  c=0/3 ---
//   callees: FUN_007745b0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapPrimitiveVisible(index: Integer; vis: Boolean) */

void __stdcall SetGUIMiniMapPrimitiveVisible(int index,bool vis)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_007745b0(*(undefined4 *)(puVar2 + 700),index);
  if (iVar3 != 0) {
    *(bool *)(iVar3 + 4) = vis;
  }
  return;
}


// --- SetGUIMiniMapTextureSize  @00674c90  body=61  c=0/4 ---
//   callees: FUN_00774020, FUN_0077402c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapTextureSize(width, height: Integer) */

void __stdcall SetGUIMiniMapTextureSize(int width,int height)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00774020(*(undefined4 *)(puVar2 + 700),width);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_0077402c(*(undefined4 *)(puVar2 + 700),height);
  return;
}


// --- SetGUIMiniMapUseCustomMaterial  @00674d48  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapUseCustomMaterial(const val: Boolean) */

void __stdcall SetGUIMiniMapUseCustomMaterial(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  *(bool *)(*(int *)(puVar2 + 700) + 0x234) = val;
  return;
}


// --- SetGUIMiniMapVAlign  @00674e04  body=44  c=0/3 ---
//   callees: FUN_00846eec, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapVAlign(const valign: String) */

void __stdcall SetGUIMiniMapVAlign(char *valign)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  uVar1 = FUN_00846eec(valign);
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
  *(undefined1 *)(*(int *)(puVar3 + 700) + 0x20c) = uVar1;
  return;
}


// --- SetGUIMiniMapVisible  @00674a50  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapVisible(visible: Boolean) */

void __stdcall SetGUIMiniMapVisible(bool visible)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  (**(code **)(**(int **)(puVar2 + 700) + 0x38))(*(int **)(puVar2 + 700),visible);
  return;
}


// --- SetGUIMiniMapWidth  @00674c48  body=34  c=0/3 ---
//   callees: FUN_00876b7c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIMiniMapWidth(width: Float) */

void __stdcall SetGUIMiniMapWidth(float width)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00876b7c(*(undefined4 *)(puVar2 + 700),extraout_EDX,extraout_ECX,width);
  return;
}


