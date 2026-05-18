// =============================================================== //
// Bucket: game/object/collision
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   GetGameObjectCollisionDetectionByHandle                      @ 0064d8a4  body=37, c=0/2
//   GetGameObjectCollisionExecAsFuncByHandle                     @ 0064d520  body=45, c=0/3
//   GetGameObjectCollisionInertiaByHandle                        @ 00651eec  body=34, c=0/2
//   GetGameObjectCollisionMaskHeightByHandle                     @ 00657188  body=61, c=0/2
//   GetGameObjectCollisionMaskReflectByHandle                    @ 00657224  body=61, c=0/2
//   GetGameObjectCollisionMaskValueByHandle                      @ 006571c8  body=91, c=0/3
//   GetGameObjectCollisionMaskWidthByHandle                      @ 00657148  body=61, c=0/2
//   GetGameObjectCollisionPriorityByHandle                       @ 0065539c  body=33, c=0/3
//   GetGameObjectCollisionRadiusByHandle                         @ 0064d6e8  body=45, c=0/3
//   SetGameObjectCollisionDetectionByHandle                      @ 0064d8cc  body=38, c=0/3
//   SetGameObjectCollisionExecAsFuncByHandle                     @ 0064d550  body=32, c=0/3
//   SetGameObjectCollisionInertiaByHandle                        @ 00651f10  body=32, c=0/3
//   SetGameObjectCollisionMaskReflectByHandle                    @ 00657264  body=60, c=0/2
//   SetGameObjectCollisionPriorityByHandle                       @ 0065537c  body=32, c=0/3
//   SetGameObjectCollisionRadiusByHandle                         @ 0064d9e4  body=32, c=0/3
//
// =============================================================== //

// --- GetGameObjectCollisionDetectionByHandle  @0064d8a4  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionDetectionByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectCollisionDetectionByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x98) + 0x28);
  }
  return (bool)uVar1;
}


// --- GetGameObjectCollisionExecAsFuncByHandle  @0064d520  body=45  c=0/3 ---
//   callees: FUN_007ce4fc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionExecAsFuncByHandle(hnd: integer): boolean */

bool __stdcall GetGameObjectCollisionExecAsFuncByHandle(int hnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,hnd);
  if ((iVar3 != 0) && (cVar1 = FUN_007ce4fc(iVar3), cVar1 != '\0')) {
    return true;
  }
  return false;
}


// --- GetGameObjectCollisionInertiaByHandle  @00651eec  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionInertiaByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectCollisionInertiaByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x19c);
  }
  return (bool)uVar1;
}


// --- GetGameObjectCollisionMaskHeightByHandle  @00657188  body=61  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionMaskHeightByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectCollisionMaskHeightByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohnd);
  if (((iVar2 == 0) || (*(int *)(iVar2 + 0xd0) == 0)) || (*(int *)(*(int *)(iVar2 + 0xd0) + 8) == 0)
     ) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(*(int *)(iVar2 + 0xd0) + 8) + 0xc);
  }
  return iVar2;
}


// --- GetGameObjectCollisionMaskReflectByHandle  @00657224  body=61  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectCollisionMaskReflectByHandle(int gohnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (((iVar3 == 0) || (*(int *)(iVar3 + 0xd0) == 0)) || (*(int *)(*(int *)(iVar3 + 0xd0) + 8) == 0)
     ) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)(*(int *)(iVar3 + 0xd0) + 8) + 0x10);
  }
  return (bool)uVar1;
}


// --- GetGameObjectCollisionMaskValueByHandle  @006571c8  body=91  c=0/3 ---
//   callees: FUN_0084a130, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionMaskValueByHandle(const gohnd, row, col: Integer):
   Boolean */

bool __stdcall GetGameObjectCollisionMaskValueByHandle(int gohnd,int row,int col)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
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


// --- GetGameObjectCollisionMaskWidthByHandle  @00657148  body=61  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionMaskWidthByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectCollisionMaskWidthByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohnd);
  if (((iVar2 == 0) || (*(int *)(iVar2 + 0xd0) == 0)) || (*(int *)(*(int *)(iVar2 + 0xd0) + 8) == 0)
     ) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(*(int *)(iVar2 + 0xd0) + 8) + 8);
  }
  return iVar2;
}


// --- GetGameObjectCollisionPriorityByHandle  @0065539c  body=33  c=0/3 ---
//   callees: FUN_007cfea4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionPriorityByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectCollisionPriorityByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007cfea4();
  }
  return iVar2;
}


// --- GetGameObjectCollisionRadiusByHandle  @0064d6e8  body=45  c=0/3 ---
//   callees: FUN_007cdacc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionRadiusByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectCollisionRadiusByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_007cdacc();
  }
  return fVar3;
}


// --- SetGameObjectCollisionDetectionByHandle  @0064d8cc  body=38  c=0/3 ---
//   callees: FUN_0081fdcc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCollisionDetectionByHandle(gohandle: Integer;
   collisiondetection: Boolean) */

void __stdcall SetGameObjectCollisionDetectionByHandle(int gohandle,bool collisiondetection)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0081fdcc(*(undefined4 *)(iVar2 + 0x98),collisiondetection);
  }
  return;
}


// --- SetGameObjectCollisionExecAsFuncByHandle  @0064d550  body=32  c=0/3 ---
//   callees: FUN_007ce50c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCollisionExecAsFuncByHandle(hnd: integer; val: boolean) */

void __stdcall SetGameObjectCollisionExecAsFuncByHandle(int hnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,hnd);
  if (iVar2 != 0) {
    FUN_007ce50c(iVar2,val);
  }
  return;
}


// --- SetGameObjectCollisionInertiaByHandle  @00651f10  body=32  c=0/3 ---
//   callees: FUN_007cfa24, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCollisionInertiaByHandle(const gohandle: Integer;
   collisioninertia: Boolean) */

void __stdcall SetGameObjectCollisionInertiaByHandle(int gohandle,bool collisioninertia)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007cfa24(iVar2,collisioninertia);
  }
  return;
}


// --- SetGameObjectCollisionMaskReflectByHandle  @00657264  body=60  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer; val:
   Boolean) */

void __stdcall SetGameObjectCollisionMaskReflectByHandle(int gohnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohnd);
  if (((iVar2 != 0) && (*(int *)(iVar2 + 0xd0) != 0)) && (*(int *)(*(int *)(iVar2 + 0xd0) + 8) != 0)
     ) {
    *(bool *)(*(int *)(*(int *)(iVar2 + 0xd0) + 8) + 0x10) = val;
  }
  return;
}


// --- SetGameObjectCollisionPriorityByHandle  @0065537c  body=32  c=0/3 ---
//   callees: FUN_007cfebc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCollisionPriorityByHandle(gohandle: Integer; aprior: Integer)
    */

void __stdcall SetGameObjectCollisionPriorityByHandle(int gohandle,int aprior)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007cfebc(iVar2,aprior);
  }
  return;
}


// --- SetGameObjectCollisionRadiusByHandle  @0064d9e4  body=32  c=0/3 ---
//   callees: FUN_007cdaf8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCollisionRadiusByHandle(gohandle: Integer; r: Float) */

void __stdcall SetGameObjectCollisionRadiusByHandle(int gohandle,float r)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007cdaf8();
  }
  return;
}


