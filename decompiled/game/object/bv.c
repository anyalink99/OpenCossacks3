// =============================================================== //
// Bucket: game/object/bv
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GetGameObjectBVRayCastIntersectEnabledByHandle               @ 00655d94  body=35, callers=0
//   GetGameObjectBVTestEnabledByHandle                           @ 00655308  body=33, callers=0
//   GetGameObjectBVTestShpereRadiusByHandle                      @ 0065534c  body=45, callers=0
//   GetGameObjectBVUseTrackNodeByHandle                          @ 00655dfc  body=58, callers=0
//   SetGameObjectBVRayCastIntersectEnabledByHandle               @ 00655db8  body=68, callers=0
//   SetGameObjectBVTestEnabledByHandle                           @ 006552e8  body=32, callers=0
//   SetGameObjectBVTestShpereRadiusByHandle                      @ 0065532c  body=32, callers=0
//   SetGameObjectBVUseTrackNodeByHandle                          @ 00655e38  body=57, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00655d94
// name:      GetGameObjectBVRayCastIntersectEnabledByHandle
// signature: DWS-native: function GetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer): Boolean
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cd02c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer):
   Boolean */

bool __stdcall GetGameObjectBVRayCastIntersectEnabledByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    unaff_BL = FUN_007cd02c();
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00655308
// name:      GetGameObjectBVTestEnabledByHandle
// signature: DWS-native: function GetGameObjectBVTestEnabledByHandle(gohandle: Integer): Boolean
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cd0d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectBVTestEnabledByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectBVTestEnabledByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007cd0d0();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0065534c
// name:      GetGameObjectBVTestShpereRadiusByHandle
// signature: DWS-native: function GetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cd104, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectBVTestShpereRadiusByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_007cd104();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00655dfc
// name:      GetGameObjectBVUseTrackNodeByHandle
// signature: DWS-native: function GetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer): Boolean
// body_size: 58
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cd02c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectBVUseTrackNodeByHandle(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if ((iVar3 != 0) && (cVar1 = FUN_007cd02c(iVar3), cVar1 != '\0')) {
    return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar3 + 200) + 0x1c) + 0x85);
  }
  return false;
}


// ====================================================================== //
// addr:      00655db8
// name:      SetGameObjectBVRayCastIntersectEnabledByHandle
// signature: DWS-native: procedure SetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer; const cenabled: Boolean)
// body_size: 68
// callers (0): (none)
// callees (3): FUN_00706090, FUN_00846754, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer;
   const cenabled: Boolean) */

void __stdcall SetGameObjectBVRayCastIntersectEnabledByHandle(int gohandle,bool cenabled)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    cVar1 = FUN_00846754(*(int *)(iVar3 + 200),*(undefined4 *)(*(int *)(iVar3 + 200) + 0x1c));
    if (cVar1 != '\0') {
      *(bool *)(*(int *)(*(int *)(iVar3 + 200) + 0x1c) + 0x84) = cenabled;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006552e8
// name:      SetGameObjectBVTestEnabledByHandle
// signature: DWS-native: procedure SetGameObjectBVTestEnabledByHandle(gohandle: Integer; val: Boolean)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cd140, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectBVTestEnabledByHandle(gohandle: Integer; val: Boolean) */

void __stdcall SetGameObjectBVTestEnabledByHandle(int gohandle,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007cd140(iVar2,val);
  }
  return;
}


// ====================================================================== //
// addr:      0065532c
// name:      SetGameObjectBVTestShpereRadiusByHandle
// signature: DWS-native: procedure SetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer; val: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cd170, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer; val: Float) */

void __stdcall SetGameObjectBVTestShpereRadiusByHandle(int gohandle,float val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007cd170();
  }
  return;
}


// ====================================================================== //
// addr:      00655e38
// name:      SetGameObjectBVUseTrackNodeByHandle
// signature: DWS-native: procedure SetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer; const cbvusetracknode: Boolean)
// body_size: 57
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cd02c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer; const
   cbvusetracknode: Boolean) */

void __stdcall SetGameObjectBVUseTrackNodeByHandle(int gohandle,bool cbvusetracknode)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    cVar1 = FUN_007cd02c(iVar3);
    if (cVar1 != '\0') {
      *(bool *)(*(int *)(*(int *)(iVar3 + 200) + 0x1c) + 0x85) = cbvusetracknode;
    }
  }
  return;
}


