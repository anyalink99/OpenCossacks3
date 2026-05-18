// =============================================================== //
// Bucket: game/object/bv
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GetGameObjectBVRayCastIntersectEnabledByHandle               @ 00655d94  body=35, c=0/3
//   GetGameObjectBVTestEnabledByHandle                           @ 00655308  body=33, c=0/3
//   GetGameObjectBVTestShpereRadiusByHandle                      @ 0065534c  body=45, c=0/3
//   GetGameObjectBVUseTrackNodeByHandle                          @ 00655dfc  body=58, c=0/3
//   SetGameObjectBVRayCastIntersectEnabledByHandle               @ 00655db8  body=68, c=0/3
//   SetGameObjectBVTestEnabledByHandle                           @ 006552e8  body=32, c=0/3
//   SetGameObjectBVTestShpereRadiusByHandle                      @ 0065532c  body=32, c=0/3
//   SetGameObjectBVUseTrackNodeByHandle                          @ 00655e38  body=57, c=0/3
//
// =============================================================== //

// --- GetGameObjectBVRayCastIntersectEnabledByHandle  @00655d94  body=35  c=0/3 ---
//   callees: FUN_007cd02c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer):
   Boolean */

bool __stdcall GetGameObjectBVRayCastIntersectEnabledByHandle(int gohandle)

{
  undefined *root;
  int iVar1;
  undefined1 unaff_BL;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 != 0) {
    unaff_BL = FUN_007cd02c();
  }
  return (bool)unaff_BL;
}


// --- GetGameObjectBVTestEnabledByHandle  @00655308  body=33  c=0/3 ---
//   callees: FUN_007cd0d0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectBVTestEnabledByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectBVTestEnabledByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined *root;
  int iVar2;
  
  root = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(root,gohandle);
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007cd0d0();
  }
  return (bool)uVar1;
}


// --- GetGameObjectBVTestShpereRadiusByHandle  @0065534c  body=45  c=0/3 ---
//   callees: FUN_007cd104, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectBVTestShpereRadiusByHandle(int gohandle)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_007cd104();
  }
  return fVar2;
}


// --- GetGameObjectBVUseTrackNodeByHandle  @00655dfc  body=58  c=0/3 ---
//   callees: FUN_007cd02c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectBVUseTrackNodeByHandle(int gohandle)

{
  char cVar1;
  undefined *root;
  int iVar2;
  
  root = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(root,gohandle);
  if ((iVar2 != 0) && (cVar1 = FUN_007cd02c(iVar2), cVar1 != '\0')) {
    return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar2 + 200) + 0x1c) + 0x85);
  }
  return false;
}


// --- SetGameObjectBVRayCastIntersectEnabledByHandle  @00655db8  body=68  c=0/3 ---
//   callees: FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectBVRayCastIntersectEnabledByHandle(const gohandle: Integer;
   const cenabled: Boolean) */

void __stdcall SetGameObjectBVRayCastIntersectEnabledByHandle(int gohandle,bool cenabled)

{
  char cVar1;
  undefined *root;
  int iVar2;
  
  root = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(root,gohandle);
  if (iVar2 != 0) {
    cVar1 = FUN_00846754(*(int *)(iVar2 + 200),*(undefined4 *)(*(int *)(iVar2 + 200) + 0x1c));
    if (cVar1 != '\0') {
      *(bool *)(*(int *)(*(int *)(iVar2 + 200) + 0x1c) + 0x84) = cenabled;
    }
  }
  return;
}


// --- SetGameObjectBVTestEnabledByHandle  @006552e8  body=32  c=0/3 ---
//   callees: FUN_007cd140, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectBVTestEnabledByHandle(gohandle: Integer; val: Boolean) */

void __stdcall SetGameObjectBVTestEnabledByHandle(int gohandle,bool val)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 != 0) {
    FUN_007cd140(iVar1,val);
  }
  return;
}


// --- SetGameObjectBVTestShpereRadiusByHandle  @0065532c  body=32  c=0/3 ---
//   callees: FUN_007cd170, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectBVTestShpereRadiusByHandle(gohandle: Integer; val: Float) */

void __stdcall SetGameObjectBVTestShpereRadiusByHandle(int gohandle,float val)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 != 0) {
    FUN_007cd170();
  }
  return;
}


// --- SetGameObjectBVUseTrackNodeByHandle  @00655e38  body=57  c=0/3 ---
//   callees: FUN_007cd02c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectBVUseTrackNodeByHandle(const gohandle: Integer; const
   cbvusetracknode: Boolean) */

void __stdcall SetGameObjectBVUseTrackNodeByHandle(int gohandle,bool cbvusetracknode)

{
  char cVar1;
  undefined *root;
  int iVar2;
  
  root = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(root,gohandle);
  if (iVar2 != 0) {
    cVar1 = FUN_007cd02c(iVar2);
    if (cVar1 != '\0') {
      *(bool *)(*(int *)(*(int *)(iVar2 + 200) + 0x1c) + 0x85) = cbvusetracknode;
    }
  }
  return;
}


