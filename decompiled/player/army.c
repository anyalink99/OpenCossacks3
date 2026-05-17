// =============================================================== //
// Bucket: player/army
// Functions: 53
// =============================================================== //
//
// Table of contents:
//   GetPlayerArmyDirectPathToArmy                                @ 006972e8  body=70, callers=0
//   GetPlayerArmyDirectPathToEnemyArmy                           @ 00697a14  body=42, callers=0
//   GetPlayerArmyDirectionByHandle                               @ 00696b1c  body=83, callers=0
//   GetPlayerArmyDirectionToArmyByHandle                         @ 0069673c  body=286, callers=0
//   GetPlayerArmyDirectionToEnemyArmyByHandle                    @ 00697914  body=242, callers=0
//   GetPlayerArmyDirectionToGroupByHandle                        @ 00696868  body=356, callers=0
//   GetPlayerArmyDistAndDirToArmyByHandle                        @ 00697808  body=115, callers=0
//   GetPlayerArmyDistAndDirToEnemyArmyByHandle                   @ 00697b6c  body=90, callers=0
//   GetPlayerArmyDistToEnemyArmyByHandle                         @ 0069787c  body=99, callers=0
//   GetPlayerArmyDistanceByHandle                                @ 00696434  body=82, callers=0
//   GetPlayerArmyDistanceToPointByHandle                         @ 006985f0  body=57, callers=0
//   GetPlayerArmyFloatValueByHandle                              @ 00696e00  body=163, callers=0
//   GetPlayerArmyFloatValueIndByHandle                           @ 00697194  body=151, callers=0
//   GetPlayerArmyFrontCenterByHandle                             @ 006974e0  body=92, callers=0
//   GetPlayerArmyFrontCenterDirToArmyByHandle                    @ 0069753c  body=277, callers=0
//   GetPlayerArmyFrontCenterDirToEnemyArmyByHandle               @ 00697a78  body=229, callers=0
//   GetPlayerArmyFrontCenterDistToArmyByHandle                   @ 0069748c  body=82, callers=0
//   GetPlayerArmyFrontCenterDistToEnemyArmyByHandle              @ 00697a40  body=54, callers=0
//   GetPlayerArmyHeightByHandle                                  @ 00696aac  body=109, callers=0
//   GetPlayerArmyIndexOfNameByHandle                             @ 00696540  body=111, callers=0
//   GetPlayerArmyIntValueByHandle                                @ 00696cb0  body=152, callers=0
//   GetPlayerArmyIntValueIndByHandle                             @ 00697064  body=136, callers=0
//   GetPlayerArmyNameOfIndex                                     @ 006965c0  body=98, callers=0
//   GetPlayerArmyPositionByHandle                                @ 006969d0  body=105, callers=0
//   GetPlayerArmyRelativeQuarterByHandle                         @ 00696488  body=80, callers=0
//   GetPlayerArmyRelativeQuarterToEnemyArmyByHandle              @ 006978e0  body=52, callers=0
//   GetPlayerArmyRelativeQuarterToGroupByHandle                  @ 006964d8  body=102, callers=0
//   GetPlayerArmyStackCountByHandle                              @ 00699e7c  body=77, callers=0
//   GetPlayerArmyStackKeyValueByHandle                           @ 00699ecc  body=179, callers=0
//   GetPlayerArmyStretchPosByHandle                              @ 00697c34  body=106, callers=0
//   GetPlayerArmyStretchPosDistAndDirToArmy                      @ 00697ca0  body=82, callers=0
//   GetPlayerArmyStretchPosDistAndDirToEnemyArmy                 @ 00697cf4  body=90, callers=0
//   GetPlayerArmyTagByHandle                                     @ 00699e18  body=100, callers=0
//   GetPlayerArmyValueByHandle                                   @ 00696b70  body=139, callers=0
//   GetPlayerArmyValueIndByHandle                                @ 00697000  body=98, callers=0
//   GetPlayerArmyValueIndExistedByHandle                         @ 00698764  body=83, callers=0
//   GetPlayerArmyValueKeyExistedByHandle                         @ 006987b8  body=83, callers=0
//   GetPlayerArmyWidthByHandle                                   @ 00696a3c  body=109, callers=0
//   PlayerArmyCheckLinePointToPoint                              @ 00697e88  body=130, callers=0
//   PlayerArmyCheckLineToEnemyArmy                               @ 00697d6c  body=159, callers=0
//   PlayerArmyCheckLineToPoint                                   @ 00697e0c  body=124, callers=0
//   PlayerArmyGroupSideLeftRight                                 @ 00698060  body=207, callers=0
//   PlayerArmySetNameByHandle                                    @ 00697788  body=114, callers=0
//   PlayerArmyTestLineToEnemyArmy                                @ 00697f0c  body=183, callers=0
//   PlayerArmyTestLineToPoint                                    @ 00697fc4  body=154, callers=0
//   SetPlayerArmyFloatValueByHandle                              @ 00696eb8  body=165, callers=0
//   SetPlayerArmyFloatValueIndByHandle                           @ 00697240  body=150, callers=0
//   SetPlayerArmyIntValueByHandle                                @ 00696d5c  body=149, callers=0
//   SetPlayerArmyIntValueIndByHandle                             @ 006970fc  body=134, callers=0
//   SetPlayerArmyStretchPosByHandle                              @ 00697bc8  body=107, callers=0
//   SetPlayerArmyTagByHandle                                     @ 00699d98  body=113, callers=0
//   SetPlayerArmyValueByHandle                                   @ 00696c0c  body=147, callers=0
//   SetPlayerArmyValueIndByHandle                                @ 00696f6c  body=131, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006972e8
// name:      GetPlayerArmyDirectPathToArmy
// signature: DWS-native: function GetPlayerArmyDirectPathToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Boolean
// body_size: 70
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078d494, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyDirectPathToArmy(plhandle: Integer; armyindex: Integer;
   toplhandle: Integer; toarmyindex: Integer): Boolean */

bool __stdcall
GetPlayerArmyDirectPathToArmy(int plhandle,int armyindex,int toplhandle,int toarmyindex)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  uVar2 = GetDMScriptRoot();
  iVar4 = FUN_00706180(uVar2,toplhandle);
  if ((iVar3 == 0) || (iVar4 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0078d494(*(undefined4 *)(iVar3 + 0x68),armyindex,iVar4,toarmyindex);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00697a14
// name:      GetPlayerArmyDirectPathToEnemyArmy
// signature: DWS-native: function GetPlayerArmyDirectPathToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Boolean
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078d52c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyDirectPathToEnemyArmy(plhandle: Integer; armyindex: Integer;
   enemyarmyindex: Integer): Boolean */

bool __stdcall GetPlayerArmyDirectPathToEnemyArmy(int plhandle,int armyindex,int enemyarmyindex)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0078d52c(*(undefined4 *)(iVar3 + 0x68),armyindex,enemyarmyindex);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00696b1c
// name:      GetPlayerArmyDirectionByHandle
// signature: DWS-native: procedure GetPlayerArmyDirectionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var dirx: Float; var diry: Float)
// body_size: 83
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078a03c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPlayerArmyDirectionByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; var dirx: Float; var diry: Float) */

void __stdcall
GetPlayerArmyDirectionByHandle(int plhandle,int armyindex,bool enemyarmy,float *dirx,float *diry)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  *dirx = 0.0;
  *diry = 0.0;
  if (iVar2 != 0) {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    }
    if (iVar2 != 0) {
      *dirx = *(float *)(iVar2 + 0x6c);
      *diry = *(float *)(iVar2 + 0x74);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0069673c
// name:      GetPlayerArmyDirectionToArmyByHandle
// signature: DWS-native: procedure GetPlayerArmyDirectionToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)
// body_size: 286
// callers (0): (none)
// callees (9): FUN_004a2504, FUN_004a31fc, FUN_004a328c, FUN_004a6520, FUN_0050dbf0, FUN_00706180, FUN_00789cdc, FUN_0078a03c, ... +1 more
// ====================================================================== //


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: procedure GetPlayerArmyDirectionToArmyByHandle(plhandle: Integer; armyindex: Integer;
   toplhandle: Integer; toarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float) */

void __stdcall
GetPlayerArmyDirectionToArmyByHandle
          (int plhandle,int armyindex,int toplhandle,int toarmyindex,float *dirx,float *diry,
          float *angle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float10 in_ST0;
  float10 in_ST2;
  undefined1 local_2c [12];
  undefined1 local_20 [12];
  float local_14;
  undefined4 local_10;
  float local_c;
  int local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  local_8 = armyindex;
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar1,toplhandle);
  *dirx = 0.0;
  *diry = 1.0;
  *angle = 0.0;
  if ((iVar2 != 0) && (iVar3 != 0)) {
    iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),local_8);
    iVar3 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),toarmyindex);
    if ((iVar2 != 0) && (iVar3 != 0)) {
      FUN_00789cdc(iVar2,local_20);
      FUN_00789cdc(iVar3,local_2c);
      FUN_004a2504(local_2c,local_20,&local_14);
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


// ====================================================================== //
// addr:      00697914
// name:      GetPlayerArmyDirectionToEnemyArmyByHandle
// signature: DWS-native: procedure GetPlayerArmyDirectionToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)
// body_size: 242
// callers (0): (none)
// callees (9): FUN_004a2504, FUN_004a31fc, FUN_004a328c, FUN_004a6520, FUN_0050dbf0, FUN_00706180, FUN_00789cdc, FUN_0078a03c, ... +1 more
// ====================================================================== //


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: procedure GetPlayerArmyDirectionToEnemyArmyByHandle(plhandle: Integer; armyindex:
   Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float) */

void __stdcall
GetPlayerArmyDirectionToEnemyArmyByHandle
          (int plhandle,int armyindex,int enemyarmyindex,float *dirx,float *diry,float *angle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float10 in_ST0;
  float10 in_ST2;
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  float local_10;
  undefined4 local_c;
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  *dirx = 0.0;
  *diry = 1.0;
  *angle = 0.0;
  if (iVar2 != 0) {
    iVar3 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),enemyarmyindex);
    if ((iVar3 != 0) && (iVar2 != 0)) {
      FUN_00789cdc(iVar3,local_1c);
      FUN_00789cdc(iVar2,local_28);
      FUN_004a2504(local_28,local_1c,&local_10);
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


// ====================================================================== //
// addr:      00696868
// name:      GetPlayerArmyDirectionToGroupByHandle
// signature: DWS-native: procedure GetPlayerArmyDirectionToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; enemyarmy: Boolean; var dirx: Float; var diry: Float; var angle: Float)
// body_size: 356
// callers (0): (none)
// callees (13): FUN_004a23f8, FUN_004a2504, FUN_004a328c, FUN_004a35d4, FUN_004a6520, FUN_0050dbf0, FUN_007060d8, FUN_00706180, ... +5 more
// ====================================================================== //


/* DWS-native: procedure GetPlayerArmyDirectionToGroupByHandle(plhandle: Integer; armyindex:
   Integer; togrhandle: Integer; enemyarmy: Boolean; var dirx: Float; var diry: Float; var angle:
   Float) */

void __stdcall
GetPlayerArmyDirectionToGroupByHandle
          (int plhandle,int armyindex,int togrhandle,bool enemyarmy,float *dirx,float *diry,
          float *angle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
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
  int local_c;
  int local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  uVar1 = GetDMScriptRoot();
  local_c = FUN_007060d8(uVar1,togrhandle);
  *dirx = 0.0;
  *diry = 0.0;
  *angle = 0.0;
  if ((iVar2 != 0) && (local_c != 0)) {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    }
    if (iVar2 != 0) {
      FUN_007b3c28(local_c);
      local_18 = *(undefined4 *)PTR_DAT_008fc308;
      local_14 = *(undefined4 *)(PTR_DAT_008fc308 + 4);
      local_10 = *(undefined4 *)(PTR_DAT_008fc308 + 8);
      iVar3 = *(int *)(*(int *)(iVar2 + 8) + 0xc);
      if (-1 < iVar3 + -1) {
        local_8 = 0;
        do {
          uVar1 = FUN_0089df30(*(undefined4 *)(iVar2 + 8),local_8);
          FUN_007b3c28(uVar1);
          FUN_007b40c4(uVar1,local_3c);
          FUN_004a23f8(&local_18,local_3c);
          local_8 = local_8 + 1;
          iVar3 = iVar3 + -1;
        } while (iVar3 != 0);
      }
      if (0 < *(int *)(*(int *)(iVar2 + 8) + 0xc)) {
        FUN_004a35d4(&local_18);
      }
      local_24 = *(undefined4 *)(local_c + 0x48);
      local_20 = *(undefined4 *)(local_c + 0x4c);
      local_1c = *(undefined4 *)(local_c + 0x50);
      FUN_004a2504(&local_24,&local_18,local_30);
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


// ====================================================================== //
// addr:      00697808
// name:      GetPlayerArmyDistAndDirToArmyByHandle
// signature: DWS-native: procedure GetPlayerArmyDistAndDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)
// body_size: 115
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078c694, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPlayerArmyDistAndDirToArmyByHandle(plhandle: Integer; armyindex:
   Integer; toplhandle: Integer; toarmyindex: Integer; var dist: Float; var dirx: Float; var diry:
   Float) */

void __stdcall
GetPlayerArmyDistAndDirToArmyByHandle
          (int plhandle,int armyindex,int toplhandle,int toarmyindex,float *dist,float *dirx,
          float *diry)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float local_10 [2];
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar1,toplhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    *dist = 0.0;
    *dirx = 1.0;
    *diry = 0.0;
  }
  else {
    FUN_0078c694(*(undefined4 *)(iVar2 + 0x68),armyindex,iVar3,local_10,dist,toarmyindex);
    *dirx = local_10[0];
    *diry = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      00697b6c
// name:      GetPlayerArmyDistAndDirToEnemyArmyByHandle
// signature: DWS-native: procedure GetPlayerArmyDistAndDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)
// body_size: 90
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078c888, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPlayerArmyDistAndDirToEnemyArmyByHandle(plhandle: Integer; armyindex:
   Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float) */

void __stdcall
GetPlayerArmyDistAndDirToEnemyArmyByHandle
          (int plhandle,int armyindex,int enemyarmyindex,float *dist,float *dirx,float *diry)

{
  undefined4 uVar1;
  int iVar2;
  float local_10 [2];
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    *dist = 0.0;
    *dirx = 1.0;
    *diry = 0.0;
  }
  else {
    FUN_0078c888(*(undefined4 *)(iVar2 + 0x68),armyindex,enemyarmyindex,local_10,dist);
    *dirx = local_10[0];
    *diry = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      0069787c
// name:      GetPlayerArmyDistToEnemyArmyByHandle
// signature: DWS-native: function GetPlayerArmyDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Float
// body_size: 99
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078a03c, FUN_0078c60c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmyindex: Integer): Float */

float __stdcall GetPlayerArmyDistToEnemyArmyByHandle(int plhandle,int armyindex,int enemyarmyindex)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  float fVar5;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    fVar5 = 0.0;
  }
  else {
    iVar3 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),enemyarmyindex);
    if ((iVar3 == 0) || (iVar4 == 0)) {
      fVar5 = 0.0;
    }
    else {
      fVar5 = (float)FUN_0078c60c(*(undefined4 *)(iVar2 + 0x68),armyindex,enemyarmyindex);
    }
  }
  return fVar5;
}


// ====================================================================== //
// addr:      00696434
// name:      GetPlayerArmyDistanceByHandle
// signature: DWS-native: function GetPlayerArmyDistanceByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Float
// body_size: 82
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078c578, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyDistanceByHandle(plhandle: Integer; armyindex: Integer;
   toplhandle: Integer; toarmyindex: Integer): Float */

float __stdcall
GetPlayerArmyDistanceByHandle(int plhandle,int armyindex,int toplhandle,int toarmyindex)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float fVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar1,toplhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    fVar4 = 0.0;
  }
  else {
    fVar4 = (float)FUN_0078c578(*(undefined4 *)(iVar2 + 0x68),armyindex,iVar3,toarmyindex);
  }
  return fVar4;
}


// ====================================================================== //
// addr:      006985f0
// name:      GetPlayerArmyDistanceToPointByHandle
// signature: DWS-native: function GetPlayerArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Float): Float
// body_size: 57
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078c510, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer;
   px, pz: Float): Float */

float __stdcall GetPlayerArmyDistanceToPointByHandle(int plhandle,int armyindex,float px,float pz)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_0078c510(*(undefined4 *)(iVar2 + 0x68),armyindex);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00696e00
// name:      GetPlayerArmyFloatValueByHandle
// signature: DWS-native: function GetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): Float
// body_size: 163
// callers (0): (none)
// callees (7): FUN_00405424, FUN_00405498, FUN_00706180, FUN_0078a03c, FUN_008653e4, FUN_0089a5d4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; const name: String): Float */

float __stdcall
GetPlayerArmyFloatValueByHandle(int plhandle,int armyindex,bool enemyarmy,char *name)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  float fVar5;
  undefined4 *in_FS_OFFSET;
  float10 in_ST0;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  undefined4 local_10;
  undefined4 local_c;
  float local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0.0;
  local_c = 0;
  local_10 = 0;
  puStack_20 = &LAB_00696ea3;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (enemyarmy) {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x6c),armyindex);
  }
  else {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),armyindex);
  }
  if ((iVar3 == 0) || (iVar4 == 0)) {
    local_8 = 0.0;
  }
  else {
    FUN_00405498(&local_c,name);
    FUN_008653e4(*(undefined4 *)(iVar4 + 0x9c),local_c,&local_10,0,0,0);
    FUN_0089a5d4(local_10);
    local_8 = (float)in_ST0;
  }
  puVar1 = puStack_1c;
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_00696eaa;
  puStack_20 = (undefined1 *)0x696ea2;
  fVar5 = (float)FUN_00405424(&local_10,2,puVar1);
  return fVar5;
}


// ====================================================================== //
// addr:      00697194
// name:      GetPlayerArmyFloatValueIndByHandle
// signature: DWS-native: function GetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Float
// body_size: 151
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00706180, FUN_0078a03c, FUN_008653ac, FUN_0089a5d4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; index: Integer): Float */

float __stdcall
GetPlayerArmyFloatValueIndByHandle(int plhandle,int armyindex,bool enemyarmy,int index)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  float fVar5;
  undefined4 *in_FS_OFFSET;
  float10 in_ST0;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_c;
  float local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_c = 0;
  puStack_1c = &LAB_0069722b;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (enemyarmy) {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x6c),armyindex);
  }
  else {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),armyindex);
  }
  if ((iVar3 == 0) || (iVar4 == 0)) {
    local_8 = 0.0;
  }
  else {
    FUN_008653ac(*(undefined4 *)(iVar4 + 0x9c),index,&local_c,0,0,0);
    FUN_0089a5d4(local_c);
    local_8 = (float)in_ST0;
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00697232;
  puStack_1c = (undefined1 *)0x69722a;
  fVar5 = (float)FUN_00405400(&local_c,uStack_20,puVar1);
  return fVar5;
}


// ====================================================================== //
// addr:      006974e0
// name:      GetPlayerArmyFrontCenterByHandle
// signature: DWS-native: procedure GetPlayerArmyFrontCenterByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posz: Float)
// body_size: 92
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078a03c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPlayerArmyFrontCenterByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; var posx: Float; var posz: Float) */

void __stdcall
GetPlayerArmyFrontCenterByHandle(int plhandle,int armyindex,bool enemyarmy,float *posx,float *posz)

{
  undefined4 uVar1;
  int iVar2;
  
  *posx = 0.0;
  *posz = 0.0;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    }
    if (iVar2 != 0) {
      *posx = *(float *)(iVar2 + 0x84);
      *posz = *(float *)(iVar2 + 0x8c);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0069753c
// name:      GetPlayerArmyFrontCenterDirToArmyByHandle
// signature: DWS-native: procedure GetPlayerArmyFrontCenterDirToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)
// body_size: 277
// callers (0): (none)
// callees (9): FUN_004a2504, FUN_004a31fc, FUN_004a328c, FUN_004a6520, FUN_0050dbf0, FUN_00706180, FUN_00789cdc, FUN_0078a03c, ... +1 more
// ====================================================================== //


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: procedure GetPlayerArmyFrontCenterDirToArmyByHandle(plhandle: Integer; armyindex:
   Integer; toplhandle: Integer; toarmyindex: Integer; var dirx: Float; var diry: Float; var angle:
   Float) */

void __stdcall
GetPlayerArmyFrontCenterDirToArmyByHandle
          (int plhandle,int armyindex,int toplhandle,int toarmyindex,float *dirx,float *diry,
          float *angle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float10 in_ST0;
  float10 in_ST2;
  undefined1 local_20 [12];
  float local_14;
  undefined4 local_10;
  float local_c;
  int local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  local_8 = armyindex;
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar1,toplhandle);
  *dirx = 0.0;
  *diry = 1.0;
  *angle = 0.0;
  if ((iVar2 != 0) && (iVar3 != 0)) {
    iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),local_8);
    iVar3 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),toarmyindex);
    if ((iVar2 != 0) && (iVar3 != 0)) {
      FUN_00789cdc(iVar3,local_20);
      FUN_004a2504(iVar2 + 0x84,local_20,&local_14);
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


// ====================================================================== //
// addr:      00697a78
// name:      GetPlayerArmyFrontCenterDirToEnemyArmyByHandle
// signature: DWS-native: procedure GetPlayerArmyFrontCenterDirToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)
// body_size: 229
// callers (0): (none)
// callees (9): FUN_004a2504, FUN_004a31fc, FUN_004a328c, FUN_004a6520, FUN_0050dbf0, FUN_00706180, FUN_00789cdc, FUN_0078a03c, ... +1 more
// ====================================================================== //


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: procedure GetPlayerArmyFrontCenterDirToEnemyArmyByHandle(plhandle: Integer;
   armyindex: Integer; enemyarmyindex: Integer; var dirx: Float; var diry: Float; var angle: Float)
    */

void __stdcall
GetPlayerArmyFrontCenterDirToEnemyArmyByHandle
          (int plhandle,int armyindex,int enemyarmyindex,float *dirx,float *diry,float *angle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float10 in_ST0;
  float10 in_ST2;
  undefined1 local_1c [12];
  float local_10;
  undefined4 local_c;
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  *dirx = 0.0;
  *diry = 1.0;
  *angle = 0.0;
  if (iVar2 != 0) {
    iVar3 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),enemyarmyindex);
    if ((iVar3 != 0) && (iVar2 != 0)) {
      FUN_00789cdc(iVar2,local_1c);
      FUN_004a2504(iVar3 + 0x84,local_1c,&local_10);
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


// ====================================================================== //
// addr:      0069748c
// name:      GetPlayerArmyFrontCenterDistToArmyByHandle
// signature: DWS-native: function GetPlayerArmyFrontCenterDistToArmyByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer): Float
// body_size: 82
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078ce5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyFrontCenterDistToArmyByHandle(plhandle: Integer; armyindex:
   Integer; toplhandle: Integer; toarmyindex: Integer): Float */

float __stdcall
GetPlayerArmyFrontCenterDistToArmyByHandle
          (int plhandle,int armyindex,int toplhandle,int toarmyindex)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float fVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar1,toplhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    fVar4 = 0.0;
  }
  else {
    fVar4 = (float)FUN_0078ce5c(*(undefined4 *)(iVar2 + 0x68),armyindex,iVar3,toarmyindex);
  }
  return fVar4;
}


// ====================================================================== //
// addr:      00697a40
// name:      GetPlayerArmyFrontCenterDistToEnemyArmyByHandle
// signature: DWS-native: function GetPlayerArmyFrontCenterDistToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): Float
// body_size: 54
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078ced4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyFrontCenterDistToEnemyArmyByHandle(plhandle: Integer;
   armyindex: Integer; enemyarmyindex: Integer): Float */

float __stdcall
GetPlayerArmyFrontCenterDistToEnemyArmyByHandle(int plhandle,int armyindex,int enemyarmyindex)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_0078ced4(*(undefined4 *)(iVar2 + 0x68),armyindex,enemyarmyindex);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00696aac
// name:      GetPlayerArmyHeightByHandle
// signature: DWS-native: function GetPlayerArmyHeightByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Float
// body_size: 109
// callers (0): (none)
// callees (5): FUN_004a2504, FUN_004a31fc, FUN_00706180, FUN_0078a03c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyHeightByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean): Float */

float __stdcall GetPlayerArmyHeightByHandle(int plhandle,int armyindex,bool enemyarmy)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  undefined1 local_14 [16];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    }
    if (iVar2 == 0) {
      fVar3 = 0.0;
    }
    else {
      FUN_004a2504(iVar2 + 0x18,iVar2 + 0x24,local_14);
      fVar3 = (float)FUN_004a31fc(local_14);
    }
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00696540
// name:      GetPlayerArmyIndexOfNameByHandle
// signature: DWS-native: function GetPlayerArmyIndexOfNameByHandle(plhandle: Integer; const name: String; enemyarmy: Boolean): Integer
// body_size: 111
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405498, FUN_00706180, FUN_0078a37c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyIndexOfNameByHandle(plhandle: Integer; const name: String;
   enemyarmy: Boolean): Integer */

int __stdcall GetPlayerArmyIndexOfNameByHandle(int plhandle,char *name,bool enemyarmy)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_006965af;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  FUN_00405498(&local_8,name);
  if (iVar3 != 0) {
    if (enemyarmy) {
      FUN_0078a37c(*(undefined4 *)(iVar3 + 0x6c),local_8);
    }
    else {
      FUN_0078a37c(*(undefined4 *)(iVar3 + 0x68),local_8);
    }
  }
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006965b6;
  puStack_14 = (undefined1 *)0x6965ae;
  iVar3 = FUN_00405400(&local_8,uStack_18,puVar1);
  return iVar3;
}


// ====================================================================== //
// addr:      00696cb0
// name:      GetPlayerArmyIntValueByHandle
// signature: DWS-native: function GetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): Integer
// body_size: 152
// callers (0): (none)
// callees (7): FUN_00405424, FUN_00405498, FUN_0040c9b4, FUN_00706180, FUN_0078a03c, FUN_008653e4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; const name: String): Integer */

int __stdcall GetPlayerArmyIntValueByHandle(int plhandle,int armyindex,bool enemyarmy,char *name)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_1c = &LAB_00696d48;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (enemyarmy) {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x6c),armyindex);
  }
  else {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),armyindex);
  }
  if ((iVar3 != 0) && (iVar4 != 0)) {
    FUN_00405498(&local_8,name);
    FUN_008653e4(*(undefined4 *)(iVar4 + 0x9c),local_8,&local_c);
    FUN_0040c9b4(local_c,0);
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00696d4f;
  puStack_1c = (undefined1 *)0x696d47;
  iVar3 = FUN_00405424(&local_c,2,puVar1);
  return iVar3;
}


// ====================================================================== //
// addr:      00697064
// name:      GetPlayerArmyIntValueIndByHandle
// signature: DWS-native: function GetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Integer
// body_size: 136
// callers (0): (none)
// callees (6): FUN_00405400, FUN_0040c9b4, FUN_00706180, FUN_0078a03c, FUN_008653ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; index: Integer): Integer */

int __stdcall GetPlayerArmyIntValueIndByHandle(int plhandle,int armyindex,bool enemyarmy,int index)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  puStack_18 = &LAB_006970ec;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (enemyarmy) {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x6c),armyindex);
  }
  else {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),armyindex);
  }
  if ((iVar3 != 0) && (iVar4 != 0)) {
    FUN_008653ac(*(undefined4 *)(iVar4 + 0x9c),index,&local_8);
    FUN_0040c9b4(local_8,0);
  }
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006970f3;
  puStack_18 = (undefined1 *)0x6970eb;
  iVar3 = FUN_00405400(&local_8,uStack_1c,puVar1);
  return iVar3;
}


// ====================================================================== //
// addr:      006965c0
// name:      GetPlayerArmyNameOfIndex
// signature: DWS-native: function GetPlayerArmyNameOfIndex(plhandle, armyindex: Integer; enemyarmy: Boolean): String
// body_size: 98
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00706180, FUN_0078a03c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyNameOfIndex(plhandle, armyindex: Integer; enemyarmy: Boolean):
   String */

char * __stdcall GetPlayerArmyNameOfIndex(int plhandle,int armyindex,bool enemyarmy)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined3 in_stack_0000000d;
  char in_stack_00000010;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,armyindex);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(plhandle);
  }
  else {
    if (in_stack_00000010 == '\0') {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),_enemyarmy);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),_enemyarmy);
    }
    if (iVar2 == 0) {
      pcVar3 = (char *)FUN_00405400(plhandle);
    }
    else {
      pcVar3 = (char *)FUN_00405454(plhandle,*(undefined4 *)(iVar2 + 4));
    }
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006969d0
// name:      GetPlayerArmyPositionByHandle
// signature: DWS-native: procedure GetPlayerArmyPositionByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posy: Float)
// body_size: 105
// callers (0): (none)
// callees (4): FUN_00706180, FUN_00789cdc, FUN_0078a03c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPlayerArmyPositionByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; var posx: Float; var posy: Float) */

void __stdcall
GetPlayerArmyPositionByHandle(int plhandle,int armyindex,bool enemyarmy,float *posx,float *posy)

{
  undefined4 uVar1;
  int iVar2;
  float local_10 [2];
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  *posx = 0.0;
  *posy = 0.0;
  if (iVar2 != 0) {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    }
    if (iVar2 != 0) {
      FUN_00789cdc(iVar2,local_10);
      *posx = local_10[0];
      *posy = local_8;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00696488
// name:      GetPlayerArmyRelativeQuarterByHandle
// signature: DWS-native: function GetPlayerArmyRelativeQuarterByHandle(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; fov: Float): Integer
// body_size: 80
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078cf48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyRelativeQuarterByHandle(plhandle: Integer; armyindex: Integer;
   toplhandle: Integer; toarmyindex: Integer; fov: Float): Integer */

int __stdcall
GetPlayerArmyRelativeQuarterByHandle
          (int plhandle,int armyindex,int toplhandle,int toarmyindex,float fov)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar1,toplhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    uVar4 = 0;
  }
  else {
    uVar4 = FUN_0078cf48(*(undefined4 *)(iVar2 + 0x68),iVar3,armyindex,fov,toarmyindex);
    uVar4 = uVar4 & 0x7f;
  }
  return uVar4;
}


// ====================================================================== //
// addr:      006978e0
// name:      GetPlayerArmyRelativeQuarterToEnemyArmyByHandle
// signature: DWS-native: function GetPlayerArmyRelativeQuarterToEnemyArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; fov: Float): Integer
// body_size: 52
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078d2a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyRelativeQuarterToEnemyArmyByHandle(plhandle: Integer;
   armyindex: Integer; enemyarmyindex: Integer; fov: Float): Integer */

int __stdcall
GetPlayerArmyRelativeQuarterToEnemyArmyByHandle
          (int plhandle,int armyindex,int enemyarmyindex,float fov)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_0078d2a4(*(undefined4 *)(iVar2 + 0x68),armyindex,enemyarmyindex,fov);
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


// ====================================================================== //
// addr:      006964d8
// name:      GetPlayerArmyRelativeQuarterToGroupByHandle
// signature: DWS-native: function GetPlayerArmyRelativeQuarterToGroupByHandle(plhandle: Integer; armyindex: Integer; togrhandle: Integer; fov: Float; enemyarmy: Boolean): Integer
// body_size: 102
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_00706180, FUN_0078d138, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyRelativeQuarterToGroupByHandle(plhandle: Integer; armyindex:
   Integer; togrhandle: Integer; fov: Float; enemyarmy: Boolean): Integer */

int __stdcall
GetPlayerArmyRelativeQuarterToGroupByHandle
          (int plhandle,int armyindex,int togrhandle,float fov,bool enemyarmy)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,togrhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    uVar4 = 0;
  }
  else if (enemyarmy) {
    uVar4 = FUN_0078d138(*(undefined4 *)(iVar2 + 0x6c),armyindex,iVar3,fov);
    uVar4 = uVar4 & 0x7f;
  }
  else {
    uVar4 = FUN_0078d138(*(undefined4 *)(iVar2 + 0x68),armyindex,iVar3,fov);
    uVar4 = uVar4 & 0x7f;
  }
  return uVar4;
}


// ====================================================================== //
// addr:      00699e7c
// name:      GetPlayerArmyStackCountByHandle
// signature: DWS-native: function GetPlayerArmyStackCountByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer
// body_size: 77
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078a03c, FUN_00865328, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyStackCountByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean): Integer */

int __stdcall GetPlayerArmyStackCountByHandle(int plhandle,int armyindex,bool enemyarmy)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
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


// ====================================================================== //
// addr:      00699ecc
// name:      GetPlayerArmyStackKeyValueByHandle
// signature: DWS-native: procedure GetPlayerArmyStackKeyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; stackindex: Integer; var key: String; var value: String)
// body_size: 179
// callers (0): (none)
// callees (8): FUN_00405424, FUN_00405454, FUN_00706180, FUN_0078a03c, FUN_00865374, FUN_008653ac, FUN_00866100, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPlayerArmyStackKeyValueByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; stackindex: Integer; var key: String; var value: String) */

void __stdcall
GetPlayerArmyStackKeyValueByHandle
          (int plhandle,int armyindex,bool enemyarmy,int stackindex,char **key,char **value)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_1c = &LAB_00699f7f;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706180(uVar3,plhandle);
  if (iVar4 != 0) {
    if (enemyarmy) {
      iVar4 = FUN_0078a03c(*(undefined4 *)(iVar4 + 0x6c),armyindex);
    }
    else {
      iVar4 = FUN_0078a03c(*(undefined4 *)(iVar4 + 0x68),armyindex);
    }
    if (iVar4 != 0) {
      cVar2 = FUN_00866100(*(undefined4 *)(iVar4 + 0x9c),stackindex);
      if (cVar2 != '\0') {
        FUN_00865374(*(undefined4 *)(iVar4 + 0x9c),stackindex,&local_8);
        FUN_00405454(key,local_8);
        FUN_008653ac(*(undefined4 *)(iVar4 + 0x9c),stackindex,&local_c);
        FUN_00405454(value,local_c);
      }
    }
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00699f86;
  puStack_1c = (undefined1 *)0x699f7e;
  FUN_00405424(&local_c,2,puVar1);
  return;
}


// ====================================================================== //
// addr:      00697c34
// name:      GetPlayerArmyStretchPosByHandle
// signature: DWS-native: procedure GetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; var posx: Float; var posz: Float)
// body_size: 106
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078a03c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; var posx: Float; var posz: Float) */

void __stdcall
GetPlayerArmyStretchPosByHandle(int plhandle,int armyindex,bool enemyarmy,float *posx,float *posz)

{
  float fVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 != 0) {
    if (enemyarmy) {
      iVar3 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x6c),armyindex);
    }
    else {
      iVar3 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),armyindex);
    }
    if (iVar3 != 0) {
      fVar1 = *(float *)(iVar3 + 0x98);
      *posx = *(float *)(iVar3 + 0x90);
      *posz = fVar1;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00697ca0
// name:      GetPlayerArmyStretchPosDistAndDirToArmy
// signature: DWS-native: procedure GetPlayerArmyStretchPosDistAndDirToArmy(plhandle: Integer; armyindex: Integer; toplhandle: Integer; toarmyindex: Integer; dist: Float; dirx: Float; diry: Float)
// body_size: 82
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078ca78, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPlayerArmyStretchPosDistAndDirToArmy(plhandle: Integer; armyindex:
   Integer; toplhandle: Integer; toarmyindex: Integer; dist: Float; dirx: Float; diry: Float) */

void __stdcall
GetPlayerArmyStretchPosDistAndDirToArmy
          (int plhandle,int armyindex,int toplhandle,int toarmyindex,float dist,float dirx,
          float diry)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar1,toplhandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_0078ca78(*(undefined4 *)(iVar2 + 0x68),armyindex,iVar3,local_10,&dist,toarmyindex);
  }
  return;
}


// ====================================================================== //
// addr:      00697cf4
// name:      GetPlayerArmyStretchPosDistAndDirToEnemyArmy
// signature: DWS-native: procedure GetPlayerArmyStretchPosDistAndDirToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float)
// body_size: 90
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078cc6c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPlayerArmyStretchPosDistAndDirToEnemyArmy(plhandle: Integer; armyindex:
   Integer; enemyarmyindex: Integer; var dist: Float; var dirx: Float; var diry: Float) */

void __stdcall
GetPlayerArmyStretchPosDistAndDirToEnemyArmy
          (int plhandle,int armyindex,int enemyarmyindex,float *dist,float *dirx,float *diry)

{
  undefined4 uVar1;
  int iVar2;
  float local_10 [2];
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    *dist = 0.0;
    *dirx = 1.0;
    *diry = 0.0;
  }
  else {
    FUN_0078cc6c(*(undefined4 *)(iVar2 + 0x68),armyindex,enemyarmyindex,local_10,dist);
    *dirx = local_10[0];
    *diry = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      00699e18
// name:      GetPlayerArmyTagByHandle
// signature: DWS-native: function GetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): String
// body_size: 100
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00706180, FUN_0078a03c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy:
   Boolean): String */

char * __stdcall GetPlayerArmyTagByHandle(int plhandle,int armyindex,bool enemyarmy)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined3 in_stack_0000000d;
  char in_stack_00000010;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,armyindex);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(plhandle);
  }
  else {
    if (in_stack_00000010 == '\0') {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),_enemyarmy);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),_enemyarmy);
    }
    if (iVar2 == 0) {
      pcVar3 = (char *)FUN_00405400(plhandle);
    }
    else {
      pcVar3 = (char *)FUN_00405454(plhandle,*(undefined4 *)(iVar2 + 0xa4));
    }
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00696b70
// name:      GetPlayerArmyValueByHandle
// signature: DWS-native: function GetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String): String
// body_size: 139
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00405498, FUN_00706180, FUN_0078a03c, FUN_008653e4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy:
   Boolean; const name: String): String */

char * __stdcall GetPlayerArmyValueByHandle(int plhandle,int armyindex,bool enemyarmy,char *name)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  char *pcVar5;
  undefined4 *in_FS_OFFSET;
  undefined3 in_stack_0000000d;
  undefined4 in_stack_00000014;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  puStack_18 = &LAB_00696bfb;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,armyindex);
  if ((char)name == '\0') {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),_enemyarmy);
  }
  else {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x6c),_enemyarmy);
  }
  if ((iVar3 == 0) || (iVar4 == 0)) {
    FUN_00405400(plhandle);
  }
  else {
    FUN_00405498(&local_8,in_stack_00000014);
    FUN_008653e4(*(undefined4 *)(iVar4 + 0x9c),local_8,plhandle);
  }
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_00696c02;
  puStack_18 = (undefined1 *)0x696bfa;
  pcVar5 = (char *)FUN_00405400(&local_8,uStack_1c,puVar1);
  return pcVar5;
}


// ====================================================================== //
// addr:      00697000
// name:      GetPlayerArmyValueIndByHandle
// signature: DWS-native: function GetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): String
// body_size: 98
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00706180, FUN_0078a03c, FUN_008653ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; index: Integer): String */

char * __stdcall GetPlayerArmyValueIndByHandle(int plhandle,int armyindex,bool enemyarmy,int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  char *pcVar4;
  undefined3 in_stack_0000000d;
  undefined4 in_stack_00000014;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,armyindex);
  if ((char)index == '\0') {
    iVar3 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),_enemyarmy);
  }
  else {
    iVar3 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),_enemyarmy);
  }
  if ((iVar2 == 0) || (iVar3 == 0)) {
    pcVar4 = (char *)FUN_00405400(plhandle);
  }
  else {
    pcVar4 = (char *)FUN_008653ac(*(undefined4 *)(iVar3 + 0x9c),in_stack_00000014,plhandle);
  }
  return pcVar4;
}


// ====================================================================== //
// addr:      00698764
// name:      GetPlayerArmyValueIndExistedByHandle
// signature: DWS-native: function GetPlayerArmyValueIndExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer): Boolean
// body_size: 83
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078a03c, FUN_00866100, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyValueIndExistedByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; index: Integer): Boolean */

bool __stdcall
GetPlayerArmyValueIndExistedByHandle(int plhandle,int armyindex,bool enemyarmy,int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (enemyarmy) {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x6c),armyindex);
  }
  else {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),armyindex);
  }
  if ((iVar3 == 0) || (iVar4 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_00866100(*(undefined4 *)(iVar4 + 0x9c),index);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006987b8
// name:      GetPlayerArmyValueKeyExistedByHandle
// signature: DWS-native: function GetPlayerArmyValueKeyExistedByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const key: String): Boolean
// body_size: 83
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078a03c, FUN_008660e8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyValueKeyExistedByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; const key: String): Boolean */

bool __stdcall
GetPlayerArmyValueKeyExistedByHandle(int plhandle,int armyindex,bool enemyarmy,char *key)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (enemyarmy) {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x6c),armyindex);
  }
  else {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),armyindex);
  }
  if ((iVar3 == 0) || (iVar4 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_008660e8(*(undefined4 *)(iVar4 + 0x9c),key);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00696a3c
// name:      GetPlayerArmyWidthByHandle
// signature: DWS-native: function GetPlayerArmyWidthByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Float
// body_size: 109
// callers (0): (none)
// callees (5): FUN_004a2504, FUN_004a31fc, FUN_00706180, FUN_0078a03c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmyWidthByHandle(plhandle: Integer; armyindex: Integer; enemyarmy:
   Boolean): Float */

float __stdcall GetPlayerArmyWidthByHandle(int plhandle,int armyindex,bool enemyarmy)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  undefined1 local_14 [16];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    }
    if (iVar2 == 0) {
      fVar3 = 0.0;
    }
    else {
      FUN_004a2504(iVar2 + 0xc,iVar2 + 0x18,local_14);
      fVar3 = (float)FUN_004a31fc(local_14);
    }
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00697e88
// name:      PlayerArmyCheckLinePointToPoint
// signature: DWS-native: function PlayerArmyCheckLinePointToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1,y1, x2,y2: Float): boolean
// body_size: 130
// callers (0): (none)
// callees (5): FUN_00706180, FUN_0078a03c, FUN_007b55d0, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function PlayerArmyCheckLinePointToPoint(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; x1,y1, x2,y2: Float): boolean */

bool __stdcall
PlayerArmyCheckLinePointToPoint
          (int plhandle,int armyindex,bool enemyarmy,float x1,float y1,float x2,float y2)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  undefined4 uVar3;
  float local_1c [3];
  float local_10 [3];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    unaff_BL = 1;
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    if (iVar2 != 0) {
      if (*(int *)(*(int *)(iVar2 + 8) + 0xc) < 1) {
        unaff_BL = 1;
      }
      else {
        local_10[0] = x1;
        local_10[1] = 0.0;
        local_10[2] = y1;
        local_1c[0] = x2;
        local_1c[1] = 0.0;
        local_1c[2] = y2;
        uVar3 = 0x3f000000;
        uVar1 = FUN_0089df30(*(int *)(iVar2 + 8),0);
        unaff_BL = FUN_007b55d0(uVar1,local_10,local_1c,uVar3);
      }
    }
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00697d6c
// name:      PlayerArmyCheckLineToEnemyArmy
// signature: DWS-native: function PlayerArmyCheckLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer): boolean
// body_size: 159
// callers (0): (none)
// callees (6): FUN_00706180, FUN_00789cdc, FUN_0078a03c, FUN_007b55d0, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function PlayerArmyCheckLineToEnemyArmy(plhandle: Integer; armyindex: Integer;
   enemyarmyindex: Integer): boolean */

bool __stdcall PlayerArmyCheckLineToEnemyArmy(int plhandle,int armyindex,int enemyarmyindex)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined1 local_20 [12];
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined1 local_5;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    local_5 = 1;
  }
  else {
    iVar3 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),enemyarmyindex);
    if ((iVar3 != 0) && (iVar2 != 0)) {
      if (*(int *)(*(int *)(iVar3 + 8) + 0xc) < 1) {
        local_5 = 1;
      }
      else {
        local_14 = *(undefined4 *)(iVar3 + 0x84);
        local_10 = *(undefined4 *)(iVar3 + 0x88);
        local_c = *(undefined4 *)(iVar3 + 0x8c);
        FUN_00789cdc(iVar2,local_20);
        uVar4 = 0x3f000000;
        uVar1 = FUN_0089df30(*(undefined4 *)(iVar3 + 8),0);
        local_5 = FUN_007b55d0(uVar1,&local_14,local_20,uVar4);
      }
    }
  }
  return (bool)local_5;
}


// ====================================================================== //
// addr:      00697e0c
// name:      PlayerArmyCheckLineToPoint
// signature: DWS-native: function PlayerArmyCheckLineToPoint(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x,y: Float): boolean
// body_size: 124
// callers (0): (none)
// callees (6): FUN_00706180, FUN_00789cdc, FUN_0078a03c, FUN_007b55d0, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function PlayerArmyCheckLineToPoint(plhandle: Integer; armyindex: Integer; enemyarmy:
   Boolean; x,y: Float): boolean */

bool __stdcall PlayerArmyCheckLineToPoint(int plhandle,int armyindex,bool enemyarmy,float x,float y)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  undefined4 uVar3;
  float local_1c [3];
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    unaff_BL = 1;
  }
  else {
    iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    if (iVar2 != 0) {
      if (*(int *)(*(int *)(iVar2 + 8) + 0xc) < 1) {
        unaff_BL = 1;
      }
      else {
        FUN_00789cdc(iVar2,local_10);
        local_1c[0] = x;
        local_1c[1] = 0.0;
        local_1c[2] = y;
        uVar3 = 0x3f000000;
        uVar1 = FUN_0089df30(*(undefined4 *)(iVar2 + 8),0);
        unaff_BL = FUN_007b55d0(uVar1,local_10,local_1c,uVar3);
      }
    }
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00698060
// name:      PlayerArmyGroupSideLeftRight
// signature: DWS-native: function PlayerArmyGroupSideLeftRight(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; groupindex: integer): integer
// body_size: 207
// callers (0): (none)
// callees (8): FUN_004a2504, FUN_004a2a60, FUN_004a328c, FUN_00706180, FUN_00789cdc, FUN_0078a03c, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function PlayerArmyGroupSideLeftRight(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; groupindex: integer): integer */

int __stdcall PlayerArmyGroupSideLeftRight(int plhandle,int armyindex,bool enemyarmy,int groupindex)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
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
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    if (iVar2 != 0) {
      iVar3 = FUN_0089df30(*(undefined4 *)(iVar2 + 8),groupindex);
      if (iVar3 != 0) {
        FUN_00789cdc(iVar2,local_10);
        local_28 = *(undefined4 *)(iVar3 + 0x48);
        local_24 = *(undefined4 *)(iVar3 + 0x4c);
        local_20 = *(undefined4 *)(iVar3 + 0x50);
        local_1c = *(undefined4 *)(iVar2 + 0x6c);
        local_14 = *(undefined4 *)(iVar2 + 0x74);
        local_18 = 0;
        FUN_004a328c(&local_1c);
        FUN_004a2504(&local_28,local_10,local_34);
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


// ====================================================================== //
// addr:      00697788
// name:      PlayerArmySetNameByHandle
// signature: DWS-native: procedure PlayerArmySetNameByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; name: string)
// body_size: 114
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00405454, FUN_004058b0, FUN_00706180, FUN_0078a03c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PlayerArmySetNameByHandle(plhandle: Integer; armyindex: Integer; enemyarmy:
   Boolean; name: string) */

void __stdcall PlayerArmySetNameByHandle(int plhandle,int armyindex,bool enemyarmy,char *name)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x697794;
  FUN_004058b0(name);
  puStack_10 = &LAB_006977fa;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 != 0) {
    if (enemyarmy) {
      iVar3 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x6c),armyindex);
    }
    else {
      iVar3 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),armyindex);
    }
    if (iVar3 != 0) {
      FUN_00405454(iVar3 + 4,name);
    }
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_00697801;
  puStack_10 = (undefined1 *)0x6977f9;
  FUN_00405400(&name,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      00697f0c
// name:      PlayerArmyTestLineToEnemyArmy
// signature: DWS-native: function PlayerArmyTestLineToEnemyArmy(plhandle: Integer; armyindex: Integer; enemyarmyindex: Integer; var resx, resy: Float): boolean
// body_size: 183
// callers (0): (none)
// callees (6): FUN_00706180, FUN_00789cdc, FUN_0078a03c, FUN_007b59f8, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function PlayerArmyTestLineToEnemyArmy(plhandle: Integer; armyindex: Integer;
   enemyarmyindex: Integer; var resx, resy: Float): boolean */

bool __stdcall
PlayerArmyTestLineToEnemyArmy(int plhandle,int armyindex,int enemyarmyindex,float *resx,float resy)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  float *pfVar5;
  float local_2c [2];
  undefined4 local_24;
  undefined1 local_20 [12];
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined1 local_5;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    local_5 = 1;
  }
  else {
    iVar3 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),enemyarmyindex);
    if ((iVar3 != 0) && (iVar2 != 0)) {
      if (*(int *)(*(int *)(iVar3 + 8) + 0xc) < 1) {
        local_5 = 1;
      }
      else {
        local_14 = *(undefined4 *)(iVar3 + 0x84);
        local_10 = *(undefined4 *)(iVar3 + 0x88);
        local_c = *(undefined4 *)(iVar3 + 0x8c);
        FUN_00789cdc(iVar2,local_20);
        pfVar5 = local_2c;
        uVar4 = 0x3f000000;
        uVar1 = FUN_0089df30(*(undefined4 *)(iVar3 + 8),0);
        local_5 = FUN_007b59f8(uVar1,&local_14,local_20,uVar4,pfVar5);
        *resx = local_2c[0];
        *(undefined4 *)resy = local_24;
      }
    }
  }
  return (bool)local_5;
}


// ====================================================================== //
// addr:      00697fc4
// name:      PlayerArmyTestLineToPoint
// signature: DWS-native: function PlayerArmyTestLineToPoint(plhandle: Integer; armyindex: Integer; x, y: Float; var resx, resy: Float): boolean
// body_size: 154
// callers (0): (none)
// callees (6): FUN_004a2188, FUN_00706180, FUN_0078a03c, FUN_007b59f8, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function PlayerArmyTestLineToPoint(plhandle: Integer; armyindex: Integer; x, y:
   Float; var resx, resy: Float): boolean */

bool __stdcall
PlayerArmyTestLineToPoint(int plhandle,int armyindex,float x,float y,float *resx,float resy)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 uVar4;
  float *pfVar5;
  float local_28 [2];
  undefined4 local_20;
  undefined1 local_1c [12];
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 1;
  }
  else {
    iVar3 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),armyindex);
    if ((iVar3 == 0) || (*(int *)(*(int *)(iVar3 + 8) + 0xc) < 1)) {
      uVar1 = 1;
    }
    else {
      local_10 = *(undefined4 *)(iVar3 + 0x84);
      local_c = *(undefined4 *)(iVar3 + 0x88);
      local_8 = *(undefined4 *)(iVar3 + 0x8c);
      FUN_004a2188(local_1c);
      pfVar5 = local_28;
      uVar4 = 0x3f000000;
      uVar2 = FUN_0089df30(*(undefined4 *)(iVar3 + 8),0);
      uVar1 = FUN_007b59f8(uVar2,&local_10,local_1c,uVar4,pfVar5);
      *resx = local_28[0];
      *(undefined4 *)resy = local_20;
    }
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00696eb8
// name:      SetPlayerArmyFloatValueByHandle
// signature: DWS-native: procedure SetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; value: Float)
// body_size: 165
// callers (0): (none)
// callees (7): FUN_00405400, FUN_00405498, FUN_00706180, FUN_0078a03c, FUN_00865458, FUN_0089a60c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerArmyFloatValueByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; const name: String; value: Float) */

void __stdcall
SetPlayerArmyFloatValueByHandle(int plhandle,int armyindex,bool enemyarmy,char *name,float value)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  float10 fVar4;
  undefined4 in_stack_ffffffd0;
  undefined2 uVar5;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  undefined4 local_10;
  float local_c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0.0;
  local_10 = 0;
  puStack_20 = &LAB_00696f5d;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (enemyarmy) {
    uVar5 = 0x6f01;
    iVar3 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),armyindex);
  }
  else {
    uVar5 = 0x6ef3;
    iVar3 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
  }
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_00405498(&local_8,name);
    local_c = value;
    fVar4 = (float10)value;
    in_stack_ffffffd0 = SUB104(fVar4,0);
    uVar1 = (undefined4)((unkuint10)fVar4 >> 0x20);
    uVar5 = (undefined2)((unkuint10)fVar4 >> 0x40);
    FUN_0089a60c(&local_10);
    FUN_00865458(*(undefined4 *)(iVar3 + 0x9c),local_8,local_10,in_stack_ffffffd0,uVar1);
  }
  *in_FS_OFFSET = in_stack_ffffffd0;
  FUN_00405400(&local_10,in_stack_ffffffd0,CONCAT22(0x69,uVar5),0x6f64);
  FUN_00405400(&local_8);
  return;
}


// ====================================================================== //
// addr:      00697240
// name:      SetPlayerArmyFloatValueIndByHandle
// signature: DWS-native: procedure SetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Float)
// body_size: 150
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00706180, FUN_0078a03c, FUN_00865418, FUN_0089a60c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerArmyFloatValueIndByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; index: Integer; value: Float) */

void __stdcall
SetPlayerArmyFloatValueIndByHandle(int plhandle,int armyindex,bool enemyarmy,int index,float value)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  float10 fVar4;
  undefined4 in_stack_ffffffd4;
  undefined2 uVar5;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_c;
  float local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_c = 0;
  puStack_1c = &LAB_006972d6;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (enemyarmy) {
    uVar5 = 0x728b;
    iVar3 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),armyindex);
  }
  else {
    uVar5 = 0x727d;
    iVar3 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
  }
  if ((iVar2 != 0) && (iVar3 != 0)) {
    local_8 = value;
    fVar4 = (float10)value;
    in_stack_ffffffd4 = SUB104(fVar4,0);
    uVar1 = (undefined4)((unkuint10)fVar4 >> 0x20);
    uVar5 = (undefined2)((unkuint10)fVar4 >> 0x40);
    FUN_0089a60c(&local_c);
    FUN_00865418(*(undefined4 *)(iVar3 + 0x9c),index,local_c,in_stack_ffffffd4,uVar1);
  }
  *in_FS_OFFSET = in_stack_ffffffd4;
  FUN_00405400(&local_c,in_stack_ffffffd4,CONCAT22(0x69,uVar5),0x72dd);
  return;
}


// ====================================================================== //
// addr:      00696d5c
// name:      SetPlayerArmyIntValueByHandle
// signature: DWS-native: procedure SetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; value: Integer)
// body_size: 149
// callers (0): (none)
// callees (7): FUN_00405424, FUN_00405498, FUN_0040c758, FUN_00706180, FUN_0078a03c, FUN_00865458, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerArmyIntValueByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; const name: String; value: Integer) */

void __stdcall
SetPlayerArmyIntValueByHandle(int plhandle,int armyindex,bool enemyarmy,char *name,int value)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_1c = &LAB_00696df1;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (enemyarmy) {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x6c),armyindex);
  }
  else {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),armyindex);
  }
  if ((iVar3 != 0) && (iVar4 != 0)) {
    FUN_00405498(&local_8,name);
    FUN_0040c758(value,&local_c);
    FUN_00865458(*(undefined4 *)(iVar4 + 0x9c),local_8,local_c);
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00696df8;
  puStack_1c = (undefined1 *)0x696df0;
  FUN_00405424(&local_c,2,puVar1);
  return;
}


// ====================================================================== //
// addr:      006970fc
// name:      SetPlayerArmyIntValueIndByHandle
// signature: DWS-native: procedure SetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; value: Integer)
// body_size: 134
// callers (0): (none)
// callees (6): FUN_00405400, FUN_0040c758, FUN_00706180, FUN_0078a03c, FUN_00865418, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerArmyIntValueIndByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; index: Integer; value: Integer) */

void __stdcall
SetPlayerArmyIntValueIndByHandle(int plhandle,int armyindex,bool enemyarmy,int index,int value)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  puStack_1c = &LAB_00697182;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (enemyarmy) {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x6c),armyindex);
  }
  else {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),armyindex);
  }
  if ((iVar3 != 0) && (iVar4 != 0)) {
    FUN_0040c758(value,&local_8);
    FUN_00865418(*(undefined4 *)(iVar4 + 0x9c),index,local_8);
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00697189;
  puStack_1c = (undefined1 *)0x697181;
  FUN_00405400(&local_8,uStack_20,puVar1);
  return;
}


// ====================================================================== //
// addr:      00697bc8
// name:      SetPlayerArmyStretchPosByHandle
// signature: DWS-native: procedure SetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; posx: Float; posz: Float)
// body_size: 107
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078a03c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerArmyStretchPosByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; posx: Float; posz: Float) */

void __stdcall
SetPlayerArmyStretchPosByHandle(int plhandle,int armyindex,bool enemyarmy,float posx,float posz)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    }
    if (iVar2 != 0) {
      *(float *)(iVar2 + 0x90) = posx;
      *(undefined4 *)(iVar2 + 0x94) = 0;
      *(float *)(iVar2 + 0x98) = posz;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00699d98
// name:      SetPlayerArmyTagByHandle
// signature: DWS-native: procedure SetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; ctag: String)
// body_size: 113
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00405454, FUN_004058b0, FUN_00706180, FUN_0078a03c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerArmyTagByHandle(plhandle: Integer; armyindex: Integer; enemyarmy:
   Boolean; ctag: String) */

void __stdcall SetPlayerArmyTagByHandle(int plhandle,int armyindex,bool enemyarmy,char *ctag)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x699da4;
  FUN_004058b0(ctag);
  puStack_10 = &LAB_00699e09;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 != 0) {
    if (enemyarmy) {
      iVar3 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x6c),armyindex);
    }
    else {
      iVar3 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),armyindex);
    }
    FUN_00405454(iVar3 + 0xa4,ctag);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_00699e10;
  puStack_10 = (undefined1 *)0x699e08;
  FUN_00405400(&ctag,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      00696c0c
// name:      SetPlayerArmyValueByHandle
// signature: DWS-native: procedure SetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; const name: String; const value: String)
// body_size: 147
// callers (0): (none)
// callees (6): FUN_00405424, FUN_00405498, FUN_00706180, FUN_0078a03c, FUN_00865458, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerArmyValueByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; const name: String; const value: String) */

void __stdcall
SetPlayerArmyValueByHandle(int plhandle,int armyindex,bool enemyarmy,char *name,char *value)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_1c = &LAB_00696c9f;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (enemyarmy) {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x6c),armyindex);
  }
  else {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),armyindex);
  }
  if ((iVar3 != 0) && (iVar4 != 0)) {
    FUN_00405498(&local_8,name);
    FUN_00405498(&local_c,value);
    FUN_00865458(*(undefined4 *)(iVar4 + 0x9c),local_8,local_c);
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00696ca6;
  puStack_1c = (undefined1 *)0x696c9e;
  FUN_00405424(&local_c,2,puVar1);
  return;
}


// ====================================================================== //
// addr:      00696f6c
// name:      SetPlayerArmyValueIndByHandle
// signature: DWS-native: procedure SetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; index: Integer; const value: String)
// body_size: 131
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00405498, FUN_00706180, FUN_0078a03c, FUN_00865418, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerArmyValueIndByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; index: Integer; const value: String) */

void __stdcall
SetPlayerArmyValueIndByHandle(int plhandle,int armyindex,bool enemyarmy,int index,char *value)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  puStack_18 = &LAB_00696fef;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (enemyarmy) {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x6c),armyindex);
  }
  else {
    iVar4 = FUN_0078a03c(*(undefined4 *)(iVar3 + 0x68),armyindex);
  }
  if ((iVar3 != 0) && (iVar4 != 0)) {
    FUN_00405498(&local_8,value);
    FUN_00865418(*(undefined4 *)(iVar4 + 0x9c),index,local_8);
  }
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_00696ff6;
  puStack_18 = (undefined1 *)0x696fee;
  FUN_00405400(&local_8,uStack_1c,puVar1);
  return;
}


