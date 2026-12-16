// =============================================================== //
// Bucket: group/nearest
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GetGroupNearestEnemyIndexInDistByHandle                      @ 0066444c  body=37, c=0/3
//   GetGroupNearestEnemyIndexInFrontByHandle                     @ 0066450c  body=37, c=0/3
//   GetGroupNearestEnemyIndexInMyFrontByHandle                   @ 00664828  body=37, c=0/3
//   GetGroupNearestEnemyIndexInQuarterByHandle                   @ 006643fc  body=40, c=0/3
//   GetGroupNearestFriendIndexInDistByHandle                     @ 00664424  body=37, c=0/3
//   GetGroupNearestFriendIndexInQuarterByHandle                  @ 006643d4  body=40, c=0/3
//   GetGroupNearestGameObjectByHandle                            @ 0066120c  body=62, c=0/4
//   GetGroupNearestObjectsByHandle                               @ 006621d0  body=42, c=0/3
//
// =============================================================== //

// --- GetGroupNearestEnemyIndexInDistByHandle  @0066444c  body=37  c=0/3 ---
//   callees: FUN_007b2910, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupNearestEnemyIndexInDistByHandle(grhandle: Integer; dist: Float):
   Integer */

int __stdcall GetGroupNearestEnemyIndexInDistByHandle(int grhandle,float dist)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_007b2910();
  }
  return iVar2;
}


// --- GetGroupNearestEnemyIndexInFrontByHandle  @0066450c  body=37  c=0/3 ---
//   callees: FUN_007b2ab4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupNearestEnemyIndexInFrontByHandle(grhandle: Integer; dist: Float):
   Integer */

int __stdcall GetGroupNearestEnemyIndexInFrontByHandle(int grhandle,float dist)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_007b2ab4();
  }
  return iVar2;
}


// --- GetGroupNearestEnemyIndexInMyFrontByHandle  @00664828  body=37  c=0/3 ---
//   callees: FUN_007b2b38, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupNearestEnemyIndexInMyFrontByHandle(grhandle: Integer; dist: Float):
   Integer */

int __stdcall GetGroupNearestEnemyIndexInMyFrontByHandle(int grhandle,float dist)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_007b2b38();
  }
  return iVar2;
}


// --- GetGroupNearestEnemyIndexInQuarterByHandle  @006643fc  body=40  c=0/3 ---
//   callees: FUN_007b2824, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupNearestEnemyIndexInQuarterByHandle(grhandle: Integer; dist: Float;
   rq: Integer): Integer */

int __stdcall GetGroupNearestEnemyIndexInQuarterByHandle(int grhandle,float dist,int rq)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_007b2824(puVar1,rq & 0xff,extraout_ECX,dist);
  }
  return iVar2;
}


// --- GetGroupNearestFriendIndexInDistByHandle  @00664424  body=37  c=0/3 ---
//   callees: FUN_007b28a4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupNearestFriendIndexInDistByHandle(grhandle: Integer; dist: Float):
   Integer */

int __stdcall GetGroupNearestFriendIndexInDistByHandle(int grhandle,float dist)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_007b28a4();
  }
  return iVar2;
}


// --- GetGroupNearestFriendIndexInQuarterByHandle  @006643d4  body=40  c=0/3 ---
//   callees: FUN_007b27a4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupNearestFriendIndexInQuarterByHandle(grhandle: Integer; dist: Float;
   rq: Integer): Integer */

int __stdcall GetGroupNearestFriendIndexInQuarterByHandle(int grhandle,float dist,int rq)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_007b27a4(puVar1,rq & 0xff,extraout_ECX,dist);
  }
  return iVar2;
}


// --- GetGroupNearestGameObjectByHandle  @0066120c  body=62  c=0/4 ---
//   callees: FUN_007be14c, GetDMScriptRoot, ResolveTaggedHandle, ValidateGameObjectHandle


/* DWS-native: function GetGroupNearestGameObjectByHandle(gohandle: Integer; resgrhandle: Integer):
   Integer */

int __stdcall GetGroupNearestGameObjectByHandle(int gohandle,int resgrhandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined *puVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,resgrhandle);
  if ((puVar3 == (undefined *)0x0) || (pTVar2 == (TGameObject *)0x0)) {
    iVar4 = 0;
  }
  else {
    iVar4 = FUN_007be14c(puVar3,pTVar2);
  }
  if (iVar4 == 0) {
    iVar4 = 0;
  }
  return iVar4;
}


// --- GetGroupNearestObjectsByHandle  @006621d0  body=42  c=0/3 ---
//   callees: FUN_007bdf28, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupNearestObjectsByHandle(grhandle: Integer; index: Integer): Integer
    */

int __stdcall GetGroupNearestObjectsByHandle(int grhandle,int index)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007bdf28(puVar1,index);
  }
  return iVar2;
}


