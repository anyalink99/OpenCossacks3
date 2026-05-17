// =============================================================== //
// Bucket: group/get
// Functions: 58
// =============================================================== //
//
// Table of contents:
//   GroupGetAbsoluteHeightByHandle                               @ 00661c74  body=38, callers=0
//   GroupGetAbsoluteWidthByHandle                                @ 00661c9c  body=38, callers=0
//   GroupGetAngleByHandle                                        @ 006616fc  body=38, callers=0
//   GroupGetAngleToGroup                                         @ 00663ac4  body=70, callers=0
//   GroupGetAngleViaCentralDirectionByHandle                     @ 00663a64  body=45, callers=0
//   GroupGetBottomLeftCoordXByHandle                             @ 00661a28  body=52, callers=0
//   GroupGetBottomLeftCoordYByHandle                             @ 00661a5c  body=52, callers=0
//   GroupGetBottomLeftCoordZByHandle                             @ 00661a90  body=52, callers=0
//   GroupGetBottomRightCoordXByHandle                            @ 00661ac4  body=52, callers=0
//   GroupGetBottomRightCoordYByHandle                            @ 00661af8  body=52, callers=0
//   GroupGetBottomRightCoordZByHandle                            @ 00661b2c  body=52, callers=0
//   GroupGetCenterFirstColByHandle                               @ 006642b0  body=73, callers=0
//   GroupGetCenterFirstRowByHandle                               @ 00664218  body=73, callers=0
//   GroupGetCenterFirstRowXByHandle                              @ 00661f08  body=59, callers=0
//   GroupGetCenterFirstRowZByHandle                              @ 00661f44  body=59, callers=0
//   GroupGetCenterLastColByHandle                                @ 006642fc  body=73, callers=0
//   GroupGetCenterLastRowByHandle                                @ 00664264  body=73, callers=0
//   GroupGetCenterLastRowXByHandle                               @ 00661f80  body=59, callers=0
//   GroupGetCenterLastRowZByHandle                               @ 00661fbc  body=59, callers=0
//   GroupGetCentralPositionXByHandle                             @ 00661488  body=35, callers=0
//   GroupGetCentralPositionYByHandle                             @ 006614ac  body=35, callers=0
//   GroupGetCentralPositionZByHandle                             @ 006614d0  body=35, callers=0
//   GroupGetDesignTimeByHandle                                   @ 006612cc  body=31, callers=0
//   GroupGetDirectPathByHandle                                   @ 00661884  body=34, callers=0
//   GroupGetDirectPathColPointCancel                             @ 006618a8  body=34, callers=0
//   GroupGetDirectionXByHandle                                   @ 00661764  body=35, callers=0
//   GroupGetDirectionYByHandle                                   @ 00661788  body=35, callers=0
//   GroupGetDirectionZByHandle                                   @ 006617ac  body=35, callers=0
//   GroupGetDistanceByHandle                                     @ 00661cc4  body=70, callers=0
//   GroupGetFindPathByHandle                                     @ 00661860  body=34, callers=0
//   GroupGetInvertAngleViaCentralDirectionByHandle               @ 00663a94  body=47, callers=0
//   GroupGetIsEnemyByHandle                                      @ 00662018  body=78, callers=0
//   GroupGetMinXByHandle                                         @ 00660fac  body=38, callers=0
//   GroupGetMinYByHandle                                         @ 00660fd4  body=38, callers=0
//   GroupGetMovementModeByHandle                                 @ 0066104c  body=42, callers=0
//   GroupGetNearestObjectsInAreaByHandle                         @ 006621a4  body=41, callers=0
//   GroupGetNearestPointByHandle                                 @ 00661744  body=31, callers=0
//   GroupGetOffsetXByHandle                                      @ 00660ffc  body=38, callers=0
//   GroupGetOffsetYByHandle                                      @ 00661024  body=38, callers=0
//   GroupGetPermitHeightReflectionByHandle                       @ 006617f4  body=34, callers=0
//   GroupGetPermitWidthReflectionByHandle                        @ 006617d0  body=34, callers=0
//   GroupGetPickedByHandle                                       @ 00661db8  body=34, callers=0
//   GroupGetPositionXByHandle                                    @ 00661b88  body=42, callers=0
//   GroupGetPositionYByHandle                                    @ 00661bb4  body=42, callers=0
//   GroupGetPositionZByHandle                                    @ 00661be0  body=42, callers=0
//   GroupGetRadiusByHandle                                       @ 00661b60  body=38, callers=0
//   GroupGetRandomOffsetByHandle                                 @ 00661514  body=34, callers=0
//   GroupGetStaticGridByHandle                                   @ 00665b9c  body=34, callers=0
//   GroupGetTopLeftCoordXByHandle                                @ 006618f0  body=52, callers=0
//   GroupGetTopLeftCoordYByHandle                                @ 00661924  body=52, callers=0
//   GroupGetTopLeftCoordZByHandle                                @ 00661958  body=52, callers=0
//   GroupGetTopRightCoordXByHandle                               @ 0066198c  body=52, callers=0
//   GroupGetTopRightCoordYByHandle                               @ 006619c0  body=52, callers=0
//   GroupGetTopRightCoordZByHandle                               @ 006619f4  body=52, callers=0
//   GroupGetTrackAngleByIndex                                    @ 006650b0  body=53, callers=0
//   GroupGetTrackColsByIndex                                     @ 006650e8  body=53, callers=0
//   GroupGetTrackPositionByIndex                                 @ 00665048  body=101, callers=0
//   GroupGetTrackPositionCount                                   @ 00665120  body=33, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00661c74
// name:      GroupGetAbsoluteHeightByHandle
// signature: DWS-native: function GroupGetAbsoluteHeightByHandle(grhandle: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007beac4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetAbsoluteHeightByHandle(grhandle: Integer): Float */

float __stdcall GroupGetAbsoluteHeightByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = (float)FUN_007beac4();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661c9c
// name:      GroupGetAbsoluteWidthByHandle
// signature: DWS-native: function GroupGetAbsoluteWidthByHandle(grhandle: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007beaec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetAbsoluteWidthByHandle(grhandle: Integer): Float */

float __stdcall GroupGetAbsoluteWidthByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = (float)FUN_007beaec();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006616fc
// name:      GroupGetAngleByHandle
// signature: DWS-native: function GroupGetAngleByHandle(grhandle: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetAngleByHandle(grhandle: Integer): Float */

float __stdcall GroupGetAngleByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(iVar2 + 0x9c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00663ac4
// name:      GroupGetAngleToGroup
// signature: DWS-native: function GroupGetAngleToGroup(grhandle: Integer; togrhandle: Integer): Float
// body_size: 70
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b480c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetAngleToGroup(grhandle: Integer; togrhandle: Integer): Float */

float __stdcall GroupGetAngleToGroup(int grhandle,int togrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float fVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,togrhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    fVar4 = 0.0;
  }
  else {
    fVar4 = (float)FUN_007b480c(iVar2,iVar3);
  }
  return fVar4;
}


// ====================================================================== //
// addr:      00663a64
// name:      GroupGetAngleViaCentralDirectionByHandle
// signature: DWS-native: function GroupGetAngleViaCentralDirectionByHandle(grhandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b48c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetAngleViaCentralDirectionByHandle(grhandle: Integer): Float */

float __stdcall GroupGetAngleViaCentralDirectionByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_007b48c8();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661a28
// name:      GroupGetBottomLeftCoordXByHandle
// signature: DWS-native: function GroupGetBottomLeftCoordXByHandle(grhandle: Integer): Float
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007be398, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetBottomLeftCoordXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetBottomLeftCoordXByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  float local_14 [4];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    FUN_007be398(iVar2,local_14);
    fVar3 = local_14[0];
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661a5c
// name:      GroupGetBottomLeftCoordYByHandle
// signature: DWS-native: function GroupGetBottomLeftCoordYByHandle(grhandle: Integer): Float
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007be398, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetBottomLeftCoordYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetBottomLeftCoordYByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  undefined1 local_14 [4];
  float local_10;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    FUN_007be398(iVar2,local_14);
    fVar3 = local_10;
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661a90
// name:      GroupGetBottomLeftCoordZByHandle
// signature: DWS-native: function GroupGetBottomLeftCoordZByHandle(grhandle: Integer): Float
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007be398, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetBottomLeftCoordZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetBottomLeftCoordZByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  undefined1 local_14 [8];
  float local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    FUN_007be398(iVar2,local_14);
    fVar3 = local_c;
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661ac4
// name:      GroupGetBottomRightCoordXByHandle
// signature: DWS-native: function GroupGetBottomRightCoordXByHandle(grhandle: Integer): Float
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007be484, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetBottomRightCoordXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetBottomRightCoordXByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  float local_14 [4];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    FUN_007be484(iVar2,local_14);
    fVar3 = local_14[0];
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661af8
// name:      GroupGetBottomRightCoordYByHandle
// signature: DWS-native: function GroupGetBottomRightCoordYByHandle(grhandle: Integer): Float
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007be484, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetBottomRightCoordYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetBottomRightCoordYByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  undefined1 local_14 [4];
  float local_10;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    FUN_007be484(iVar2,local_14);
    fVar3 = local_10;
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661b2c
// name:      GroupGetBottomRightCoordZByHandle
// signature: DWS-native: function GroupGetBottomRightCoordZByHandle(grhandle: Integer): Float
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007be484, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetBottomRightCoordZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetBottomRightCoordZByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  undefined1 local_14 [8];
  float local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    FUN_007be484(iVar2,local_14);
    fVar3 = local_c;
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006642b0
// name:      GroupGetCenterFirstColByHandle
// signature: DWS-native: procedure GroupGetCenterFirstColByHandle(grhandle: Integer; var x: Float; var z: Float)
// body_size: 73
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b436c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupGetCenterFirstColByHandle(grhandle: Integer; var x: Float; var z:
   Float) */

void __stdcall GroupGetCenterFirstColByHandle(int grhandle,float *x,float *z)

{
  undefined4 uVar1;
  int iVar2;
  float local_10 [2];
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    *x = 0.0;
    *z = 0.0;
  }
  else {
    FUN_007b436c(iVar2,local_10);
    *x = local_10[0];
    *z = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      00664218
// name:      GroupGetCenterFirstRowByHandle
// signature: DWS-native: procedure GroupGetCenterFirstRowByHandle(grhandle: Integer; var x: Float; var z: Float)
// body_size: 73
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b40c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupGetCenterFirstRowByHandle(grhandle: Integer; var x: Float; var z:
   Float) */

void __stdcall GroupGetCenterFirstRowByHandle(int grhandle,float *x,float *z)

{
  undefined4 uVar1;
  int iVar2;
  float local_10 [2];
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    *x = 0.0;
    *z = 0.0;
  }
  else {
    FUN_007b40c4(iVar2,local_10);
    *x = local_10[0];
    *z = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      00661f08
// name:      GroupGetCenterFirstRowXByHandle
// signature: DWS-native: function GroupGetCenterFirstRowXByHandle(grhandle: Integer): Float
// body_size: 59
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b40c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetCenterFirstRowXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetCenterFirstRowXByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float local_14 [4];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    local_14[0] = 0.0;
  }
  else {
    FUN_007b40c4(iVar2,local_14);
  }
  return local_14[0];
}


// ====================================================================== //
// addr:      00661f44
// name:      GroupGetCenterFirstRowZByHandle
// signature: DWS-native: function GroupGetCenterFirstRowZByHandle(grhandle: Integer): Float
// body_size: 59
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b40c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetCenterFirstRowZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetCenterFirstRowZByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_14 [8];
  float local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    local_c = 0.0;
  }
  else {
    FUN_007b40c4(iVar2,local_14);
  }
  return local_c;
}


// ====================================================================== //
// addr:      006642fc
// name:      GroupGetCenterLastColByHandle
// signature: DWS-native: procedure GroupGetCenterLastColByHandle(grhandle: Integer; var x: Float; var z: Float)
// body_size: 73
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b4414, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupGetCenterLastColByHandle(grhandle: Integer; var x: Float; var z:
   Float) */

void __stdcall GroupGetCenterLastColByHandle(int grhandle,float *x,float *z)

{
  undefined4 uVar1;
  int iVar2;
  float local_10 [2];
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    *x = 0.0;
    *z = 0.0;
  }
  else {
    FUN_007b4414(iVar2,local_10);
    *x = local_10[0];
    *z = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      00664264
// name:      GroupGetCenterLastRowByHandle
// signature: DWS-native: procedure GroupGetCenterLastRowByHandle(grhandle: Integer; var x: Float; var z: Float)
// body_size: 73
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b4218, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupGetCenterLastRowByHandle(grhandle: Integer; var x: Float; var z:
   Float) */

void __stdcall GroupGetCenterLastRowByHandle(int grhandle,float *x,float *z)

{
  undefined4 uVar1;
  int iVar2;
  float local_10 [2];
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    *x = 0.0;
    *z = 0.0;
  }
  else {
    FUN_007b4218(iVar2,local_10);
    *x = local_10[0];
    *z = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      00661f80
// name:      GroupGetCenterLastRowXByHandle
// signature: DWS-native: function GroupGetCenterLastRowXByHandle(grhandle: Integer): Float
// body_size: 59
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b4218, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetCenterLastRowXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetCenterLastRowXByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float local_14 [4];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    local_14[0] = 0.0;
  }
  else {
    FUN_007b4218(iVar2,local_14);
  }
  return local_14[0];
}


// ====================================================================== //
// addr:      00661fbc
// name:      GroupGetCenterLastRowZByHandle
// signature: DWS-native: function GroupGetCenterLastRowZByHandle(grhandle: Integer): Float
// body_size: 59
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b4218, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetCenterLastRowZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetCenterLastRowZByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_14 [8];
  float local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    local_c = 0.0;
  }
  else {
    FUN_007b4218(iVar2,local_14);
  }
  return local_c;
}


// ====================================================================== //
// addr:      00661488
// name:      GroupGetCentralPositionXByHandle
// signature: DWS-native: function GroupGetCentralPositionXByHandle(grhandle: Integer): Float
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetCentralPositionXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetCentralPositionXByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(iVar2 + 0x48);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006614ac
// name:      GroupGetCentralPositionYByHandle
// signature: DWS-native: function GroupGetCentralPositionYByHandle(grhandle: Integer): Float
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetCentralPositionYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetCentralPositionYByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(iVar2 + 0x4c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006614d0
// name:      GroupGetCentralPositionZByHandle
// signature: DWS-native: function GroupGetCentralPositionZByHandle(grhandle: Integer): Float
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetCentralPositionZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetCentralPositionZByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(iVar2 + 0x50);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006612cc
// name:      GroupGetDesignTimeByHandle
// signature: DWS-native: function GroupGetDesignTimeByHandle(grhandle: Integer): Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetDesignTimeByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetDesignTimeByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    unaff_BL = *(undefined1 *)(iVar2 + 0x61);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00661884
// name:      GroupGetDirectPathByHandle
// signature: DWS-native: function GroupGetDirectPathByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetDirectPathByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetDirectPathByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0xa1);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006618a8
// name:      GroupGetDirectPathColPointCancel
// signature: DWS-native: function GroupGetDirectPathColPointCancel(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetDirectPathColPointCancel(grhandle: Integer): Boolean */

bool __stdcall GroupGetDirectPathColPointCancel(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0xa2);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00661764
// name:      GroupGetDirectionXByHandle
// signature: DWS-native: function GroupGetDirectionXByHandle(grhandle: Integer): Float
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetDirectionXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetDirectionXByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(iVar2 + 0x70);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661788
// name:      GroupGetDirectionYByHandle
// signature: DWS-native: function GroupGetDirectionYByHandle(grhandle: Integer): Float
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetDirectionYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetDirectionYByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(iVar2 + 0x74);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006617ac
// name:      GroupGetDirectionZByHandle
// signature: DWS-native: function GroupGetDirectionZByHandle(grhandle: Integer): Float
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetDirectionZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetDirectionZByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(iVar2 + 0x78);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661cc4
// name:      GroupGetDistanceByHandle
// signature: DWS-native: function GroupGetDistanceByHandle(grhandle: Integer; grhandletarget: Integer): Float
// body_size: 70
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007beb40, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetDistanceByHandle(grhandle: Integer; grhandletarget: Integer): Float
    */

float __stdcall GroupGetDistanceByHandle(int grhandle,int grhandletarget)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float fVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,grhandletarget);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    fVar4 = 0.0;
  }
  else {
    fVar4 = (float)FUN_007beb40(iVar2,iVar3);
  }
  return fVar4;
}


// ====================================================================== //
// addr:      00661860
// name:      GroupGetFindPathByHandle
// signature: DWS-native: function GroupGetFindPathByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetFindPathByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetFindPathByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0xa0);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00663a94
// name:      GroupGetInvertAngleViaCentralDirectionByHandle
// signature: DWS-native: function GroupGetInvertAngleViaCentralDirectionByHandle(grhandle: Integer): Float
// body_size: 47
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b4644, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetInvertAngleViaCentralDirectionByHandle(grhandle: Integer): Float */

float __stdcall GroupGetInvertAngleViaCentralDirectionByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_007b4644();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00662018
// name:      GroupGetIsEnemyByHandle
// signature: DWS-native: function GroupGetIsEnemyByHandle(grhandle: Integer; enemygrhandle: Integer): Boolean
// body_size: 78
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_0078ebd8, FUN_007b049c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetIsEnemyByHandle(grhandle: Integer; enemygrhandle: Integer): Boolean
    */

bool __stdcall GroupGetIsEnemyByHandle(int grhandle,int enemygrhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  
  uVar1 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  uVar2 = GetDMScriptRoot();
  iVar4 = FUN_007060d8(uVar2,enemygrhandle);
  if ((iVar3 != 0) && (iVar4 != 0)) {
    uVar2 = FUN_007b049c(iVar4);
    uVar5 = FUN_007b049c(iVar3);
    uVar1 = FUN_0078ebd8(uVar5,uVar2);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00660fac
// name:      GroupGetMinXByHandle
// signature: DWS-native: function GroupGetMinXByHandle(grhandle: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetMinXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetMinXByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(iVar2 + 0x88);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00660fd4
// name:      GroupGetMinYByHandle
// signature: DWS-native: function GroupGetMinYByHandle(grhandle: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetMinYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetMinYByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(iVar2 + 0x8c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0066104c
// name:      GroupGetMovementModeByHandle
// signature: DWS-native: function GroupGetMovementModeByHandle(grhandle: Integer): String
// body_size: 42
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_0084707c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetMovementModeByHandle(grhandle: Integer): String */

char * __stdcall GroupGetMovementModeByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,in_stack_00000008);
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    pcVar3 = (char *)FUN_0084707c(*(undefined1 *)(iVar2 + 0x99),grhandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006621a4
// name:      GroupGetNearestObjectsInAreaByHandle
// signature: DWS-native: procedure GroupGetNearestObjectsInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float)
// body_size: 41
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bdf6c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupGetNearestObjectsInAreaByHandle(grhandle: Integer; x: Float; y: Float;
   width: Float; height: Float) */

void __stdcall
GroupGetNearestObjectsInAreaByHandle(int grhandle,float x,float y,float width,float height)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007bdf6c();
  }
  return;
}


// ====================================================================== //
// addr:      00661744
// name:      GroupGetNearestPointByHandle
// signature: DWS-native: function GroupGetNearestPointByHandle(grhandle: Integer): Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetNearestPointByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetNearestPointByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    unaff_BL = *(undefined1 *)(iVar2 + 0x60);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00660ffc
// name:      GroupGetOffsetXByHandle
// signature: DWS-native: function GroupGetOffsetXByHandle(grhandle: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetOffsetXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetOffsetXByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(iVar2 + 0x90);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661024
// name:      GroupGetOffsetYByHandle
// signature: DWS-native: function GroupGetOffsetYByHandle(grhandle: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetOffsetYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetOffsetYByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = *(float *)(iVar2 + 0x94);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006617f4
// name:      GroupGetPermitHeightReflectionByHandle
// signature: DWS-native: function GroupGetPermitHeightReflectionByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetPermitHeightReflectionByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetPermitHeightReflectionByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    unaff_BL = *(undefined1 *)(iVar2 + 0xb9);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      006617d0
// name:      GroupGetPermitWidthReflectionByHandle
// signature: DWS-native: function GroupGetPermitWidthReflectionByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetPermitWidthReflectionByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetPermitWidthReflectionByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    unaff_BL = *(undefined1 *)(iVar2 + 0xb8);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00661db8
// name:      GroupGetPickedByHandle
// signature: DWS-native: function GroupGetPickedByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetPickedByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetPickedByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0xc9);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00661b88
// name:      GroupGetPositionXByHandle
// signature: DWS-native: function GroupGetPositionXByHandle(grhandle: Integer): Float
// body_size: 42
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetPositionXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetPositionXByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 100);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661bb4
// name:      GroupGetPositionYByHandle
// signature: DWS-native: function GroupGetPositionYByHandle(grhandle: Integer): Float
// body_size: 42
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetPositionYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetPositionYByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0x68);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661be0
// name:      GroupGetPositionZByHandle
// signature: DWS-native: function GroupGetPositionZByHandle(grhandle: Integer): Float
// body_size: 42
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetPositionZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetPositionZByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0x6c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661b60
// name:      GroupGetRadiusByHandle
// signature: DWS-native: function GroupGetRadiusByHandle(grhandle: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bfc9c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetRadiusByHandle(grhandle: Integer): Float */

float __stdcall GroupGetRadiusByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = (float)FUN_007bfc9c();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661514
// name:      GroupGetRandomOffsetByHandle
// signature: DWS-native: function GroupGetRandomOffsetByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetRandomOffsetByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetRandomOffsetByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    unaff_BL = *(undefined1 *)(iVar2 + 0x98);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00665b9c
// name:      GroupGetStaticGridByHandle
// signature: DWS-native: function GroupGetStaticGridByHandle(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetStaticGridByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetStaticGridByHandle(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x14) + 0x60);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006618f0
// name:      GroupGetTopLeftCoordXByHandle
// signature: DWS-native: function GroupGetTopLeftCoordXByHandle(grhandle: Integer): Float
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007be1c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetTopLeftCoordXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetTopLeftCoordXByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  float local_14 [4];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    FUN_007be1c0(iVar2,local_14);
    fVar3 = local_14[0];
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661924
// name:      GroupGetTopLeftCoordYByHandle
// signature: DWS-native: function GroupGetTopLeftCoordYByHandle(grhandle: Integer): Float
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007be1c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetTopLeftCoordYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetTopLeftCoordYByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  undefined1 local_14 [4];
  float local_10;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    FUN_007be1c0(iVar2,local_14);
    fVar3 = local_10;
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00661958
// name:      GroupGetTopLeftCoordZByHandle
// signature: DWS-native: function GroupGetTopLeftCoordZByHandle(grhandle: Integer): Float
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007be1c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetTopLeftCoordZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetTopLeftCoordZByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  undefined1 local_14 [8];
  float local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    FUN_007be1c0(iVar2,local_14);
    fVar3 = local_c;
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0066198c
// name:      GroupGetTopRightCoordXByHandle
// signature: DWS-native: function GroupGetTopRightCoordXByHandle(grhandle: Integer): Float
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007be2ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetTopRightCoordXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetTopRightCoordXByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  float local_14 [4];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    FUN_007be2ac(iVar2,local_14);
    fVar3 = local_14[0];
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006619c0
// name:      GroupGetTopRightCoordYByHandle
// signature: DWS-native: function GroupGetTopRightCoordYByHandle(grhandle: Integer): Float
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007be2ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetTopRightCoordYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetTopRightCoordYByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  undefined1 local_14 [4];
  float local_10;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    FUN_007be2ac(iVar2,local_14);
    fVar3 = local_10;
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006619f4
// name:      GroupGetTopRightCoordZByHandle
// signature: DWS-native: function GroupGetTopRightCoordZByHandle(grhandle: Integer): Float
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007be2ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetTopRightCoordZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetTopRightCoordZByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  undefined1 local_14 [8];
  float local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    FUN_007be2ac(iVar2,local_14);
    fVar3 = local_c;
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006650b0
// name:      GroupGetTrackAngleByIndex
// signature: DWS-native: function GroupGetTrackAngleByIndex(grhandle: Integer; aindex: Integer; var aangle: Float): Boolean
// body_size: 53
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b5364, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetTrackAngleByIndex(grhandle: Integer; aindex: Integer; var aangle:
   Float): Boolean */

bool __stdcall GroupGetTrackAngleByIndex(int grhandle,int aindex,float *aangle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar1 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    *aangle = 0.0;
  }
  else {
    uVar1 = FUN_007b5364(iVar3,aindex,aangle);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006650e8
// name:      GroupGetTrackColsByIndex
// signature: DWS-native: function GroupGetTrackColsByIndex(grhandle: Integer; aindex: Integer; var acols: Integer): Boolean
// body_size: 53
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b53c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetTrackColsByIndex(grhandle: Integer; aindex: Integer; var acols:
   Integer): Boolean */

bool __stdcall GroupGetTrackColsByIndex(int grhandle,int aindex,int *acols)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar1 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    *acols = 0;
  }
  else {
    uVar1 = FUN_007b53c0(iVar3,aindex,acols);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00665048
// name:      GroupGetTrackPositionByIndex
// signature: DWS-native: function GroupGetTrackPositionByIndex(grhandle: Integer; aindex: Integer; var ax, az: Float): Boolean
// body_size: 101
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b52ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetTrackPositionByIndex(grhandle: Integer; aindex: Integer; var ax, az:
   Float): Boolean */

bool __stdcall GroupGetTrackPositionByIndex(int grhandle,int aindex,float *ax,float az)

{
  undefined4 uVar1;
  int iVar2;
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined1 local_5;
  
  *ax = 0.0;
  *(undefined4 *)az = 0;
  local_5 = 0;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    local_14 = *(float *)PTR_DAT_008fc308;
    local_10 = *(undefined4 *)(PTR_DAT_008fc308 + 4);
    local_c = *(undefined4 *)(PTR_DAT_008fc308 + 8);
    local_5 = FUN_007b52ec(iVar2,aindex,&local_14);
    *ax = local_14;
    *(undefined4 *)az = local_c;
  }
  return (bool)local_5;
}


// ====================================================================== //
// addr:      00665120
// name:      GroupGetTrackPositionCount
// signature: DWS-native: function GroupGetTrackPositionCount(grhandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b5424, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GroupGetTrackPositionCount(grhandle: Integer): Integer */

int __stdcall GroupGetTrackPositionCount(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b5424();
  }
  return iVar2;
}


