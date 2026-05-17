// =============================================================== //
// Bucket: gui/mini
// Functions: 41
// =============================================================== //
//
// Table of contents:
//   CreateGUIMiniMapPrimitive                                    @ 006760a0  body=46, callers=0
//   GUIMiniMapExcludePlayersAdd                                  @ 0067dee0  body=169, callers=0
//   GUIMiniMapExcludePlayersClear                                @ 0067dec0  body=31, callers=0
//   GUIMiniMapIncludePlayersAdd                                  @ 0067dfb8  body=169, callers=0
//   GUIMiniMapIncludePlayersClear                                @ 0067df98  body=31, callers=0
//   GUIMiniMapLoadCustomMaterialFromTextFile                     @ 00674d6c  body=34, callers=0
//   GUIMiniMapLoadCustomTextureFromImageFile                     @ 00674d90  body=34, callers=0
//   GUIMiniMapPrimitivesClear                                    @ 00676248  body=25, callers=0
//   GUIMiniMapSaveToBitmap                                       @ 00674d08  body=34, callers=0
//   GUIMiniMapUpdate                                             @ 00674be4  body=27, callers=0
//   GetGUIMiniMapHAlign                                          @ 00674ddc  body=40, callers=0
//   GetGUIMiniMapHeight                                          @ 00674c24  body=34, callers=0
//   GetGUIMiniMapLayer                                           @ 0067e070  body=25, callers=0
//   GetGUIMiniMapPositionX                                       @ 00674e5c  body=34, callers=0
//   GetGUIMiniMapPositionY                                       @ 00674e80  body=34, callers=0
//   GetGUIMiniMapPositionZ                                       @ 00674ea4  body=34, callers=0
//   GetGUIMiniMapPrimitiveIndexOfTag                             @ 0067631c  body=90, callers=0
//   GetGUIMiniMapPrimitiveTag                                    @ 006762a0  body=45, callers=0
//   GetGUIMiniMapPrimitiveVisible                                @ 006762d0  body=45, callers=0
//   GetGUIMiniMapPrimitivesCount                                 @ 00676300  body=25, callers=0
//   GetGUIMiniMapTextureHeight                                   @ 00674cec  body=26, callers=0
//   GetGUIMiniMapTextureWidth                                    @ 00674cd0  body=26, callers=0
//   GetGUIMiniMapUseCustomMaterial                               @ 00674d2c  body=26, callers=0
//   GetGUIMiniMapVAlign                                          @ 00674db4  body=40, callers=0
//   GetGUIMiniMapVisible                                         @ 00674a38  body=23, callers=0
//   GetGUIMiniMapWidth                                           @ 00674c00  body=34, callers=0
//   SetGUIMiniMapHAlign                                          @ 00674e30  body=44, callers=0
//   SetGUIMiniMapHeight                                          @ 00674c6c  body=34, callers=0
//   SetGUIMiniMapLayer                                           @ 0067e08c  body=34, callers=0
//   SetGUIMiniMapPosition                                        @ 00674ec8  body=109, callers=0
//   SetGUIMiniMapPrimitiveBlink                                  @ 006761c4  body=82, callers=0
//   SetGUIMiniMapPrimitiveDirection                              @ 00676104  body=49, callers=0
//   SetGUIMiniMapPrimitiveName                                   @ 00676164  body=93, callers=0
//   SetGUIMiniMapPrimitivePosition                               @ 006760d0  body=49, callers=0
//   SetGUIMiniMapPrimitiveTag                                    @ 00676138  body=44, callers=0
//   SetGUIMiniMapPrimitiveVisible                                @ 0067621c  body=44, callers=0
//   SetGUIMiniMapTextureSize                                     @ 00674c90  body=61, callers=0
//   SetGUIMiniMapUseCustomMaterial                               @ 00674d48  body=35, callers=0
//   SetGUIMiniMapVAlign                                          @ 00674e04  body=44, callers=0
//   SetGUIMiniMapVisible                                         @ 00674a50  body=34, callers=0
//   SetGUIMiniMapWidth                                           @ 00674c48  body=34, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006760a0
// name:      CreateGUIMiniMapPrimitive
// signature: DWS-native: function CreateGUIMiniMapPrimitive(const name: String): Integer
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00710248, FUN_007744cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CreateGUIMiniMapPrimitive(const name: String): Integer */

int __stdcall CreateGUIMiniMapPrimitive(char *name)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_007744cc(*(undefined4 *)(iVar1 + 700),name);
  if (iVar1 == 0) {
    iVar1 = -1;
  }
  else {
    iVar1 = *(int *)(iVar1 + 0x44);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      0067dee0
// name:      GUIMiniMapExcludePlayersAdd
// signature: DWS-native: procedure GUIMiniMapExcludePlayersAdd(const playername: String)
// body_size: 169
// callers (0): (none)
// callees (5): FUN_00405424, FUN_0040bd3c, FUN_0040c138, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIMiniMapExcludePlayersAdd(const playername: String) */

void __stdcall GUIMiniMapExcludePlayersAdd(char *playername)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  local_14 = 0;
  puStack_20 = &LAB_0067df89;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  FUN_0040bd3c(playername,&local_c);
  FUN_0040c138(local_c,&local_8);
  uVar3 = local_8;
  iVar4 = GetDMScriptRoot();
  iVar4 = FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
  piVar1 = *(int **)(*(int *)(iVar4 + 700) + 0x23c);
  iVar4 = (**(code **)(*piVar1 + 0x54))(piVar1,uVar3);
  if (iVar4 == -1) {
    FUN_0040bd3c(playername,&local_14);
    FUN_0040c138(local_14,&local_10);
    uVar3 = local_10;
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
    piVar1 = *(int **)(*(int *)(iVar4 + 700) + 0x23c);
    (**(code **)(*piVar1 + 0x38))(piVar1,uVar3);
  }
  puVar2 = puStack_1c;
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0067df90;
  puStack_20 = (undefined1 *)0x67df88;
  FUN_00405424(&local_14,4,puVar2);
  return;
}


// ====================================================================== //
// addr:      0067dec0
// name:      GUIMiniMapExcludePlayersClear
// signature: DWS-native: procedure GUIMiniMapExcludePlayersClear
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIMiniMapExcludePlayersClear */

void __stdcall GUIMiniMapExcludePlayersClear(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  (**(code **)(**(int **)(*(int *)(iVar1 + 700) + 0x23c) + 0x44))();
  return;
}


// ====================================================================== //
// addr:      0067dfb8
// name:      GUIMiniMapIncludePlayersAdd
// signature: DWS-native: procedure GUIMiniMapIncludePlayersAdd(const playername: String)
// body_size: 169
// callers (0): (none)
// callees (5): FUN_00405424, FUN_0040bd3c, FUN_0040c138, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIMiniMapIncludePlayersAdd(const playername: String) */

void __stdcall GUIMiniMapIncludePlayersAdd(char *playername)

{
  int *piVar1;
  undefined1 *puVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  local_14 = 0;
  puStack_20 = &LAB_0067e061;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  FUN_0040bd3c(playername,&local_c);
  FUN_0040c138(local_c,&local_8);
  uVar3 = local_8;
  iVar4 = GetDMScriptRoot();
  iVar4 = FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
  piVar1 = *(int **)(*(int *)(iVar4 + 700) + 0x240);
  iVar4 = (**(code **)(*piVar1 + 0x54))(piVar1,uVar3);
  if (iVar4 == -1) {
    FUN_0040bd3c(playername,&local_14);
    FUN_0040c138(local_14,&local_10);
    uVar3 = local_10;
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
    piVar1 = *(int **)(*(int *)(iVar4 + 700) + 0x240);
    (**(code **)(*piVar1 + 0x38))(piVar1,uVar3);
  }
  puVar2 = puStack_1c;
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0067e068;
  puStack_20 = (undefined1 *)0x67e060;
  FUN_00405424(&local_14,4,puVar2);
  return;
}


// ====================================================================== //
// addr:      0067df98
// name:      GUIMiniMapIncludePlayersClear
// signature: DWS-native: procedure GUIMiniMapIncludePlayersClear
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIMiniMapIncludePlayersClear */

void __stdcall GUIMiniMapIncludePlayersClear(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  (**(code **)(**(int **)(*(int *)(iVar1 + 700) + 0x240) + 0x44))();
  return;
}


// ====================================================================== //
// addr:      00674d6c
// name:      GUIMiniMapLoadCustomMaterialFromTextFile
// signature: DWS-native: procedure GUIMiniMapLoadCustomMaterialFromTextFile(const filename: String)
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00775cb0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIMiniMapLoadCustomMaterialFromTextFile(const filename: String) */

void __stdcall GUIMiniMapLoadCustomMaterialFromTextFile(char *filename)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00775cb0(*(undefined4 *)(iVar1 + 700),filename);
  return;
}


// ====================================================================== //
// addr:      00674d90
// name:      GUIMiniMapLoadCustomTextureFromImageFile
// signature: DWS-native: procedure GUIMiniMapLoadCustomTextureFromImageFile(const filename: String)
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00775d28, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIMiniMapLoadCustomTextureFromImageFile(const filename: String) */

void __stdcall GUIMiniMapLoadCustomTextureFromImageFile(char *filename)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00775d28(*(undefined4 *)(iVar1 + 700),filename);
  return;
}


// ====================================================================== //
// addr:      00676248
// name:      GUIMiniMapPrimitivesClear
// signature: DWS-native: procedure GUIMiniMapPrimitivesClear()
// body_size: 25
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00774594, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIMiniMapPrimitivesClear() */

void __stdcall GUIMiniMapPrimitivesClear(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00774594(*(undefined4 *)(iVar1 + 700));
  return;
}


// ====================================================================== //
// addr:      00674d08
// name:      GUIMiniMapSaveToBitmap
// signature: DWS-native: procedure GUIMiniMapSaveToBitmap(const filename: String)
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00773fd0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIMiniMapSaveToBitmap(const filename: String) */

void __stdcall GUIMiniMapSaveToBitmap(char *filename)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00773fd0(*(undefined4 *)(iVar1 + 700),filename);
  return;
}


// ====================================================================== //
// addr:      00674be4
// name:      GUIMiniMapUpdate
// signature: DWS-native: procedure GUIMiniMapUpdate()
// body_size: 27
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIMiniMapUpdate() */

void __stdcall GUIMiniMapUpdate(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined1 *)(*(int *)(iVar1 + 700) + 400) = 0;
  return;
}


// ====================================================================== //
// addr:      00674ddc
// name:      GetGUIMiniMapHAlign
// signature: DWS-native: function GetGUIMiniMapHAlign(): String
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00846f04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapHAlign(): String */

char * __stdcall GetGUIMiniMapHAlign(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00846f04(CONCAT31((int3)((uint)*(int *)(iVar1 + 700) >> 8),
                                         *(undefined1 *)(*(int *)(iVar1 + 700) + 0x20d)),
                                in_stack_00000004);
  return pcVar2;
}


// ====================================================================== //
// addr:      00674c24
// name:      GetGUIMiniMapHeight
// signature: DWS-native: function GetGUIMiniMapHeight(): Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapHeight(): Float */

float __stdcall GetGUIMiniMapHeight(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(*(int *)(iVar1 + 700) + 0xac);
}


// ====================================================================== //
// addr:      0067e070
// name:      GetGUIMiniMapLayer
// signature: DWS-native: function GetGUIMiniMapLayer: Integer
// body_size: 25
// callers (0): (none)
// callees (3): FUN_004cb730, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapLayer: Integer */

int __stdcall GetGUIMiniMapLayer(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_004cb730(*(undefined4 *)(iVar1 + 700));
  return iVar1;
}


// ====================================================================== //
// addr:      00674e5c
// name:      GetGUIMiniMapPositionX
// signature: DWS-native: function GetGUIMiniMapPositionX(): Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapPositionX(): Float */

float __stdcall GetGUIMiniMapPositionX(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(*(int *)(*(int *)(iVar1 + 700) + 0x44) + 0x1c);
}


// ====================================================================== //
// addr:      00674e80
// name:      GetGUIMiniMapPositionY
// signature: DWS-native: function GetGUIMiniMapPositionY(): Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapPositionY(): Float */

float __stdcall GetGUIMiniMapPositionY(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(*(int *)(*(int *)(iVar1 + 700) + 0x44) + 0x20);
}


// ====================================================================== //
// addr:      00674ea4
// name:      GetGUIMiniMapPositionZ
// signature: DWS-native: function GetGUIMiniMapPositionZ(): Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapPositionZ(): Float */

float __stdcall GetGUIMiniMapPositionZ(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(*(int *)(*(int *)(iVar1 + 700) + 0x44) + 0x24);
}


// ====================================================================== //
// addr:      0067631c
// name:      GetGUIMiniMapPrimitiveIndexOfTag
// signature: DWS-native: function GetGUIMiniMapPrimitiveIndexOfTag(atag: Integer): Integer
// body_size: 90
// callers (0): (none)
// callees (4): FUN_00710248, FUN_007745b0, FUN_007745d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapPrimitiveIndexOfTag(atag: Integer): Integer */

int __stdcall GetGUIMiniMapPrimitiveIndexOfTag(int atag)

{
  int iVar1;
  int iVar2;
  int iVar3;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_007745d0(*(undefined4 *)(iVar1 + 700));
  if (-1 < iVar1 + -1) {
    iVar3 = 0;
    do {
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
      iVar2 = FUN_007745b0(*(undefined4 *)(iVar2 + 700),iVar3);
      if (atag == *(int *)(iVar2 + 0x3c)) {
        return iVar3;
      }
      iVar3 = iVar3 + 1;
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  return -1;
}


// ====================================================================== //
// addr:      006762a0
// name:      GetGUIMiniMapPrimitiveTag
// signature: DWS-native: function GetGUIMiniMapPrimitiveTag(index: Integer): Integer
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00710248, FUN_007745b0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapPrimitiveTag(index: Integer): Integer */

int __stdcall GetGUIMiniMapPrimitiveTag(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_007745b0(*(undefined4 *)(iVar1 + 700),index);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(iVar1 + 0x3c);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006762d0
// name:      GetGUIMiniMapPrimitiveVisible
// signature: DWS-native: function GetGUIMiniMapPrimitiveVisible(index: Integer): Boolean
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00710248, FUN_007745b0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapPrimitiveVisible(index: Integer): Boolean */

bool __stdcall GetGUIMiniMapPrimitiveVisible(int index)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  iVar2 = FUN_007745b0(*(undefined4 *)(iVar2 + 700),index);
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar2 + 4);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00676300
// name:      GetGUIMiniMapPrimitivesCount
// signature: DWS-native: function GetGUIMiniMapPrimitivesCount(): Integer
// body_size: 25
// callers (0): (none)
// callees (3): FUN_00710248, FUN_007745d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapPrimitivesCount(): Integer */

int __stdcall GetGUIMiniMapPrimitivesCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_007745d0(*(undefined4 *)(iVar1 + 700));
  return iVar1;
}


// ====================================================================== //
// addr:      00674cec
// name:      GetGUIMiniMapTextureHeight
// signature: DWS-native: function GetGUIMiniMapTextureHeight(): Integer
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapTextureHeight(): Integer */

int __stdcall GetGUIMiniMapTextureHeight(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(*(int *)(iVar1 + 700) + 0x198);
}


// ====================================================================== //
// addr:      00674cd0
// name:      GetGUIMiniMapTextureWidth
// signature: DWS-native: function GetGUIMiniMapTextureWidth(): Integer
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapTextureWidth(): Integer */

int __stdcall GetGUIMiniMapTextureWidth(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(*(int *)(iVar1 + 700) + 0x194);
}


// ====================================================================== //
// addr:      00674d2c
// name:      GetGUIMiniMapUseCustomMaterial
// signature: DWS-native: function GetGUIMiniMapUseCustomMaterial: Boolean
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapUseCustomMaterial: Boolean */

bool __stdcall GetGUIMiniMapUseCustomMaterial(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 700) + 0x234);
}


// ====================================================================== //
// addr:      00674db4
// name:      GetGUIMiniMapVAlign
// signature: DWS-native: function GetGUIMiniMapVAlign(): String
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00846ecc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapVAlign(): String */

char * __stdcall GetGUIMiniMapVAlign(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00846ecc(CONCAT31((int3)((uint)*(int *)(iVar1 + 700) >> 8),
                                         *(undefined1 *)(*(int *)(iVar1 + 700) + 0x20c)),
                                in_stack_00000004);
  return pcVar2;
}


// ====================================================================== //
// addr:      00674a38
// name:      GetGUIMiniMapVisible
// signature: DWS-native: function GetGUIMiniMapVisible(): Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapVisible(): Boolean */

bool __stdcall GetGUIMiniMapVisible(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 700) + 100);
}


// ====================================================================== //
// addr:      00674c00
// name:      GetGUIMiniMapWidth
// signature: DWS-native: function GetGUIMiniMapWidth(): Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIMiniMapWidth(): Float */

float __stdcall GetGUIMiniMapWidth(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(*(int *)(iVar1 + 700) + 0xa8);
}


// ====================================================================== //
// addr:      00674e30
// name:      SetGUIMiniMapHAlign
// signature: DWS-native: procedure SetGUIMiniMapHAlign(const halign: String)
// body_size: 44
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00846f24, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapHAlign(const halign: String) */

void __stdcall SetGUIMiniMapHAlign(char *halign)

{
  undefined1 uVar1;
  int iVar2;
  
  uVar1 = FUN_00846f24(halign);
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  *(undefined1 *)(*(int *)(iVar2 + 700) + 0x20d) = uVar1;
  return;
}


// ====================================================================== //
// addr:      00674c6c
// name:      SetGUIMiniMapHeight
// signature: DWS-native: procedure SetGUIMiniMapHeight(height: Float)
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00876b9c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapHeight(height: Float) */

void __stdcall SetGUIMiniMapHeight(float height)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,height);
  FUN_00876b9c(*(undefined4 *)(iVar1 + 700),extraout_EDX_00,extraout_ECX_00,height);
  return;
}


// ====================================================================== //
// addr:      0067e08c
// name:      SetGUIMiniMapLayer
// signature: DWS-native: procedure SetGUIMiniMapLayer(i: Integer)
// body_size: 34
// callers (0): (none)
// callees (3): FUN_004cb748, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapLayer(i: Integer) */

void __stdcall SetGUIMiniMapLayer(int i)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_004cb748(*(undefined4 *)(iVar1 + 700),i);
  return;
}


// ====================================================================== //
// addr:      00674ec8
// name:      SetGUIMiniMapPosition
// signature: DWS-native: procedure SetGUIMiniMapPosition(x: Float; y: Float; z: Float)
// body_size: 109
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapPosition(x: Float; y: Float; z: Float) */

void __stdcall SetGUIMiniMapPosition(float x,float y,float z)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00890d34(*(undefined4 *)(*(int *)(iVar1 + 700) + 0x44),0,extraout_ECX,x);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00890d34(*(undefined4 *)(*(int *)(iVar1 + 700) + 0x44),1,extraout_ECX_00,y);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00890d34(*(undefined4 *)(*(int *)(iVar1 + 700) + 0x44),2,extraout_ECX_01,z);
  return;
}


// ====================================================================== //
// addr:      006761c4
// name:      SetGUIMiniMapPrimitiveBlink
// signature: DWS-native: procedure SetGUIMiniMapPrimitiveBlink(index: Integer; ainterval: Float; acount: Integer)
// body_size: 82
// callers (0): (none)
// callees (5): FUN_00710248, FUN_007745b0, FUN_0077648c, FUN_007764b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapPrimitiveBlink(index: Integer; ainterval: Float; acount:
   Integer) */

void __stdcall SetGUIMiniMapPrimitiveBlink(int index,float ainterval,int acount)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_007745b0(*(undefined4 *)(iVar1 + 700),index);
  if (iVar1 != 0) {
    if ((ainterval <= 0.0) || (acount < 1)) {
      FUN_007764b8(iVar1);
    }
    else {
      FUN_0077648c(iVar1,acount,extraout_ECX,ainterval);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00676104
// name:      SetGUIMiniMapPrimitiveDirection
// signature: DWS-native: procedure SetGUIMiniMapPrimitiveDirection(index: Integer; x: Float; y: Float)
// body_size: 49
// callers (0): (none)
// callees (4): FUN_00710248, FUN_007745b0, FUN_00776478, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapPrimitiveDirection(index: Integer; x: Float; y: Float) */

void __stdcall SetGUIMiniMapPrimitiveDirection(int index,float x,float y)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_007745b0(*(undefined4 *)(iVar1 + 700),index);
  if (iVar1 != 0) {
    FUN_00776478();
  }
  return;
}


// ====================================================================== //
// addr:      00676164
// name:      SetGUIMiniMapPrimitiveName
// signature: DWS-native: procedure SetGUIMiniMapPrimitiveName(index: Integer; const aname: String)
// body_size: 93
// callers (0): (none)
// callees (5): FUN_00425a7c, FUN_005a1f74, FUN_00710248, FUN_007745b0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapPrimitiveName(index: Integer; const aname: String) */

void __stdcall SetGUIMiniMapPrimitiveName(int index,char *aname)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_007745b0(*(undefined4 *)(iVar1 + 700),index);
  if (iVar1 != 0) {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
    iVar2 = FUN_005a1f74(*(undefined4 *)(*(int *)(iVar2 + 700) + 0x21c),aname);
    if (iVar2 != 0) {
      uVar3 = FUN_00425a7c(iVar2);
      *(undefined4 *)(iVar1 + 0x38) = uVar3;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006760d0
// name:      SetGUIMiniMapPrimitivePosition
// signature: DWS-native: procedure SetGUIMiniMapPrimitivePosition(index: Integer; x: Float; y: Float)
// body_size: 49
// callers (0): (none)
// callees (4): FUN_00710248, FUN_007745b0, FUN_00776464, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapPrimitivePosition(index: Integer; x: Float; y: Float) */

void __stdcall SetGUIMiniMapPrimitivePosition(int index,float x,float y)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_007745b0(*(undefined4 *)(iVar1 + 700),index);
  if (iVar1 != 0) {
    FUN_00776464();
  }
  return;
}


// ====================================================================== //
// addr:      00676138
// name:      SetGUIMiniMapPrimitiveTag
// signature: DWS-native: procedure SetGUIMiniMapPrimitiveTag(index: Integer; tag: Integer)
// body_size: 44
// callers (0): (none)
// callees (3): FUN_00710248, FUN_007745b0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapPrimitiveTag(index: Integer; tag: Integer) */

void __stdcall SetGUIMiniMapPrimitiveTag(int index,int tag)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_007745b0(*(undefined4 *)(iVar1 + 700),index);
  if (iVar1 != 0) {
    *(int *)(iVar1 + 0x3c) = tag;
  }
  return;
}


// ====================================================================== //
// addr:      0067621c
// name:      SetGUIMiniMapPrimitiveVisible
// signature: DWS-native: procedure SetGUIMiniMapPrimitiveVisible(index: Integer; vis: Boolean)
// body_size: 44
// callers (0): (none)
// callees (3): FUN_00710248, FUN_007745b0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapPrimitiveVisible(index: Integer; vis: Boolean) */

void __stdcall SetGUIMiniMapPrimitiveVisible(int index,bool vis)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_007745b0(*(undefined4 *)(iVar1 + 700),index);
  if (iVar1 != 0) {
    *(bool *)(iVar1 + 4) = vis;
  }
  return;
}


// ====================================================================== //
// addr:      00674c90
// name:      SetGUIMiniMapTextureSize
// signature: DWS-native: procedure SetGUIMiniMapTextureSize(width, height: Integer)
// body_size: 61
// callers (0): (none)
// callees (4): FUN_00710248, FUN_00774020, FUN_0077402c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapTextureSize(width, height: Integer) */

void __stdcall SetGUIMiniMapTextureSize(int width,int height)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00774020(*(undefined4 *)(iVar1 + 700),width);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0077402c(*(undefined4 *)(iVar1 + 700),height);
  return;
}


// ====================================================================== //
// addr:      00674d48
// name:      SetGUIMiniMapUseCustomMaterial
// signature: DWS-native: procedure SetGUIMiniMapUseCustomMaterial(const val: Boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapUseCustomMaterial(const val: Boolean) */

void __stdcall SetGUIMiniMapUseCustomMaterial(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(iVar1 + 700) + 0x234) = val;
  return;
}


// ====================================================================== //
// addr:      00674e04
// name:      SetGUIMiniMapVAlign
// signature: DWS-native: procedure SetGUIMiniMapVAlign(const valign: String)
// body_size: 44
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00846eec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapVAlign(const valign: String) */

void __stdcall SetGUIMiniMapVAlign(char *valign)

{
  undefined1 uVar1;
  int iVar2;
  
  uVar1 = FUN_00846eec(valign);
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  *(undefined1 *)(*(int *)(iVar2 + 700) + 0x20c) = uVar1;
  return;
}


// ====================================================================== //
// addr:      00674a50
// name:      SetGUIMiniMapVisible
// signature: DWS-native: procedure SetGUIMiniMapVisible(visible: Boolean)
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapVisible(visible: Boolean) */

void __stdcall SetGUIMiniMapVisible(bool visible)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  (**(code **)(**(int **)(iVar1 + 700) + 0x38))(*(int **)(iVar1 + 700),visible);
  return;
}


// ====================================================================== //
// addr:      00674c48
// name:      SetGUIMiniMapWidth
// signature: DWS-native: procedure SetGUIMiniMapWidth(width: Float)
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00876b7c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIMiniMapWidth(width: Float) */

void __stdcall SetGUIMiniMapWidth(float width)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,width);
  FUN_00876b7c(*(undefined4 *)(iVar1 + 700),extraout_EDX_00,extraout_ECX_00,width);
  return;
}


