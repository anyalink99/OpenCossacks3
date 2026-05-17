// =============================================================== //
// Bucket: game/object/collision
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   GetGameObjectCollisionDetectionByHandle                      @ 0064d8a4  body=37, callers=0
//   GetGameObjectCollisionExecAsFuncByHandle                     @ 0064d520  body=45, callers=0
//   GetGameObjectCollisionInertiaByHandle                        @ 00651eec  body=34, callers=0
//   GetGameObjectCollisionMaskHeightByHandle                     @ 00657188  body=61, callers=0
//   GetGameObjectCollisionMaskReflectByHandle                    @ 00657224  body=61, callers=0
//   GetGameObjectCollisionMaskValueByHandle                      @ 006571c8  body=91, callers=0
//   GetGameObjectCollisionMaskWidthByHandle                      @ 00657148  body=61, callers=0
//   GetGameObjectCollisionPriorityByHandle                       @ 0065539c  body=33, callers=0
//   GetGameObjectCollisionRadiusByHandle                         @ 0064d6e8  body=45, callers=0
//   SetGameObjectCollisionDetectionByHandle                      @ 0064d8cc  body=38, callers=0
//   SetGameObjectCollisionExecAsFuncByHandle                     @ 0064d550  body=32, callers=0
//   SetGameObjectCollisionInertiaByHandle                        @ 00651f10  body=32, callers=0
//   SetGameObjectCollisionMaskReflectByHandle                    @ 00657264  body=60, callers=0
//   SetGameObjectCollisionPriorityByHandle                       @ 0065537c  body=32, callers=0
//   SetGameObjectCollisionRadiusByHandle                         @ 0064d9e4  body=32, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0064d8a4
// name:      GetGameObjectCollisionDetectionByHandle
// signature: DWS-native: function GetGameObjectCollisionDetectionByHandle(gohandle: Integer): Boolean
// body_size: 37
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCollisionDetectionByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectCollisionDetectionByHandle(int gohandle)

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
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x98) + 0x28);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0064d520
// name:      GetGameObjectCollisionExecAsFuncByHandle
// signature: DWS-native: function GetGameObjectCollisionExecAsFuncByHandle(hnd: integer): boolean
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ce4fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCollisionExecAsFuncByHandle(hnd: integer): boolean */

bool __stdcall GetGameObjectCollisionExecAsFuncByHandle(int hnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,hnd);
  if ((iVar3 != 0) && (cVar1 = FUN_007ce4fc(iVar3), cVar1 != '\0')) {
    return true;
  }
  return false;
}


// ====================================================================== //
// addr:      00651eec
// name:      GetGameObjectCollisionInertiaByHandle
// signature: DWS-native: function GetGameObjectCollisionInertiaByHandle(const gohandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCollisionInertiaByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectCollisionInertiaByHandle(int gohandle)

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
    uVar1 = *(undefined1 *)(iVar3 + 0x19c);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00657188
// name:      GetGameObjectCollisionMaskHeightByHandle
// signature: DWS-native: function GetGameObjectCollisionMaskHeightByHandle(const gohnd: Integer): Integer
// body_size: 61
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCollisionMaskHeightByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectCollisionMaskHeightByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (((iVar2 == 0) || (*(int *)(iVar2 + 0xd0) == 0)) || (*(int *)(*(int *)(iVar2 + 0xd0) + 8) == 0)
     ) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(*(int *)(iVar2 + 0xd0) + 8) + 0xc);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00657224
// name:      GetGameObjectCollisionMaskReflectByHandle
// signature: DWS-native: function GetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer): Boolean
// body_size: 61
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectCollisionMaskReflectByHandle(int gohnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (((iVar3 == 0) || (*(int *)(iVar3 + 0xd0) == 0)) || (*(int *)(*(int *)(iVar3 + 0xd0) + 8) == 0)
     ) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)(*(int *)(iVar3 + 0xd0) + 8) + 0x10);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006571c8
// name:      GetGameObjectCollisionMaskValueByHandle
// signature: DWS-native: function GetGameObjectCollisionMaskValueByHandle(const gohnd, row, col: Integer): Boolean
// body_size: 91
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0084a130, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCollisionMaskValueByHandle(const gohnd, row, col: Integer):
   Boolean */

bool __stdcall GetGameObjectCollisionMaskValueByHandle(int gohnd,int row,int col)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (((iVar3 == 0) || (*(int *)(iVar3 + 0xd0) == 0)) || (*(int *)(*(int *)(iVar3 + 0xd0) + 8) == 0)
     ) {
    uVar1 = 0;
  }
  else {
    iVar3 = *(int *)(*(int *)(iVar3 + 0xd0) + 8);
    if (*(char *)(iVar3 + 0x10) == '\0') {
      uVar1 = FUN_0084a130(iVar3,row,col);
    }
    else {
      uVar1 = FUN_0084a130(iVar3,row,*(int *)(iVar3 + 8) - col);
    }
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00657148
// name:      GetGameObjectCollisionMaskWidthByHandle
// signature: DWS-native: function GetGameObjectCollisionMaskWidthByHandle(const gohnd: Integer): Integer
// body_size: 61
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCollisionMaskWidthByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectCollisionMaskWidthByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (((iVar2 == 0) || (*(int *)(iVar2 + 0xd0) == 0)) || (*(int *)(*(int *)(iVar2 + 0xd0) + 8) == 0)
     ) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(*(int *)(iVar2 + 0xd0) + 8) + 8);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0065539c
// name:      GetGameObjectCollisionPriorityByHandle
// signature: DWS-native: function GetGameObjectCollisionPriorityByHandle(gohandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cfea4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCollisionPriorityByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectCollisionPriorityByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007cfea4();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064d6e8
// name:      GetGameObjectCollisionRadiusByHandle
// signature: DWS-native: function GetGameObjectCollisionRadiusByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cdacc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCollisionRadiusByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectCollisionRadiusByHandle(int gohandle)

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
    fVar3 = (float)FUN_007cdacc();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064d8cc
// name:      SetGameObjectCollisionDetectionByHandle
// signature: DWS-native: procedure SetGameObjectCollisionDetectionByHandle(gohandle: Integer; collisiondetection: Boolean)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0081fdcc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCollisionDetectionByHandle(gohandle: Integer;
   collisiondetection: Boolean) */

void __stdcall SetGameObjectCollisionDetectionByHandle(int gohandle,bool collisiondetection)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0081fdcc(*(undefined4 *)(iVar2 + 0x98),collisiondetection);
  }
  return;
}


// ====================================================================== //
// addr:      0064d550
// name:      SetGameObjectCollisionExecAsFuncByHandle
// signature: DWS-native: procedure SetGameObjectCollisionExecAsFuncByHandle(hnd: integer; val: boolean)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007ce50c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCollisionExecAsFuncByHandle(hnd: integer; val: boolean) */

void __stdcall SetGameObjectCollisionExecAsFuncByHandle(int hnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if (iVar2 != 0) {
    FUN_007ce50c(iVar2,val);
  }
  return;
}


// ====================================================================== //
// addr:      00651f10
// name:      SetGameObjectCollisionInertiaByHandle
// signature: DWS-native: procedure SetGameObjectCollisionInertiaByHandle(const gohandle: Integer; collisioninertia: Boolean)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cfa24, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCollisionInertiaByHandle(const gohandle: Integer;
   collisioninertia: Boolean) */

void __stdcall SetGameObjectCollisionInertiaByHandle(int gohandle,bool collisioninertia)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007cfa24(iVar2,collisioninertia);
  }
  return;
}


// ====================================================================== //
// addr:      00657264
// name:      SetGameObjectCollisionMaskReflectByHandle
// signature: DWS-native: procedure SetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer; val: Boolean)
// body_size: 60
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer; val:
   Boolean) */

void __stdcall SetGameObjectCollisionMaskReflectByHandle(int gohnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (((iVar2 != 0) && (*(int *)(iVar2 + 0xd0) != 0)) && (*(int *)(*(int *)(iVar2 + 0xd0) + 8) != 0)
     ) {
    *(bool *)(*(int *)(*(int *)(iVar2 + 0xd0) + 8) + 0x10) = val;
  }
  return;
}


// ====================================================================== //
// addr:      0065537c
// name:      SetGameObjectCollisionPriorityByHandle
// signature: DWS-native: procedure SetGameObjectCollisionPriorityByHandle(gohandle: Integer; aprior: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cfebc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCollisionPriorityByHandle(gohandle: Integer; aprior: Integer)
    */

void __stdcall SetGameObjectCollisionPriorityByHandle(int gohandle,int aprior)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007cfebc(iVar2,aprior);
  }
  return;
}


// ====================================================================== //
// addr:      0064d9e4
// name:      SetGameObjectCollisionRadiusByHandle
// signature: DWS-native: procedure SetGameObjectCollisionRadiusByHandle(gohandle: Integer; r: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cdaf8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCollisionRadiusByHandle(gohandle: Integer; r: Float) */

void __stdcall SetGameObjectCollisionRadiusByHandle(int gohandle,float r)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007cdaf8();
  }
  return;
}


