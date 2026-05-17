// =============================================================== //
// Bucket: group/ext
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GetGroupExtPointsAngle                                       @ 00664fb4  body=45, callers=0
//   GetGroupExtPointsBuild                                       @ 00664f30  body=34, callers=0
//   GetGroupExtPointsMaxDist                                     @ 00664f84  body=45, callers=0
//   GetGroupExtPointsMinDist                                     @ 00664f54  body=45, callers=0
//   SetGroupExtPointsAngle                                       @ 00664f0c  body=33, callers=0
//   SetGroupExtPointsBuild                                       @ 00664ea0  body=33, callers=0
//   SetGroupExtPointsMaxDist                                     @ 00664ee8  body=33, callers=0
//   SetGroupExtPointsMinDist                                     @ 00664ec4  body=33, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00664fb4
// name:      GetGroupExtPointsAngle
// signature: DWS-native: function GetGroupExtPointsAngle(grhandle: Integer): Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupExtPointsAngle(grhandle: Integer): Float) */

int __stdcall GetGroupExtPointsAngle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x178);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664f30
// name:      GetGroupExtPointsBuild
// signature: DWS-native: function GetGroupExtPointsBuild(grhandle: Integer): Boolean)
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupExtPointsBuild(grhandle: Integer): Boolean) */

int __stdcall GetGroupExtPointsBuild(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = CONCAT31((int3)((uint)iVar2 >> 8),*(undefined1 *)(iVar2 + 0x16c));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664f84
// name:      GetGroupExtPointsMaxDist
// signature: DWS-native: function GetGroupExtPointsMaxDist(grhandle: Integer): Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupExtPointsMaxDist(grhandle: Integer): Float) */

int __stdcall GetGroupExtPointsMaxDist(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x174);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664f54
// name:      GetGroupExtPointsMinDist
// signature: DWS-native: function GetGroupExtPointsMinDist(grhandle: Integer): Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupExtPointsMinDist(grhandle: Integer): Float) */

int __stdcall GetGroupExtPointsMinDist(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x170);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664f0c
// name:      SetGroupExtPointsAngle
// signature: DWS-native: procedure SetGroupExtPointsAngle(grhandle: Integer; avalue: Float)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupExtPointsAngle(grhandle: Integer; avalue: Float) */

void __stdcall SetGroupExtPointsAngle(int grhandle,float avalue)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(float *)(iVar2 + 0x178) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00664ea0
// name:      SetGroupExtPointsBuild
// signature: DWS-native: procedure SetGroupExtPointsBuild(grhandle: Integer; avalue: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupExtPointsBuild(grhandle: Integer; avalue: Boolean) */

void __stdcall SetGroupExtPointsBuild(int grhandle,bool avalue)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x16c) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00664ee8
// name:      SetGroupExtPointsMaxDist
// signature: DWS-native: procedure SetGroupExtPointsMaxDist(grhandle: Integer; avalue: Float)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupExtPointsMaxDist(grhandle: Integer; avalue: Float) */

void __stdcall SetGroupExtPointsMaxDist(int grhandle,float avalue)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(float *)(iVar2 + 0x174) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00664ec4
// name:      SetGroupExtPointsMinDist
// signature: DWS-native: procedure SetGroupExtPointsMinDist(grhandle: Integer; avalue: Float)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGroupExtPointsMinDist(grhandle: Integer; avalue: Float) */

void __stdcall SetGroupExtPointsMinDist(int grhandle,float avalue)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(float *)(iVar2 + 0x170) = avalue;
  }
  return;
}


