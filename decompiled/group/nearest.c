// =============================================================== //
// Bucket: group/nearest
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GetGroupNearestEnemyIndexInDistByHandle                      @ 0066444c  body=37, callers=0
//   GetGroupNearestEnemyIndexInFrontByHandle                     @ 0066450c  body=37, callers=0
//   GetGroupNearestEnemyIndexInMyFrontByHandle                   @ 00664828  body=37, callers=0
//   GetGroupNearestEnemyIndexInQuarterByHandle                   @ 006643fc  body=40, callers=0
//   GetGroupNearestFriendIndexInDistByHandle                     @ 00664424  body=37, callers=0
//   GetGroupNearestFriendIndexInQuarterByHandle                  @ 006643d4  body=40, callers=0
//   GetGroupNearestGameObjectByHandle                            @ 0066120c  body=62, callers=0
//   GetGroupNearestObjectsByHandle                               @ 006621d0  body=42, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0066444c
// name:      GetGroupNearestEnemyIndexInDistByHandle
// signature: DWS-native: function GetGroupNearestEnemyIndexInDistByHandle(grhandle: Integer; dist: Float): Integer
// body_size: 37
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b2910, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupNearestEnemyIndexInDistByHandle(grhandle: Integer; dist: Float):
   Integer */

int __stdcall GetGroupNearestEnemyIndexInDistByHandle(int grhandle,float dist)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_007b2910();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0066450c
// name:      GetGroupNearestEnemyIndexInFrontByHandle
// signature: DWS-native: function GetGroupNearestEnemyIndexInFrontByHandle(grhandle: Integer; dist: Float): Integer
// body_size: 37
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b2ab4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupNearestEnemyIndexInFrontByHandle(grhandle: Integer; dist: Float):
   Integer */

int __stdcall GetGroupNearestEnemyIndexInFrontByHandle(int grhandle,float dist)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_007b2ab4();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664828
// name:      GetGroupNearestEnemyIndexInMyFrontByHandle
// signature: DWS-native: function GetGroupNearestEnemyIndexInMyFrontByHandle(grhandle: Integer; dist: Float): Integer
// body_size: 37
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b2b38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupNearestEnemyIndexInMyFrontByHandle(grhandle: Integer; dist: Float):
   Integer */

int __stdcall GetGroupNearestEnemyIndexInMyFrontByHandle(int grhandle,float dist)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_007b2b38();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006643fc
// name:      GetGroupNearestEnemyIndexInQuarterByHandle
// signature: DWS-native: function GetGroupNearestEnemyIndexInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer
// body_size: 40
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b2824, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupNearestEnemyIndexInQuarterByHandle(grhandle: Integer; dist: Float;
   rq: Integer): Integer */

int __stdcall GetGroupNearestEnemyIndexInQuarterByHandle(int grhandle,float dist,int rq)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_007b2824(iVar2,rq & 0xff,extraout_ECX,dist);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664424
// name:      GetGroupNearestFriendIndexInDistByHandle
// signature: DWS-native: function GetGroupNearestFriendIndexInDistByHandle(grhandle: Integer; dist: Float): Integer
// body_size: 37
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b28a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupNearestFriendIndexInDistByHandle(grhandle: Integer; dist: Float):
   Integer */

int __stdcall GetGroupNearestFriendIndexInDistByHandle(int grhandle,float dist)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_007b28a4();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006643d4
// name:      GetGroupNearestFriendIndexInQuarterByHandle
// signature: DWS-native: function GetGroupNearestFriendIndexInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer
// body_size: 40
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b27a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupNearestFriendIndexInQuarterByHandle(grhandle: Integer; dist: Float;
   rq: Integer): Integer */

int __stdcall GetGroupNearestFriendIndexInQuarterByHandle(int grhandle,float dist,int rq)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_007b27a4(iVar2,rq & 0xff,extraout_ECX,dist);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0066120c
// name:      GetGroupNearestGameObjectByHandle
// signature: DWS-native: function GetGroupNearestGameObjectByHandle(gohandle: Integer; resgrhandle: Integer): Integer
// body_size: 62
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007060d8, FUN_007be14c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupNearestGameObjectByHandle(gohandle: Integer; resgrhandle: Integer):
   Integer */

int __stdcall GetGroupNearestGameObjectByHandle(int gohandle,int resgrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,resgrhandle);
  if ((iVar3 == 0) || (iVar2 == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007be14c(iVar3,iVar2);
  }
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006621d0
// name:      GetGroupNearestObjectsByHandle
// signature: DWS-native: function GetGroupNearestObjectsByHandle(grhandle: Integer; index: Integer): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bdf28, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupNearestObjectsByHandle(grhandle: Integer; index: Integer): Integer
    */

int __stdcall GetGroupNearestObjectsByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007bdf28(iVar2,index);
  }
  return iVar2;
}


