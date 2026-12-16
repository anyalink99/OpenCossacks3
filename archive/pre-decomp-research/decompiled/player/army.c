// =============================================================== //
// Bucket: player/army
// Functions: 53
// =============================================================== //
//
// Table of contents:
//   GetPlayerArmyDirectPathToArmy                                @ 006972e8  body=70, c=0/3
//   GetPlayerArmyDirectPathToEnemyArmy                           @ 00697a14  body=42, c=0/3
//   GetPlayerArmyDirectionByHandle                               @ 00696b1c  body=83, c=0/3
//   GetPlayerArmyDirectionToArmyByHandle                         @ 0069673c  body=286, c=0/9
//   GetPlayerArmyDirectionToEnemyArmyByHandle                    @ 00697914  body=242, c=0/9
//   GetPlayerArmyDirectionToGroupByHandle                        @ 00696868  body=356, c=0/13
//   GetPlayerArmyDistAndDirToArmyByHandle                        @ 00697808  body=115, c=0/3
//   GetPlayerArmyDistAndDirToEnemyArmyByHandle                   @ 00697b6c  body=90, c=0/3
//   GetPlayerArmyDistToEnemyArmyByHandle                         @ 0069787c  body=99, c=0/4
//   GetPlayerArmyDistanceByHandle                                @ 00696434  body=82, c=0/3
//   GetPlayerArmyDistanceToPointByHandle                         @ 006985f0  body=57, c=0/3
//   GetPlayerArmyFloatValueByHandle                              @ 00696e00  body=163, c=0/7
//   GetPlayerArmyFloatValueIndByHandle                           @ 00697194  body=151, c=0/6
//   GetPlayerArmyFrontCenterByHandle                             @ 006974e0  body=92, c=0/3
//   GetPlayerArmyFrontCenterDirToArmyByHandle                    @ 0069753c  body=277, c=0/9
//   GetPlayerArmyFrontCenterDirToEnemyArmyByHandle               @ 00697a78  body=229, c=0/9
//   GetPlayerArmyFrontCenterDistToArmyByHandle                   @ 0069748c  body=82, c=0/3
//   GetPlayerArmyFrontCenterDistToEnemyArmyByHandle              @ 00697a40  body=54, c=0/3
//   GetPlayerArmyHeightByHandle                                  @ 00696aac  body=109, c=0/5
//   GetPlayerArmyIndexOfNameByHandle                             @ 00696540  body=111, c=0/5
//   GetPlayerArmyIntValueByHandle                                @ 00696cb0  body=152, c=0/7
//   GetPlayerArmyIntValueIndByHandle                             @ 00697064  body=136, c=0/6
//   GetPlayerArmyNameOfIndex                                     @ 006965c0  body=98, c=0/5
//   GetPlayerArmyPositionByHandle                                @ 006969d0  body=105, c=0/4
//   GetPlayerArmyRelativeQuarterByHandle                         @ 00696488  body=80, c=0/3
//   GetPlayerArmyRelativeQuarterToEnemyArmyByHandle              @ 006978e0  body=52, c=0/3
//   GetPlayerArmyRelativeQuarterToGroupByHandle                  @ 006964d8  body=102, c=0/4
//   GetPlayerArmyStackCountByHandle                              @ 00699e7c  body=77, c=0/4
//   GetPlayerArmyStackKeyValueByHandle                           @ 00699ecc  body=179, c=0/8
//   GetPlayerArmyStretchPosByHandle                              @ 00697c34  body=106, c=0/3
//   GetPlayerArmyStretchPosDistAndDirToArmy                      @ 00697ca0  body=82, c=0/3
//   GetPlayerArmyStretchPosDistAndDirToEnemyArmy                 @ 00697cf4  body=90, c=0/3
//   GetPlayerArmyTagByHandle                                     @ 00699e18  body=100, c=0/5
//   GetPlayerArmyValueByHandle                                   @ 00696b70  body=139, c=0/6
//   GetPlayerArmyValueIndByHandle                                @ 00697000  body=98, c=0/5
//   GetPlayerArmyValueIndExistedByHandle                         @ 00698764  body=83, c=0/4
//   GetPlayerArmyValueKeyExistedByHandle                         @ 006987b8  body=83, c=0/4
//   GetPlayerArmyWidthByHandle                                   @ 00696a3c  body=109, c=0/5
//   PlayerArmyCheckLinePointToPoint                              @ 00697e88  body=130, c=0/5
//   PlayerArmyCheckLineToEnemyArmy                               @ 00697d6c  body=159, c=0/6
//   PlayerArmyCheckLineToPoint                                   @ 00697e0c  body=124, c=0/6
//   PlayerArmyGroupSideLeftRight                                 @ 00698060  body=207, c=0/8
//   PlayerArmySetNameByHandle                                    @ 00697788  body=114, c=0/6
//   PlayerArmyTestLineToEnemyArmy                                @ 00697f0c  body=183, c=0/6
//   PlayerArmyTestLineToPoint                                    @ 00697fc4  body=154, c=0/6
//   SetPlayerArmyFloatValueByHandle                              @ 00696eb8  body=165, c=0/7
//   SetPlayerArmyFloatValueIndByHandle                           @ 00697240  body=150, c=0/6
//   SetPlayerArmyIntValueByHandle                                @ 00696d5c  body=149, c=0/7
//   SetPlayerArmyIntValueIndByHandle                             @ 006970fc  body=134, c=0/6
//   SetPlayerArmyStretchPosByHandle                              @ 00697bc8  body=107, c=0/3
//   SetPlayerArmyTagByHandle                                     @ 00699d98  body=113, c=0/6
//   SetPlayerArmyValueByHandle                                   @ 00696c0c  body=147, c=0/6
//   SetPlayerArmyValueIndByHandle                                @ 00696f6c  body=131, c=0/6
//
// =============================================================== //

// --- GetPlayerArmyDirectPathToArmy  @006972e8  body=70  c=0/3 ---
//   callees: FUN_0078d494, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmyDirectPathToArmy(plhandle: Integer; armyindex: Integer;
   toplhandle: Integer; toarmyindex: Integer): Boolean */

bool __stdcall
GetPlayerArmyDirectPathToArmy(int plhandle,int armyindex,int toplhandle,int toarmyindex)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  TPlayer *pTVar3;
  TPlayer *pTVar4;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar2,plhandle);
  pDVar2 = GetDMScriptRoot();
  pTVar4 = ValidatePlayerHandle((undefined *)pDVar2,toplhandle);
  if ((pTVar3 == (TPlayer *)0x0) || (pTVar4 == (TPlayer *)0x0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0078d494(*(undefined4 *)&pTVar3->field_0x68,armyindex,pTVar4,toarmyindex);
  }
  return (bool)uVar1;
}


// --- GetPlayerArmyDirectPathToEnemyArmy  @00697a14  body=42  c=0/3 ---
//   callees: FUN_0078d52c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmyDirectPathToEnemyArmy(plhandle: Integer; armyindex: Integer;
   enemyarmyindex: Integer): Boolean */

bool __stdcall GetPlayerArmyDirectPathToEnemyArmy(int plhandle,int armyindex,int enemyarmyindex)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 == (TPlayer *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0078d52c(*(undefined4 *)&pTVar2->field_0x68,armyindex,enemyarmyindex);
  }
  return (bool)uVar1;
}


// --- GetPlayerArmyDirectionByHandle  @00696b1c  body=83  c=0/3 ---
//   callees: FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure GetPlayerArmyDirectionByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; var dirx: Float; var diry: Float) */

void __stdcall
GetPlayerArmyDirectionByHandle(int plhandle,int armyindex,bool enemyarmy,float *dirx,float *diry)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  *dirx = 0.0;
  *diry = 0.0;
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    }
    if (iVar2 != 0) {
      *dirx = *(float *)(iVar2 + 0x6c);
      *diry = *(float *)(iVar2 + 0x74);
    }
  }
  return;
}


// --- GetPlayerArmyDirectionToArmyByHandle  @0069673c  body=286  c=0/9 ---
//   callees: FUN_004a31fc, FUN_004a328c, FUN_004a6520, FUN_0050dbf0, FUN_00789cdc, FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle, ... +1 more


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: procedure GetPlayerArmyDirectionToArmyByHandle(plhandle: Integer; armyindex: Integer;
   toplhandle: Integer; toarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float) */

void __stdcall
GetPlayerArmyDirectionToArmyByHandle
          (int plhandle,int armyindex,int toplhandle,int toarmyindex,float *dirx,float *diry,
          float *angle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  TPlayer *pTVar3;
  int iVar4;
  int iVar5;
  float10 in_ST0;
  float10 in_ST2;
  undefined1 local_2c [12];
  undefined1 local_20 [12];
  float local_14;
  undefined4 local_10;
  float local_c;
  int local_8;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  local_8 = armyindex;
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,toplhandle);
  *dirx = 0.0;
  *diry = 1.0;
  *angle = 0.0;
  if ((pTVar2 != (TPlayer *)0x0) && (pTVar3 != (TPlayer *)0x0)) {
    iVar4 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x68,local_8);
    iVar5 = FUN_0078a03c(*(undefined4 *)&pTVar3->field_0x68,toarmyindex);
    if ((iVar4 != 0) && (iVar5 != 0)) {
      FUN_00789cdc(iVar4,local_20);
      FUN_00789cdc(iVar5,local_2c);
      _Vector_Subtract3(local_2c,local_20,&local_14);
      local_10 = 0;
      FUN_004a31fc(&local_14);
      if (in_ST0 <= _DAT_0069685c) {
        local_14 = *(float *)PTR_DAT_008fc834;
        local_10 = *(undefined4 *)(PTR_DAT_008fc834 + 4);
        local_c = *(float *)(PTR_DAT_008fc834 + 8);
      }
      else {
        FUN_004a328c(&local_14);
      }
      *dirx = local_14;
      *diry = local_c;
      *dirx = *dirx;
      *diry = *diry;
      FUN_0050dbf0();
      FUN_004a6520();
      *angle = (float)in_ST2;
    }
  }
  return;
}


// --- GetPlayerArmyDirectionToEnemyArmyByHandle  @00697914  body=242  c=0/9 ---
//   callees: FUN_004a31fc, FUN_004a328c, FUN_004a6520, FUN_0050dbf0, FUN_00789cdc, FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle, ... +1 more


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: procedure GetPlayerArmyDirectionToEnemyArmyByHandle(plhandle: Integer; armyindex:
   Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float) */

void __stdcall
GetPlayerArmyDirectionToEnemyArmyByHandle
          (int plhandle,int armyindex,int enemyarmyindex,float *dirx,float *diry,float *angle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  int iVar3;
  float10 in_ST0;
  float10 in_ST2;
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  float local_10;
  undefined4 local_c;
  float local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  *dirx = 0.0;
  *diry = 1.0;
  *angle = 0.0;
  if (pTVar1 != (TPlayer *)0x0) {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,enemyarmyindex);
    if ((iVar2 != 0) && (iVar3 != 0)) {
      FUN_00789cdc(iVar2,local_1c);
      FUN_00789cdc(iVar3,local_28);
      _Vector_Subtract3(local_28,local_1c,&local_10);
      local_c = 0;
      FUN_004a31fc(&local_10);
      if (in_ST0 <= _DAT_00697a08) {
        local_10 = *(float *)PTR_DAT_008fc834;
        local_c = *(undefined4 *)(PTR_DAT_008fc834 + 4);
        local_8 = *(float *)(PTR_DAT_008fc834 + 8);
      }
      else {
        FUN_004a328c(&local_10);
      }
      *dirx = local_10;
      *diry = local_8;
      FUN_0050dbf0();
      FUN_004a6520();
      *angle = (float)in_ST2;
    }
  }
  return;
}


// --- GetPlayerArmyDirectionToGroupByHandle  @00696868  body=356  c=0/13 ---
//   callees: FUN_004a23f8, FUN_004a328c, FUN_004a35d4, FUN_004a6520, FUN_0050dbf0, FUN_0078a03c, FUN_007b3c28, FUN_007b40c4, ... +5 more


/* DWS-native: procedure GetPlayerArmyDirectionToGroupByHandle(plhandle: Integer; armyindex:
   Integer; togrhandle: Integer; enemyarmy: Boolean; var dirx: Float; var diry: Float; var angle:
   Float) */

void __stdcall
GetPlayerArmyDirectionToGroupByHandle
          (int plhandle,int armyindex,int togrhandle,bool enemyarmy,float *dirx,float *diry,
          float *angle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  int iVar3;
  undefined *puVar4;
  int iVar5;
  float10 in_ST1;
  undefined1 local_3c [12];
  float local_30 [2];
  float local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined *local_c;
  int local_8;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  pDVar1 = GetDMScriptRoot();
  local_c = ResolveTaggedHandle((undefined *)pDVar1,togrhandle);
  *dirx = 0.0;
  *diry = 0.0;
  *angle = 0.0;
  if ((pTVar2 != (TPlayer *)0x0) && (local_c != (undefined *)0x0)) {
    if (enemyarmy) {
      iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x6c,armyindex);
    }
    else {
      iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x68,armyindex);
    }
    if (iVar3 != 0) {
      FUN_007b3c28(local_c);
      local_18 = *(undefined4 *)PTR_DAT_008fc308;
      local_14 = *(undefined4 *)(PTR_DAT_008fc308 + 4);
      local_10 = *(undefined4 *)(PTR_DAT_008fc308 + 8);
      iVar5 = *(int *)(*(int *)(iVar3 + 8) + 0xc);
      if (-1 < iVar5 + -1) {
        local_8 = 0;
        do {
          puVar4 = _Collection_GetItem(*(TCollection_Internal **)(iVar3 + 8),local_8);
          FUN_007b3c28(puVar4);
          FUN_007b40c4(puVar4,local_3c);
          FUN_004a23f8(&local_18,local_3c);
          local_8 = local_8 + 1;
          iVar5 = iVar5 + -1;
        } while (iVar5 != 0);
      }
      if (0 < *(int *)(*(int *)(iVar3 + 8) + 0xc)) {
        FUN_004a35d4(&local_18);
      }
      local_24 = *(undefined4 *)(local_c + 0x48);
      local_20 = *(undefined4 *)(local_c + 0x4c);
      local_1c = *(undefined4 *)(local_c + 0x50);
      _Vector_Subtract3(&local_24,&local_18,local_30);
      FUN_004a328c(local_30);
      *dirx = local_30[0];
      *diry = local_28;
      FUN_0050dbf0();
      FUN_004a6520();
      *angle = (float)in_ST1;
    }
  }
  return;
}


// --- GetPlayerArmyDistAndDirToArmyByHandle  @00697808  body=115  c=0/3 ---
//   callees: FUN_0078c694, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure GetPlayerArmyDistAndDirToArmyByHandle(plhandle: Integer; armyindex:
   Integer; toplhandle: Integer; toarmyindex: Integer; var dist: Float; var dirx: Float; var diry:
   Float) */

void __stdcall
GetPlayerArmyDistAndDirToArmyByHandle
          (int plhandle,int armyindex,int toplhandle,int toarmyindex,float *dist,float *dirx,
          float *diry)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  TPlayer *pTVar3;
  float local_10 [2];
  float local_8;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,toplhandle);
  if ((pTVar2 == (TPlayer *)0x0) || (pTVar3 == (TPlayer *)0x0)) {
    *dist = 0.0;
    *dirx = 1.0;
    *diry = 0.0;
  }
  else {
    FUN_0078c694(*(undefined4 *)&pTVar2->field_0x68,armyindex,pTVar3,local_10,dist,toarmyindex);
    *dirx = local_10[0];
    *diry = local_8;
  }
  return;
}


// --- GetPlayerArmyDistAndDirToEnemyArmyByHandle  @00697b6c  body=90  c=0/3 ---
//   callees: FUN_0078c888, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure GetPlayerArmyDistAndDirToEnemyArmyByHandle(plhandle: Integer; armyindex:
   Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float) */

void __stdcall
GetPlayerArmyDistAndDirToEnemyArmyByHandle
          (int plhandle,int armyindex,int enemyarmyindex,float *dist,float *dirx,float *diry)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  float local_10 [2];
  float local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    *dist = 0.0;
    *dirx = 1.0;
    *diry = 0.0;
  }
  else {
    FUN_0078c888(*(undefined4 *)&pTVar1->field_0x68,armyindex,enemyarmyindex,local_10,dist);
    *dirx = local_10[0];
    *diry = local_8;
  }
  return;
}


// --- GetPlayerArmyDistToEnemyArmyByHandle  @0069787c  body=99  c=0/4 ---
//   callees: FUN_0078a03c, FUN_0078c60c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmyDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmyindex: Integer): Float */

float __stdcall GetPlayerArmyDistToEnemyArmyByHandle(int plhandle,int armyindex,int enemyarmyindex)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  int iVar3;
  float fVar4;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    fVar4 = 0.0;
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,enemyarmyindex);
    if ((iVar2 == 0) || (iVar3 == 0)) {
      fVar4 = 0.0;
    }
    else {
      fVar4 = (float)FUN_0078c60c(*(undefined4 *)&pTVar1->field_0x68,armyindex,enemyarmyindex);
    }
  }
  return fVar4;
}


// --- GetPlayerArmyDistanceByHandle  @00696434  body=82  c=0/3 ---
//   callees: FUN_0078c578, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmyDistanceByHandle(plhandle: Integer; armyindex: Integer;
   toplhandle: Integer; toarmyindex: Integer): Float */

float __stdcall
GetPlayerArmyDistanceByHandle(int plhandle,int armyindex,int toplhandle,int toarmyindex)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  TPlayer *pTVar3;
  float fVar4;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,toplhandle);
  if ((pTVar2 == (TPlayer *)0x0) || (pTVar3 == (TPlayer *)0x0)) {
    fVar4 = 0.0;
  }
  else {
    fVar4 = (float)FUN_0078c578(*(undefined4 *)&pTVar2->field_0x68,armyindex,pTVar3,toarmyindex);
  }
  return fVar4;
}


// --- GetPlayerArmyDistanceToPointByHandle  @006985f0  body=57  c=0/3 ---
//   callees: FUN_0078c510, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer;
   px, pz: Float): Float */

float __stdcall GetPlayerArmyDistanceToPointByHandle(int plhandle,int armyindex,float px,float pz)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_0078c510(*(undefined4 *)&pTVar1->field_0x68,armyindex);
  }
  return fVar2;
}


// --- GetPlayerArmyFloatValueByHandle  @00696e00  body=163  c=0/7 ---
//   callees: FUN_0078a03c, FUN_008653e4, FUN_0089a5d4, GetDMScriptRoot, ValidatePlayerHandle, _System_IntfCopy, _System_LStrArrayClr


/* DWS-native: function GetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; const name: String): Float */

float __stdcall
GetPlayerArmyFloatValueByHandle(int plhandle,int armyindex,bool enemyarmy,char *name)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  float10 in_ST0;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_10;
  undefined4 local_c;
  float local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0.0;
  local_c = 0;
  local_10 = (char *)0x0;
  puStack_20 = &LAB_00696ea3;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (enemyarmy) {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
  }
  if ((pTVar1 == (TPlayer *)0x0) || (iVar2 == 0)) {
    local_8 = 0.0;
  }
  else {
    _System_IntfCopy(&local_c,name);
    FUN_008653e4(*(undefined4 *)(iVar2 + 0x9c),local_c,&local_10,0,0,0);
    FUN_0089a5d4(local_10);
    local_8 = (float)in_ST0;
  }
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_00696eaa;
  array_ptr = &local_10;
  puStack_20 = (undefined1 *)0x696ea2;
  _System_LStrArrayClr(array_ptr,2);
  return (float)array_ptr;
}


// --- GetPlayerArmyFloatValueIndByHandle  @00697194  body=151  c=0/6 ---
//   callees: FUN_0078a03c, FUN_008653ac, FUN_0089a5d4, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrClr


/* DWS-native: function GetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; index: Integer): Float */

float __stdcall
GetPlayerArmyFloatValueIndByHandle(int plhandle,int armyindex,bool enemyarmy,int index)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  char *pcVar3;
  undefined4 *in_FS_OFFSET;
  float10 in_ST0;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_c;
  float local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_c = (char *)0x0;
  puStack_1c = &LAB_0069722b;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (enemyarmy) {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
  }
  if ((pTVar1 == (TPlayer *)0x0) || (iVar2 == 0)) {
    local_8 = 0.0;
  }
  else {
    FUN_008653ac(*(undefined4 *)(iVar2 + 0x9c),index,&local_c,0,0,0);
    FUN_0089a5d4(local_c);
    local_8 = (float)in_ST0;
  }
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00697232;
  puStack_1c = (undefined1 *)0x69722a;
  pcVar3 = _System_LStrClr(&local_c);
  return (float)pcVar3;
}


// --- GetPlayerArmyFrontCenterByHandle  @006974e0  body=92  c=0/3 ---
//   callees: FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure GetPlayerArmyFrontCenterByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; var posx: Float; var posz: Float) */

void __stdcall
GetPlayerArmyFrontCenterByHandle(int plhandle,int armyindex,bool enemyarmy,float *posx,float *posz)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  *posx = 0.0;
  *posz = 0.0;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    }
    if (iVar2 != 0) {
      *posx = *(float *)(iVar2 + 0x84);
      *posz = *(float *)(iVar2 + 0x8c);
    }
  }
  return;
}


// --- GetPlayerArmyFrontCenterDirToArmyByHandle  @0069753c  body=277  c=0/9 ---
//   callees: FUN_004a31fc, FUN_004a328c, FUN_004a6520, FUN_0050dbf0, FUN_00789cdc, FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle, ... +1 more


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: procedure GetPlayerArmyFrontCenterDirToArmyByHandle(plhandle: Integer; armyindex:
   Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Float; var diry: Float; var angle:
   Float) */

void __stdcall
GetPlayerArmyFrontCenterDirToArmyByHandle
          (int plhandle,int armyindex,int toplhandle,int toarmyindex,float *dirx,float *diry,
          float *angle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  TPlayer *pTVar3;
  int iVar4;
  int iVar5;
  float10 in_ST0;
  float10 in_ST2;
  undefined1 local_20 [12];
  float local_14;
  undefined4 local_10;
  float local_c;
  int local_8;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  local_8 = armyindex;
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,toplhandle);
  *dirx = 0.0;
  *diry = 1.0;
  *angle = 0.0;
  if ((pTVar2 != (TPlayer *)0x0) && (pTVar3 != (TPlayer *)0x0)) {
    iVar4 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x68,local_8);
    iVar5 = FUN_0078a03c(*(undefined4 *)&pTVar3->field_0x68,toarmyindex);
    if ((iVar4 != 0) && (iVar5 != 0)) {
      FUN_00789cdc(iVar5,local_20);
      _Vector_Subtract3(iVar4 + 0x84,local_20,&local_14);
      local_10 = 0;
      FUN_004a31fc(&local_14);
      if (in_ST0 <= _DAT_00697654) {
        local_14 = *(float *)PTR_DAT_008fc834;
        local_10 = *(undefined4 *)(PTR_DAT_008fc834 + 4);
        local_c = *(float *)(PTR_DAT_008fc834 + 8);
      }
      else {
        FUN_004a328c(&local_14);
      }
      *dirx = local_14;
      *diry = local_c;
      *dirx = *dirx;
      *diry = *diry;
      FUN_0050dbf0();
      FUN_004a6520();
      *angle = (float)in_ST2;
    }
  }
  return;
}


// --- GetPlayerArmyFrontCenterDirToEnemyArmyByHandle  @00697a78  body=229  c=0/9 ---
//   callees: FUN_004a31fc, FUN_004a328c, FUN_004a6520, FUN_0050dbf0, FUN_00789cdc, FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle, ... +1 more


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: procedure GetPlayerArmyFrontCenterDirToEnemyArmyByHandle(plhandle: Integer;
   armyindex: Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)
    */

void __stdcall
GetPlayerArmyFrontCenterDirToEnemyArmyByHandle
          (int plhandle,int armyindex,int enemyarmyindex,float *dirx,float *diry,float *angle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  int iVar3;
  float10 in_ST0;
  float10 in_ST2;
  undefined1 local_1c [12];
  float local_10;
  undefined4 local_c;
  float local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  *dirx = 0.0;
  *diry = 1.0;
  *angle = 0.0;
  if (pTVar1 != (TPlayer *)0x0) {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,enemyarmyindex);
    if ((iVar2 != 0) && (iVar3 != 0)) {
      FUN_00789cdc(iVar3,local_1c);
      _Vector_Subtract3(iVar2 + 0x84,local_1c,&local_10);
      local_c = 0;
      FUN_004a31fc(&local_10);
      if (in_ST0 <= _DAT_00697b60) {
        local_10 = *(float *)PTR_DAT_008fc834;
        local_c = *(undefined4 *)(PTR_DAT_008fc834 + 4);
        local_8 = *(float *)(PTR_DAT_008fc834 + 8);
      }
      else {
        FUN_004a328c(&local_10);
      }
      *dirx = local_10;
      *diry = local_8;
      FUN_0050dbf0();
      FUN_004a6520();
      *angle = (float)in_ST2;
    }
  }
  return;
}


// --- GetPlayerArmyFrontCenterDistToArmyByHandle  @0069748c  body=82  c=0/3 ---
//   callees: FUN_0078ce5c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmyFrontCenterDistToArmyByHandle(plhandle: Integer; armyindex:
   Integer; toplhandle: Integer; toarmyindex: Integer): Float */

float __stdcall
GetPlayerArmyFrontCenterDistToArmyByHandle
          (int plhandle,int armyindex,int toplhandle,int toarmyindex)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  TPlayer *pTVar3;
  float fVar4;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,toplhandle);
  if ((pTVar2 == (TPlayer *)0x0) || (pTVar3 == (TPlayer *)0x0)) {
    fVar4 = 0.0;
  }
  else {
    fVar4 = (float)FUN_0078ce5c(*(undefined4 *)&pTVar2->field_0x68,armyindex,pTVar3,toarmyindex);
  }
  return fVar4;
}


// --- GetPlayerArmyFrontCenterDistToEnemyArmyByHandle  @00697a40  body=54  c=0/3 ---
//   callees: FUN_0078ced4, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmyFrontCenterDistToEnemyArmyByHandle(plhandle: Integer;
   armyindex: Integer; enemyarmyindex: Integer): Float */

float __stdcall
GetPlayerArmyFrontCenterDistToEnemyArmyByHandle(int plhandle,int armyindex,int enemyarmyindex)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_0078ced4(*(undefined4 *)&pTVar1->field_0x68,armyindex,enemyarmyindex);
  }
  return fVar2;
}


// --- GetPlayerArmyHeightByHandle  @00696aac  body=109  c=0/5 ---
//   callees: FUN_004a31fc, FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle, _Vector_Subtract3


/* DWS-native: function GetPlayerArmyHeightByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean): Float */

float __stdcall GetPlayerArmyHeightByHandle(int plhandle,int armyindex,bool enemyarmy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  float fVar3;
  undefined1 local_14 [16];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    fVar3 = 0.0;
  }
  else {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    }
    if (iVar2 == 0) {
      fVar3 = 0.0;
    }
    else {
      _Vector_Subtract3(iVar2 + 0x18,iVar2 + 0x24,local_14);
      fVar3 = (float)FUN_004a31fc(local_14);
    }
  }
  return fVar3;
}


// --- GetPlayerArmyIndexOfNameByHandle  @00696540  body=111  c=0/5 ---
//   callees: FUN_0078a37c, GetDMScriptRoot, ValidatePlayerHandle, _System_IntfCopy, _System_LStrClr


/* DWS-native: function GetPlayerArmyIndexOfNameByHandle(plhandle: Integer; const name: String;
   enemyarmy: Boolean): Integer */

int __stdcall GetPlayerArmyIndexOfNameByHandle(int plhandle,char *name,bool enemyarmy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  char *pcVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_006965af;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  _System_IntfCopy(&local_8,name);
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmy) {
      FUN_0078a37c(*(undefined4 *)&pTVar1->field_0x6c,local_8);
    }
    else {
      FUN_0078a37c(*(undefined4 *)&pTVar1->field_0x68,local_8);
    }
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006965b6;
  puStack_14 = (undefined1 *)0x6965ae;
  pcVar2 = _System_LStrClr(&local_8);
  return (int)pcVar2;
}


// --- GetPlayerArmyIntValueByHandle  @00696cb0  body=152  c=0/7 ---
//   callees: FUN_0040c9b4, FUN_0078a03c, FUN_008653e4, GetDMScriptRoot, ValidatePlayerHandle, _System_IntfCopy, _System_LStrArrayClr


/* DWS-native: function GetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; const name: String): Integer */

int __stdcall GetPlayerArmyIntValueByHandle(int plhandle,int armyindex,bool enemyarmy,char *name)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_c;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_1c = &LAB_00696d48;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (enemyarmy) {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
  }
  if ((pTVar1 != (TPlayer *)0x0) && (iVar2 != 0)) {
    _System_IntfCopy(&local_8,name);
    FUN_008653e4(*(undefined4 *)(iVar2 + 0x9c),local_8,&local_c);
    FUN_0040c9b4(local_c,0);
  }
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00696d4f;
  array_ptr = &local_c;
  puStack_1c = (undefined1 *)0x696d47;
  _System_LStrArrayClr(array_ptr,2);
  return (int)array_ptr;
}


// --- GetPlayerArmyIntValueIndByHandle  @00697064  body=136  c=0/6 ---
//   callees: FUN_0040c9b4, FUN_0078a03c, FUN_008653ac, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrClr


/* DWS-native: function GetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; index: Integer): Integer */

int __stdcall GetPlayerArmyIntValueIndByHandle(int plhandle,int armyindex,bool enemyarmy,int index)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  char *pcVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_18 = &LAB_006970ec;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (enemyarmy) {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
  }
  if ((pTVar1 != (TPlayer *)0x0) && (iVar2 != 0)) {
    FUN_008653ac(*(undefined4 *)(iVar2 + 0x9c),index,&local_8);
    FUN_0040c9b4(local_8,0);
  }
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006970f3;
  puStack_18 = (undefined1 *)0x6970eb;
  pcVar3 = _System_LStrClr(&local_8);
  return (int)pcVar3;
}


// --- GetPlayerArmyNameOfIndex  @006965c0  body=98  c=0/5 ---
//   callees: FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPlayerArmyNameOfIndex(plhandle, armyindex: Integer; enemyarmy: Boolean):
   String */

char * __stdcall GetPlayerArmyNameOfIndex(int plhandle,int armyindex,bool enemyarmy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined3 in_stack_0000000d;
  char in_stack_00000010;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,armyindex);
  if (pTVar1 == (TPlayer *)0x0) {
    plhandle = (int)_System_LStrClr((char **)plhandle);
  }
  else {
    if (in_stack_00000010 == '\0') {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,_enemyarmy);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,_enemyarmy);
    }
    if (iVar2 == 0) {
      plhandle = (int)_System_LStrClr((char **)plhandle);
    }
    else {
      _System_LStrAsg((char **)plhandle,*(char **)(iVar2 + 4));
    }
  }
  return (char *)plhandle;
}


// --- GetPlayerArmyPositionByHandle  @006969d0  body=105  c=0/4 ---
//   callees: FUN_00789cdc, FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure GetPlayerArmyPositionByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; var posx: Float; var posy: Float) */

void __stdcall
GetPlayerArmyPositionByHandle(int plhandle,int armyindex,bool enemyarmy,float *posx,float *posy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  float local_10 [2];
  float local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  *posx = 0.0;
  *posy = 0.0;
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    }
    if (iVar2 != 0) {
      FUN_00789cdc(iVar2,local_10);
      *posx = local_10[0];
      *posy = local_8;
    }
  }
  return;
}


// --- GetPlayerArmyRelativeQuarterByHandle  @00696488  body=80  c=0/3 ---
//   callees: FUN_0078cf48, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmyRelativeQuarterByHandle(plhandle: Integer; armyindex: Integer;
   toplhandle: Integer; toarmyindex: Integer; fov: Float): Integer */

int __stdcall
GetPlayerArmyRelativeQuarterByHandle
          (int plhandle,int armyindex,int toplhandle,int toarmyindex,float fov)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  TPlayer *pTVar3;
  uint uVar4;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,toplhandle);
  if ((pTVar2 == (TPlayer *)0x0) || (pTVar3 == (TPlayer *)0x0)) {
    uVar4 = 0;
  }
  else {
    uVar4 = FUN_0078cf48(*(undefined4 *)&pTVar2->field_0x68,pTVar3,armyindex,fov,toarmyindex);
    uVar4 = uVar4 & 0x7f;
  }
  return uVar4;
}


// --- GetPlayerArmyRelativeQuarterToEnemyArmyByHandle  @006978e0  body=52  c=0/3 ---
//   callees: FUN_0078d2a4, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmyRelativeQuarterToEnemyArmyByHandle(plhandle: Integer;
   armyindex: Integer; enemyarmyindex: Integer; fov: Float): Integer */

int __stdcall
GetPlayerArmyRelativeQuarterToEnemyArmyByHandle
          (int plhandle,int armyindex,int enemyarmyindex,float fov)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  uint uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_0078d2a4(*(undefined4 *)&pTVar1->field_0x68,armyindex,enemyarmyindex,fov);
    uVar2 = uVar2 & 0x7f;
  }
  return uVar2;
}


// --- GetPlayerArmyRelativeQuarterToGroupByHandle  @006964d8  body=102  c=0/4 ---
//   callees: FUN_0078d138, GetDMScriptRoot, ResolveTaggedHandle, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmyRelativeQuarterToGroupByHandle(plhandle: Integer; armyindex:
   Integer; togrhandle: Integer; fov: Float; enemyarmy: Boolean): Integer */

int __stdcall
GetPlayerArmyRelativeQuarterToGroupByHandle
          (int plhandle,int armyindex,int togrhandle,float fov,bool enemyarmy)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  undefined *puVar3;
  uint uVar4;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,togrhandle);
  if ((pTVar2 == (TPlayer *)0x0) || (puVar3 == (undefined *)0x0)) {
    uVar4 = 0;
  }
  else if (enemyarmy) {
    uVar4 = FUN_0078d138(*(undefined4 *)&pTVar2->field_0x6c,armyindex,puVar3,fov);
    uVar4 = uVar4 & 0x7f;
  }
  else {
    uVar4 = FUN_0078d138(*(undefined4 *)&pTVar2->field_0x68,armyindex,puVar3,fov);
    uVar4 = uVar4 & 0x7f;
  }
  return uVar4;
}


// --- GetPlayerArmyStackCountByHandle  @00699e7c  body=77  c=0/4 ---
//   callees: FUN_0078a03c, FUN_00865328, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmyStackCountByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean): Integer */

int __stdcall GetPlayerArmyStackCountByHandle(int plhandle,int armyindex,bool enemyarmy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    }
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = FUN_00865328(*(undefined4 *)(iVar2 + 0x9c));
    }
  }
  return iVar2;
}


// --- GetPlayerArmyStackKeyValueByHandle  @00699ecc  body=179  c=0/8 ---
//   callees: FUN_0078a03c, FUN_00865374, FUN_008653ac, FUN_00866100, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrArrayClr, _System_LStrAsg


/* DWS-native: procedure GetPlayerArmyStackKeyValueByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; stackindex: Integer; var key: String; var value: String) */

void __stdcall
GetPlayerArmyStackKeyValueByHandle
          (int plhandle,int armyindex,bool enemyarmy,int stackindex,char **key,char **value)

{
  char cVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_c;
  char *local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  local_c = (char *)0x0;
  puStack_1c = &LAB_00699f7f;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    if (enemyarmy) {
      iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x6c,armyindex);
    }
    else {
      iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x68,armyindex);
    }
    if (iVar3 != 0) {
      cVar1 = FUN_00866100(*(undefined4 *)(iVar3 + 0x9c),stackindex);
      if (cVar1 != '\0') {
        FUN_00865374(*(undefined4 *)(iVar3 + 0x9c),stackindex,&local_8);
        _System_LStrAsg(key,local_8);
        FUN_008653ac(*(undefined4 *)(iVar3 + 0x9c),stackindex,&local_c);
        _System_LStrAsg(value,local_c);
      }
    }
  }
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00699f86;
  puStack_1c = (undefined1 *)0x699f7e;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- GetPlayerArmyStretchPosByHandle  @00697c34  body=106  c=0/3 ---
//   callees: FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure GetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; var posx: Float; var posz: Float) */

void __stdcall
GetPlayerArmyStretchPosByHandle(int plhandle,int armyindex,bool enemyarmy,float *posx,float *posz)

{
  float fVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  int iVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    if (enemyarmy) {
      iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x6c,armyindex);
    }
    else {
      iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x68,armyindex);
    }
    if (iVar3 != 0) {
      fVar1 = *(float *)(iVar3 + 0x98);
      *posx = *(float *)(iVar3 + 0x90);
      *posz = fVar1;
    }
  }
  return;
}


// --- GetPlayerArmyStretchPosDistAndDirToArmy  @00697ca0  body=82  c=0/3 ---
//   callees: FUN_0078ca78, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure GetPlayerArmyStretchPosDistAndDirToArmy(plhandle: Integer; armyindex:
   Integer; toplhandle: Integer; toarmyindex: Integer; dist: Float; dirx: Float; diry: Float) */

void __stdcall
GetPlayerArmyStretchPosDistAndDirToArmy
          (int plhandle,int armyindex,int toplhandle,int toarmyindex,float dist,float dirx,
          float diry)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  TPlayer *pTVar3;
  undefined1 local_10 [12];
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,toplhandle);
  if ((pTVar2 != (TPlayer *)0x0) && (pTVar3 != (TPlayer *)0x0)) {
    FUN_0078ca78(*(undefined4 *)&pTVar2->field_0x68,armyindex,pTVar3,local_10,&dist,toarmyindex);
  }
  return;
}


// --- GetPlayerArmyStretchPosDistAndDirToEnemyArmy  @00697cf4  body=90  c=0/3 ---
//   callees: FUN_0078cc6c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure GetPlayerArmyStretchPosDistAndDirToEnemyArmy(plhandle: Integer; armyindex:
   Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float) */

void __stdcall
GetPlayerArmyStretchPosDistAndDirToEnemyArmy
          (int plhandle,int armyindex,int enemyarmyindex,float *dist,float *dirx,float *diry)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  float local_10 [2];
  float local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    *dist = 0.0;
    *dirx = 1.0;
    *diry = 0.0;
  }
  else {
    FUN_0078cc6c(*(undefined4 *)&pTVar1->field_0x68,armyindex,enemyarmyindex,local_10,dist);
    *dirx = local_10[0];
    *diry = local_8;
  }
  return;
}


// --- GetPlayerArmyTagByHandle  @00699e18  body=100  c=0/5 ---
//   callees: FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy:
   Boolean): String */

char * __stdcall GetPlayerArmyTagByHandle(int plhandle,int armyindex,bool enemyarmy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined3 in_stack_0000000d;
  char in_stack_00000010;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,armyindex);
  if (pTVar1 == (TPlayer *)0x0) {
    plhandle = (int)_System_LStrClr((char **)plhandle);
  }
  else {
    if (in_stack_00000010 == '\0') {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,_enemyarmy);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,_enemyarmy);
    }
    if (iVar2 == 0) {
      plhandle = (int)_System_LStrClr((char **)plhandle);
    }
    else {
      _System_LStrAsg((char **)plhandle,*(char **)(iVar2 + 0xa4));
    }
  }
  return (char *)plhandle;
}


// --- GetPlayerArmyValueByHandle  @00696b70  body=139  c=0/6 ---
//   callees: FUN_0078a03c, FUN_008653e4, GetDMScriptRoot, ValidatePlayerHandle, _System_IntfCopy, _System_LStrClr


/* DWS-native: function GetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy:
   Boolean; const name: String): String */

char * __stdcall GetPlayerArmyValueByHandle(int plhandle,int armyindex,bool enemyarmy,char *name)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  char *pcVar3;
  undefined4 *in_FS_OFFSET;
  undefined3 in_stack_0000000d;
  undefined4 in_stack_00000014;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_18 = &LAB_00696bfb;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,armyindex);
  if ((char)name == '\0') {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,_enemyarmy);
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,_enemyarmy);
  }
  if ((pTVar1 == (TPlayer *)0x0) || (iVar2 == 0)) {
    _System_LStrClr((char **)plhandle);
  }
  else {
    _System_IntfCopy(&local_8,in_stack_00000014);
    FUN_008653e4(*(undefined4 *)(iVar2 + 0x9c),local_8,plhandle);
  }
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_00696c02;
  puStack_18 = (undefined1 *)0x696bfa;
  pcVar3 = _System_LStrClr(&local_8);
  return pcVar3;
}


// --- GetPlayerArmyValueIndByHandle  @00697000  body=98  c=0/5 ---
//   callees: FUN_0078a03c, FUN_008653ac, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrClr


/* DWS-native: function GetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; index: Integer): String */

char * __stdcall GetPlayerArmyValueIndByHandle(int plhandle,int armyindex,bool enemyarmy,int index)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  char *pcVar3;
  undefined3 in_stack_0000000d;
  undefined4 in_stack_00000014;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,armyindex);
  if ((char)index == '\0') {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,_enemyarmy);
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,_enemyarmy);
  }
  if ((pTVar1 == (TPlayer *)0x0) || (iVar2 == 0)) {
    pcVar3 = _System_LStrClr((char **)plhandle);
  }
  else {
    pcVar3 = (char *)FUN_008653ac(*(undefined4 *)(iVar2 + 0x9c),in_stack_00000014,plhandle);
  }
  return pcVar3;
}


// --- GetPlayerArmyValueIndExistedByHandle  @00698764  body=83  c=0/4 ---
//   callees: FUN_0078a03c, FUN_00866100, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmyValueIndExistedByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; index: Integer): Boolean */

bool __stdcall
GetPlayerArmyValueIndExistedByHandle(int plhandle,int armyindex,bool enemyarmy,int index)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  int iVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (enemyarmy) {
    iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x6c,armyindex);
  }
  else {
    iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x68,armyindex);
  }
  if ((pTVar2 == (TPlayer *)0x0) || (iVar3 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_00866100(*(undefined4 *)(iVar3 + 0x9c),index);
  }
  return (bool)uVar1;
}


// --- GetPlayerArmyValueKeyExistedByHandle  @006987b8  body=83  c=0/4 ---
//   callees: FUN_0078a03c, FUN_008660e8, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmyValueKeyExistedByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; const key: String): Boolean */

bool __stdcall
GetPlayerArmyValueKeyExistedByHandle(int plhandle,int armyindex,bool enemyarmy,char *key)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  int iVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (enemyarmy) {
    iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x6c,armyindex);
  }
  else {
    iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x68,armyindex);
  }
  if ((pTVar2 == (TPlayer *)0x0) || (iVar3 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_008660e8(*(undefined4 *)(iVar3 + 0x9c),key);
  }
  return (bool)uVar1;
}


// --- GetPlayerArmyWidthByHandle  @00696a3c  body=109  c=0/5 ---
//   callees: FUN_004a31fc, FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle, _Vector_Subtract3


/* DWS-native: function GetPlayerArmyWidthByHandle(plhandle: Integer; armyindex: Integer; enemyarmy:
   Boolean): Float */

float __stdcall GetPlayerArmyWidthByHandle(int plhandle,int armyindex,bool enemyarmy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  float fVar3;
  undefined1 local_14 [16];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    fVar3 = 0.0;
  }
  else {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    }
    if (iVar2 == 0) {
      fVar3 = 0.0;
    }
    else {
      _Vector_Subtract3(iVar2 + 0xc,iVar2 + 0x18,local_14);
      fVar3 = (float)FUN_004a31fc(local_14);
    }
  }
  return fVar3;
}


// --- PlayerArmyCheckLinePointToPoint  @00697e88  body=130  c=0/5 ---
//   callees: FUN_0078a03c, FUN_007b55d0, GetDMScriptRoot, ValidatePlayerHandle, _Collection_GetItem


/* DWS-native: function PlayerArmyCheckLinePointToPoint(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; x1,y1, x2,y2: Float): boolean */

bool __stdcall
PlayerArmyCheckLinePointToPoint
          (int plhandle,int armyindex,bool enemyarmy,float x1,float y1,float x2,float y2)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined *puVar3;
  undefined1 unaff_BL;
  undefined4 uVar4;
  float local_1c [3];
  float local_10 [3];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    unaff_BL = 1;
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    if (iVar2 != 0) {
      if ((*(TCollection_Internal **)(iVar2 + 8))->count < 1) {
        unaff_BL = 1;
      }
      else {
        local_10[0] = x1;
        local_10[1] = 0.0;
        local_10[2] = y1;
        local_1c[0] = x2;
        local_1c[1] = 0.0;
        local_1c[2] = y2;
        uVar4 = 0x3f000000;
        puVar3 = _Collection_GetItem(*(TCollection_Internal **)(iVar2 + 8),0);
        unaff_BL = FUN_007b55d0(puVar3,local_10,local_1c,uVar4);
      }
    }
  }
  return (bool)unaff_BL;
}


// --- PlayerArmyCheckLineToEnemyArmy  @00697d6c  body=159  c=0/6 ---
//   callees: FUN_00789cdc, FUN_0078a03c, FUN_007b55d0, GetDMScriptRoot, ValidatePlayerHandle, _Collection_GetItem


/* DWS-native: function PlayerArmyCheckLineToEnemyArmy(plhandle: Integer; armyindex: Integer;
   enemyarmyindex: Integer): boolean */

bool __stdcall PlayerArmyCheckLineToEnemyArmy(int plhandle,int armyindex,int enemyarmyindex)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  int iVar3;
  undefined *puVar4;
  undefined4 uVar5;
  undefined1 local_20 [12];
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined1 local_5;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    local_5 = 1;
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,enemyarmyindex);
    if ((iVar2 != 0) && (iVar3 != 0)) {
      if (*(int *)(*(int *)(iVar2 + 8) + 0xc) < 1) {
        local_5 = 1;
      }
      else {
        local_14 = *(undefined4 *)(iVar2 + 0x84);
        local_10 = *(undefined4 *)(iVar2 + 0x88);
        local_c = *(undefined4 *)(iVar2 + 0x8c);
        FUN_00789cdc(iVar3,local_20);
        uVar5 = 0x3f000000;
        puVar4 = _Collection_GetItem(*(TCollection_Internal **)(iVar2 + 8),0);
        local_5 = FUN_007b55d0(puVar4,&local_14,local_20,uVar5);
      }
    }
  }
  return (bool)local_5;
}


// --- PlayerArmyCheckLineToPoint  @00697e0c  body=124  c=0/6 ---
//   callees: FUN_00789cdc, FUN_0078a03c, FUN_007b55d0, GetDMScriptRoot, ValidatePlayerHandle, _Collection_GetItem


/* DWS-native: function PlayerArmyCheckLineToPoint(plhandle: Integer; armyindex: Integer; enemyarmy:
   Boolean; x,y: Float): boolean */

bool __stdcall PlayerArmyCheckLineToPoint(int plhandle,int armyindex,bool enemyarmy,float x,float y)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined *puVar3;
  undefined1 unaff_BL;
  undefined4 uVar4;
  float local_1c [3];
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    unaff_BL = 1;
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    if (iVar2 != 0) {
      if (*(int *)(*(int *)(iVar2 + 8) + 0xc) < 1) {
        unaff_BL = 1;
      }
      else {
        FUN_00789cdc(iVar2,local_10);
        local_1c[0] = x;
        local_1c[1] = 0.0;
        local_1c[2] = y;
        uVar4 = 0x3f000000;
        puVar3 = _Collection_GetItem(*(TCollection_Internal **)(iVar2 + 8),0);
        unaff_BL = FUN_007b55d0(puVar3,local_10,local_1c,uVar4);
      }
    }
  }
  return (bool)unaff_BL;
}


// --- PlayerArmyGroupSideLeftRight  @00698060  body=207  c=0/8 ---
//   callees: FUN_004a2a60, FUN_004a328c, FUN_00789cdc, FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle, _Collection_GetItem, _Vector_Subtract3


/* DWS-native: function PlayerArmyGroupSideLeftRight(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; groupindex: integer): integer */

int __stdcall PlayerArmyGroupSideLeftRight(int plhandle,int armyindex,bool enemyarmy,int groupindex)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined *puVar3;
  int iVar4;
  undefined1 local_40 [4];
  float local_3c;
  undefined1 local_34 [4];
  undefined4 local_30;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined1 local_10 [12];
  
  iVar4 = 0;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    if (iVar2 != 0) {
      puVar3 = _Collection_GetItem(*(TCollection_Internal **)(iVar2 + 8),groupindex);
      if (puVar3 != (undefined *)0x0) {
        FUN_00789cdc(iVar2,local_10);
        local_28 = *(undefined4 *)(puVar3 + 0x48);
        local_24 = *(undefined4 *)(puVar3 + 0x4c);
        local_20 = *(undefined4 *)(puVar3 + 0x50);
        local_1c = *(undefined4 *)(iVar2 + 0x6c);
        local_14 = *(undefined4 *)(iVar2 + 0x74);
        local_18 = 0;
        FUN_004a328c(&local_1c);
        _Vector_Subtract3(&local_28,local_10,local_34);
        local_30 = 0;
        FUN_004a328c(local_34);
        FUN_004a2a60(&local_1c,local_34,local_40);
        if (0.0 <= local_3c) {
          iVar4 = 2;
        }
        else {
          iVar4 = 1;
        }
      }
    }
  }
  return iVar4;
}


// --- PlayerArmySetNameByHandle  @00697788  body=114  c=0/6 ---
//   callees: FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAddRef, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure PlayerArmySetNameByHandle(plhandle: Integer; armyindex: Integer; enemyarmy:
   Boolean; name: string) */

void __stdcall PlayerArmySetNameByHandle(int plhandle,int armyindex,bool enemyarmy,char *name)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x697794;
  _System_LStrAddRef(name);
  puStack_10 = &LAB_006977fa;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    }
    if (iVar2 != 0) {
      _System_LStrAsg((char **)(iVar2 + 4),name);
    }
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_00697801;
  puStack_10 = (undefined1 *)0x6977f9;
  _System_LStrClr(&name);
  return;
}


// --- PlayerArmyTestLineToEnemyArmy  @00697f0c  body=183  c=0/6 ---
//   callees: FUN_00789cdc, FUN_0078a03c, FUN_007b59f8, GetDMScriptRoot, ValidatePlayerHandle, _Collection_GetItem


/* DWS-native: function PlayerArmyTestLineToEnemyArmy(plhandle: Integer; armyindex: Integer;
   enemyarmyindex: Integer; var resx, resy: Float): boolean */

bool __stdcall
PlayerArmyTestLineToEnemyArmy(int plhandle,int armyindex,int enemyarmyindex,float *resx,float resy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  int iVar3;
  undefined *puVar4;
  undefined4 uVar5;
  float *pfVar6;
  float local_2c [2];
  undefined4 local_24;
  undefined1 local_20 [12];
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined1 local_5;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    local_5 = 1;
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,enemyarmyindex);
    if ((iVar2 != 0) && (iVar3 != 0)) {
      if (*(int *)(*(int *)(iVar2 + 8) + 0xc) < 1) {
        local_5 = 1;
      }
      else {
        local_14 = *(undefined4 *)(iVar2 + 0x84);
        local_10 = *(undefined4 *)(iVar2 + 0x88);
        local_c = *(undefined4 *)(iVar2 + 0x8c);
        FUN_00789cdc(iVar3,local_20);
        pfVar6 = local_2c;
        uVar5 = 0x3f000000;
        puVar4 = _Collection_GetItem(*(TCollection_Internal **)(iVar2 + 8),0);
        local_5 = FUN_007b59f8(puVar4,&local_14,local_20,uVar5,pfVar6);
        *resx = local_2c[0];
        *(undefined4 *)resy = local_24;
      }
    }
  }
  return (bool)local_5;
}


// --- PlayerArmyTestLineToPoint  @00697fc4  body=154  c=0/6 ---
//   callees: FUN_0078a03c, FUN_007b59f8, GetDMScriptRoot, ValidatePlayerHandle, _Collection_GetItem, _Vector_Init3Reversed_Alt


/* DWS-native: function PlayerArmyTestLineToPoint(plhandle: Integer; armyindex: Integer; x, y:
   Float; var resx, resy: Float): boolean */

bool __stdcall
PlayerArmyTestLineToPoint(int plhandle,int armyindex,float x,float y,float *resx,float resy)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  int iVar3;
  undefined *puVar4;
  undefined4 uVar5;
  float *pfVar6;
  float local_28 [2];
  undefined4 local_20;
  undefined1 local_1c [12];
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 == (TPlayer *)0x0) {
    uVar1 = 1;
  }
  else {
    iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x68,armyindex);
    if ((iVar3 == 0) || (*(int *)(*(int *)(iVar3 + 8) + 0xc) < 1)) {
      uVar1 = 1;
    }
    else {
      local_10 = *(undefined4 *)(iVar3 + 0x84);
      local_c = *(undefined4 *)(iVar3 + 0x88);
      local_8 = *(undefined4 *)(iVar3 + 0x8c);
      _Vector_Init3Reversed_Alt(local_1c);
      pfVar6 = local_28;
      uVar5 = 0x3f000000;
      puVar4 = _Collection_GetItem(*(TCollection_Internal **)(iVar3 + 8),0);
      uVar1 = FUN_007b59f8(puVar4,&local_10,local_1c,uVar5,pfVar6);
      *resx = local_28[0];
      *(undefined4 *)resy = local_20;
    }
  }
  return (bool)uVar1;
}


// --- SetPlayerArmyFloatValueByHandle  @00696eb8  body=165  c=0/7 ---
//   callees: FUN_0078a03c, FUN_00865458, FUN_0089a60c, GetDMScriptRoot, ValidatePlayerHandle, _System_IntfCopy, _System_LStrClr


/* DWS-native: procedure SetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; const name: String; value: Float) */

void __stdcall
SetPlayerArmyFloatValueByHandle(int plhandle,int armyindex,bool enemyarmy,char *name,float value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  float10 fVar3;
  undefined4 in_stack_ffffffd0;
  undefined4 uVar4;
  undefined2 uVar5;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_10;
  float local_c;
  char *local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  local_c = 0.0;
  local_10 = (char *)0x0;
  puStack_20 = &LAB_00696f5d;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (enemyarmy) {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
  }
  if ((pTVar1 != (TPlayer *)0x0) && (iVar2 != 0)) {
    _System_IntfCopy(&local_8,name);
    local_c = value;
    fVar3 = (float10)value;
    in_stack_ffffffd0 = SUB104(fVar3,0);
    uVar4 = (undefined4)((unkuint10)fVar3 >> 0x20);
    uVar5 = (undefined2)((unkuint10)fVar3 >> 0x40);
    FUN_0089a60c(&local_10);
    FUN_00865458(*(undefined4 *)(iVar2 + 0x9c),local_8,local_10,in_stack_ffffffd0,uVar4,uVar5);
  }
  *in_FS_OFFSET = in_stack_ffffffd0;
  _System_LStrClr(&local_10);
  _System_LStrClr(&local_8);
  return;
}


// --- SetPlayerArmyFloatValueIndByHandle  @00697240  body=150  c=0/6 ---
//   callees: FUN_0078a03c, FUN_00865418, FUN_0089a60c, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrClr


/* DWS-native: procedure SetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; index: Integer; value: Float) */

void __stdcall
SetPlayerArmyFloatValueIndByHandle(int plhandle,int armyindex,bool enemyarmy,int index,float value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  float10 fVar3;
  undefined4 in_stack_ffffffd4;
  undefined4 uVar4;
  undefined2 uVar5;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_c;
  float local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_c = (char *)0x0;
  puStack_1c = &LAB_006972d6;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (enemyarmy) {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
  }
  if ((pTVar1 != (TPlayer *)0x0) && (iVar2 != 0)) {
    local_8 = value;
    fVar3 = (float10)value;
    in_stack_ffffffd4 = SUB104(fVar3,0);
    uVar4 = (undefined4)((unkuint10)fVar3 >> 0x20);
    uVar5 = (undefined2)((unkuint10)fVar3 >> 0x40);
    FUN_0089a60c(&local_c);
    FUN_00865418(*(undefined4 *)(iVar2 + 0x9c),index,local_c,in_stack_ffffffd4,uVar4,uVar5);
  }
  *in_FS_OFFSET = in_stack_ffffffd4;
  _System_LStrClr(&local_c);
  return;
}


// --- SetPlayerArmyIntValueByHandle  @00696d5c  body=149  c=0/7 ---
//   callees: FUN_0040c758, FUN_0078a03c, FUN_00865458, GetDMScriptRoot, ValidatePlayerHandle, _System_IntfCopy, _System_LStrArrayClr


/* DWS-native: procedure SetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; const name: String; value: Integer) */

void __stdcall
SetPlayerArmyIntValueByHandle(int plhandle,int armyindex,bool enemyarmy,char *name,int value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_c;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_1c = &LAB_00696df1;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (enemyarmy) {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
  }
  if ((pTVar1 != (TPlayer *)0x0) && (iVar2 != 0)) {
    _System_IntfCopy(&local_8,name);
    FUN_0040c758(value,&local_c);
    FUN_00865458(*(undefined4 *)(iVar2 + 0x9c),local_8,local_c);
  }
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00696df8;
  puStack_1c = (undefined1 *)0x696df0;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- SetPlayerArmyIntValueIndByHandle  @006970fc  body=134  c=0/6 ---
//   callees: FUN_0040c758, FUN_0078a03c, FUN_00865418, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrClr


/* DWS-native: procedure SetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; index: Integer; value: Integer) */

void __stdcall
SetPlayerArmyIntValueIndByHandle(int plhandle,int armyindex,bool enemyarmy,int index,int value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_1c = &LAB_00697182;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (enemyarmy) {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
  }
  if ((pTVar1 != (TPlayer *)0x0) && (iVar2 != 0)) {
    FUN_0040c758(value,&local_8);
    FUN_00865418(*(undefined4 *)(iVar2 + 0x9c),index,local_8);
  }
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00697189;
  puStack_1c = (undefined1 *)0x697181;
  _System_LStrClr(&local_8);
  return;
}


// --- SetPlayerArmyStretchPosByHandle  @00697bc8  body=107  c=0/3 ---
//   callees: FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; posx: Float; posz: Float) */

void __stdcall
SetPlayerArmyStretchPosByHandle(int plhandle,int armyindex,bool enemyarmy,float posx,float posz)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    }
    if (iVar2 != 0) {
      *(float *)(iVar2 + 0x90) = posx;
      *(undefined4 *)(iVar2 + 0x94) = 0;
      *(float *)(iVar2 + 0x98) = posz;
    }
  }
  return;
}


// --- SetPlayerArmyTagByHandle  @00699d98  body=113  c=0/6 ---
//   callees: FUN_0078a03c, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAddRef, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy:
   Boolean; ctag: String) */

void __stdcall SetPlayerArmyTagByHandle(int plhandle,int armyindex,bool enemyarmy,char *ctag)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x699da4;
  _System_LStrAddRef(ctag);
  puStack_10 = &LAB_00699e09;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
    }
    _System_LStrAsg((char **)(iVar2 + 0xa4),ctag);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_00699e10;
  puStack_10 = (undefined1 *)0x699e08;
  _System_LStrClr(&ctag);
  return;
}


// --- SetPlayerArmyValueByHandle  @00696c0c  body=147  c=0/6 ---
//   callees: FUN_0078a03c, FUN_00865458, GetDMScriptRoot, ValidatePlayerHandle, _System_IntfCopy, _System_LStrArrayClr


/* DWS-native: procedure SetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; const name: String; const value: String) */

void __stdcall
SetPlayerArmyValueByHandle(int plhandle,int armyindex,bool enemyarmy,char *name,char *value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_c;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_1c = &LAB_00696c9f;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (enemyarmy) {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
  }
  if ((pTVar1 != (TPlayer *)0x0) && (iVar2 != 0)) {
    _System_IntfCopy(&local_8,name);
    _System_IntfCopy(&local_c,value);
    FUN_00865458(*(undefined4 *)(iVar2 + 0x9c),local_8,local_c);
  }
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00696ca6;
  puStack_1c = (undefined1 *)0x696c9e;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- SetPlayerArmyValueIndByHandle  @00696f6c  body=131  c=0/6 ---
//   callees: FUN_0078a03c, FUN_00865418, GetDMScriptRoot, ValidatePlayerHandle, _System_IntfCopy, _System_LStrClr


/* DWS-native: procedure SetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; index: Integer; const value: String) */

void __stdcall
SetPlayerArmyValueIndByHandle(int plhandle,int armyindex,bool enemyarmy,int index,char *value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_18 = &LAB_00696fef;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (enemyarmy) {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
  }
  if ((pTVar1 != (TPlayer *)0x0) && (iVar2 != 0)) {
    _System_IntfCopy(&local_8,value);
    FUN_00865418(*(undefined4 *)(iVar2 + 0x9c),index,local_8);
  }
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_00696ff6;
  puStack_18 = (undefined1 *)0x696fee;
  _System_LStrClr(&local_8);
  return;
}


