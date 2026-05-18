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
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = pTVar2->collision_data[0x28];
  }
  return (bool)uVar1;
}


// --- GetGameObjectCollisionExecAsFuncByHandle  @0064d520  body=45  c=0/3 ---
//   callees: FUN_007ce4fc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionExecAsFuncByHandle(hnd: integer): boolean */

bool __stdcall GetGameObjectCollisionExecAsFuncByHandle(int hnd)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,hnd);
  if ((pTVar2 != (TGameObject *)0x0) && (cVar1 = FUN_007ce4fc(pTVar2), cVar1 != '\0')) {
    return true;
  }
  return false;
}


// --- GetGameObjectCollisionInertiaByHandle  @00651eec  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionInertiaByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectCollisionInertiaByHandle(int gohandle)

{
  byte bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    bVar1 = 0;
  }
  else {
    bVar1 = pTVar2->collision_inertia;
  }
  return (bool)bVar1;
}


// --- GetGameObjectCollisionMaskHeightByHandle  @00657188  body=61  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionMaskHeightByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectCollisionMaskHeightByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (((pTVar1 == (TGameObject *)0x0) || (*(int *)&pTVar1->field_0xd0 == 0)) ||
     (*(int *)(*(int *)&pTVar1->field_0xd0 + 8) == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(*(int *)&pTVar1->field_0xd0 + 8) + 0xc);
  }
  return iVar2;
}


// --- GetGameObjectCollisionMaskReflectByHandle  @00657224  body=61  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectCollisionMaskReflectByHandle(int gohnd)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (((pTVar2 == (TGameObject *)0x0) || (*(int *)&pTVar2->field_0xd0 == 0)) ||
     (*(int *)(*(int *)&pTVar2->field_0xd0 + 8) == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)(*(int *)&pTVar2->field_0xd0 + 8) + 0x10);
  }
  return (bool)uVar1;
}


// --- GetGameObjectCollisionMaskValueByHandle  @006571c8  body=91  c=0/3 ---
//   callees: FUN_0084a130, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionMaskValueByHandle(const gohnd, row, col: Integer):
   Boolean */

bool __stdcall GetGameObjectCollisionMaskValueByHandle(int gohnd,int row,int col)

{
  int iVar1;
  undefined1 uVar2;
  DMScriptRoot *root;
  TGameObject *pTVar3;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (((pTVar3 == (TGameObject *)0x0) || (*(int *)&pTVar3->field_0xd0 == 0)) ||
     (*(int *)(*(int *)&pTVar3->field_0xd0 + 8) == 0)) {
    uVar2 = 0;
  }
  else {
    iVar1 = *(int *)(*(int *)&pTVar3->field_0xd0 + 8);
    if (*(char *)(iVar1 + 0x10) == '\0') {
      uVar2 = FUN_0084a130(iVar1,row,col);
    }
    else {
      uVar2 = FUN_0084a130(iVar1,row,*(int *)(iVar1 + 8) - col);
    }
  }
  return (bool)uVar2;
}


// --- GetGameObjectCollisionMaskWidthByHandle  @00657148  body=61  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionMaskWidthByHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectCollisionMaskWidthByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (((pTVar1 == (TGameObject *)0x0) || (*(int *)&pTVar1->field_0xd0 == 0)) ||
     (*(int *)(*(int *)&pTVar1->field_0xd0 + 8) == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(*(int *)&pTVar1->field_0xd0 + 8) + 8);
  }
  return iVar2;
}


// --- GetGameObjectCollisionPriorityByHandle  @0065539c  body=33  c=0/3 ---
//   callees: FUN_007cfea4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCollisionPriorityByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectCollisionPriorityByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007cfea4();
  }
  return iVar2;
}


// --- GetGameObjectCollisionRadiusByHandle  @0064d6e8  body=45  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetCollisionRadius


/* DWS-native: function GetGameObjectCollisionRadiusByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectCollisionRadiusByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)_TGameObject_GetCollisionRadius();
  }
  return fVar2;
}


// --- SetGameObjectCollisionDetectionByHandle  @0064d8cc  body=38  c=0/3 ---
//   callees: FUN_0081fdcc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCollisionDetectionByHandle(gohandle: Integer;
   collisiondetection: Boolean) */

void __stdcall SetGameObjectCollisionDetectionByHandle(int gohandle,bool collisiondetection)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_0081fdcc(pTVar1->collision_data,collisiondetection);
  }
  return;
}


// --- SetGameObjectCollisionExecAsFuncByHandle  @0064d550  body=32  c=0/3 ---
//   callees: FUN_007ce50c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCollisionExecAsFuncByHandle(hnd: integer; val: boolean) */

void __stdcall SetGameObjectCollisionExecAsFuncByHandle(int hnd,bool val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,hnd);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007ce50c(pTVar1,val);
  }
  return;
}


// --- SetGameObjectCollisionInertiaByHandle  @00651f10  body=32  c=0/3 ---
//   callees: FUN_007cfa24, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCollisionInertiaByHandle(const gohandle: Integer;
   collisioninertia: Boolean) */

void __stdcall SetGameObjectCollisionInertiaByHandle(int gohandle,bool collisioninertia)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007cfa24(pTVar1,collisioninertia);
  }
  return;
}


// --- SetGameObjectCollisionMaskReflectByHandle  @00657264  body=60  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCollisionMaskReflectByHandle(const gohnd: Integer; val:
   Boolean) */

void __stdcall SetGameObjectCollisionMaskReflectByHandle(int gohnd,bool val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (((pTVar1 != (TGameObject *)0x0) && (*(int *)&pTVar1->field_0xd0 != 0)) &&
     (*(int *)(*(int *)&pTVar1->field_0xd0 + 8) != 0)) {
    *(bool *)(*(int *)(*(int *)&pTVar1->field_0xd0 + 8) + 0x10) = val;
  }
  return;
}


// --- SetGameObjectCollisionPriorityByHandle  @0065537c  body=32  c=0/3 ---
//   callees: FUN_007cfebc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCollisionPriorityByHandle(gohandle: Integer; aprior: Integer)
    */

void __stdcall SetGameObjectCollisionPriorityByHandle(int gohandle,int aprior)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007cfebc(pTVar1,aprior);
  }
  return;
}


// --- SetGameObjectCollisionRadiusByHandle  @0064d9e4  body=32  c=0/3 ---
//   callees: FUN_007cdaf8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCollisionRadiusByHandle(gohandle: Integer; r: Float) */

void __stdcall SetGameObjectCollisionRadiusByHandle(int gohandle,float r)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007cdaf8();
  }
  return;
}


