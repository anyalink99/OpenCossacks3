// =============================================================== //
// Bucket: game/object/ray
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   GameObjectRayCast                                            @ 006aaaa8  body=65, c=0/3
//   GameObjectRayCastByRadius                                    @ 006aaaec  body=68, c=0/3
//   GameObjectRayCastMouseRay                                    @ 006aab30  body=163, c=0/7
//   GetGameObjectRayCastAABBByHandle                             @ 00652244  body=296, c=0/13
//   GetGameObjectRayCastByIndex                                  @ 006aad74  body=48, c=0/2
//   GetGameObjectRayCastCount                                    @ 006aada4  body=12, c=0/1
//   GetGameObjectRayCastCustAABBByHandle                         @ 0065236c  body=175, c=0/7
//   GetGameObjectRayCastIntersectEnabledByHandle                 @ 00651f30  body=33, c=0/3
//   GetGameObjectRayCastNormalizeFrameChangedByHandle            @ 00650a88  body=39, c=0/2
//   GetGameObjectRayCastNotifyStateByHandle                      @ 00652800  body=83, c=0/5
//   GetGameObjectRayCastUsingTLFByHandle                         @ 00652740  body=66, c=0/3
//   SetGameObjectRayCastIntersectEnabledByHandle                 @ 00651f54  body=65, c=0/3
//   SetGameObjectRayCastNormalizeFrameChangedByHandle            @ 006509e8  body=62, c=0/2
//   SetGameObjectRayCastNotifyStateByHandle                      @ 00652854  body=108, c=0/6
//   SetGameObjectRayCastUsingTLFByHandle                         @ 00652784  body=124, c=0/3
//
// =============================================================== //

// --- GameObjectRayCast  @006aaaa8  body=65  c=0/3 ---
//   callees: FUN_008233f4, GetDMScriptRoot, GetSoundManager


/* DWS-native: function GameObjectRayCast(x: Float; z: Float): Integer */

int __stdcall GameObjectRayCast(float x,float z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)&pDVar1->field_0x5c + 0x48))();
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
  pDVar1 = GetDMScriptRoot();
  FUN_008233f4(puVar2,*(undefined4 *)&pDVar1->field_0x5c,extraout_ECX,z,x);
  pDVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)&pDVar1->field_0x5c + 0xc);
}


// --- GameObjectRayCastByRadius  @006aaaec  body=68  c=0/3 ---
//   callees: FUN_008231c0, GetDMScriptRoot, GetSoundManager


/* DWS-native: function GameObjectRayCastByRadius(x, y, radius: Float): Integer */

int __stdcall GameObjectRayCastByRadius(float x,float y,float radius)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)&pDVar1->field_0x5c + 0x48))();
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
  pDVar1 = GetDMScriptRoot();
  FUN_008231c0(puVar2,*(undefined4 *)&pDVar1->field_0x5c,extraout_ECX,radius,y,x);
  pDVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)&pDVar1->field_0x5c + 0xc);
}


// --- GameObjectRayCastMouseRay  @006aab30  body=163  c=0/7 ---
//   callees: FUN_004a215c, FUN_004ca428, FUN_00717620, FUN_0082176c, GetCameraManager, GetDMScriptRoot, GetSoundManager


/* DWS-native: function GameObjectRayCastMouseRay: Integer */

int __stdcall GameObjectRayCastMouseRay(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined1 *puVar3;
  undefined4 uStack_38;
  undefined4 uStack_34;
  undefined4 uStack_30;
  undefined1 auStack_28 [12];
  undefined1 auStack_1c [12];
  undefined1 auStack_10 [16];
  
  pDVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)&pDVar1->field_0x5c + 0x48))();
  pDVar1 = GetDMScriptRoot();
  FUN_00717620(pDVar1->submanager,&uStack_38);
  FUN_004a215c(&uStack_38,auStack_28);
  puVar3 = auStack_28;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_004ca428(puVar2,auStack_10);
  FUN_004a215c(auStack_10,auStack_1c);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
  pDVar1 = GetDMScriptRoot();
  FUN_0082176c(puVar2,*(undefined4 *)&pDVar1->field_0x5c,auStack_1c,puVar3);
  *(undefined4 *)PTR_DAT_008fc508 = uStack_38;
  *(undefined4 *)PTR_DAT_008fbe6c = uStack_34;
  *(undefined4 *)PTR_DAT_008fbf40 = uStack_30;
  pDVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)&pDVar1->field_0x5c + 0xc);
}


// --- GetGameObjectRayCastAABBByHandle  @00652244  body=296  c=0/13 ---
//   callees: FUN_004c4f10, FUN_004c5390, FUN_004c5798, FUN_004ca134, FUN_005624f4, FUN_005658f4, FUN_0056a530, FUN_007c772c, ... +5 more


/* DWS-native: function GetGameObjectRayCastAABBByHandle(const gohnd: Integer; x1, y1, z1, x2, y2,
   z2: Float): Boolean */

bool __stdcall
GetGameObjectRayCastAABBByHandle(int gohnd,float x1,float y1,float z1,float x2,float y2,float z2)

{
  int iVar1;
  bool bVar2;
  undefined1 uVar3;
  DMScriptRoot *root;
  TGameObject *pTVar4;
  int iVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined1 unaff_BL;
  undefined1 *puVar8;
  undefined1 local_f4 [64];
  undefined1 local_b4 [128];
  undefined1 local_34 [12];
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar4 == (TGameObject *)0x0) {
    return (bool)unaff_BL;
  }
  bVar2 = _System_IsClass(pTVar4->collision_data,&DAT_0081eca4);
  if (bVar2) {
    _Vector_Init3Reversed(local_10);
    _Vector_Init3Reversed(local_1c);
    if (pTVar4->collision_data[0x31] == '\x01') {
      FUN_0081f95c(pTVar4->collision_data,local_b4);
    }
    else {
      iVar1 = *(int *)&pTVar4->field_0xa4;
      if ((*(char *)(*(int *)(iVar1 + 0xa0) + 0xec) == '\x02') ||
         ((*(char *)(*(int *)(iVar1 + 0xa0) + 0xec) == '\0' &&
          (iVar5 = FUN_0056a530(iVar1), iVar5 < 2)))) {
        (**(code **)&pTVar4->vtable->field_0x5c)(pTVar4,local_34);
      }
      else {
        puVar8 = local_28;
        uVar6 = FUN_005658f4(*(undefined4 *)(iVar1 + 0xa0),*(undefined4 *)(iVar1 + 0xa4));
        uVar7 = FUN_007c772c(pTVar4);
        FUN_005624f4(uVar6,uVar7,local_34,puVar8);
      }
      FUN_004c5390(local_34,local_b4);
      FUN_004ca134(pTVar4,local_f4);
      FUN_004c4f10(local_b4,local_f4);
    }
    uVar3 = FUN_004c5798(local_b4,local_10,local_1c);
    return (bool)uVar3;
  }
  return (bool)unaff_BL;
}


// --- GetGameObjectRayCastByIndex  @006aad74  body=48  c=0/2 ---
//   callees: GetDMScriptRoot, _Collection_GetItem


/* DWS-native: function GetGameObjectRayCastByIndex(index: Integer): Integer */

int __stdcall GetGameObjectRayCastByIndex(int index)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  if ((-1 < index) &&
     (pDVar1 = GetDMScriptRoot(), index < *(int *)(*(int *)&pDVar1->field_0x5c + 0xc))) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = _Collection_GetItem(*(TCollection_Internal **)&pDVar1->field_0x5c,index);
    return (int)puVar2;
  }
  return 0;
}


// --- GetGameObjectRayCastCount  @006aada4  body=12  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGameObjectRayCastCount(): Integer */

int __stdcall GetGameObjectRayCastCount(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)&pDVar1->field_0x5c + 0xc);
}


// --- GetGameObjectRayCastCustAABBByHandle  @0065236c  body=175  c=0/7 ---
//   callees: FUN_004c4f10, FUN_004c5390, FUN_004c5798, FUN_004ca134, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init3Reversed


/* DWS-native: function GetGameObjectRayCastCustAABBByHandle(const hnd: Integer; x1, y1, z1, x2, y2,
   z2, minx, miny, minz, maxx, maxy, maxz: Float): Boolean */

bool __stdcall
GetGameObjectRayCastCustAABBByHandle
          (int hnd,float x1,float y1,float z1,float x2,float y2,float z2,float minx,float miny,
          float minz,float maxx,float maxy,float maxz)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined1 local_f4 [64];
  undefined1 local_b4 [128];
  undefined1 local_34 [12];
  undefined1 local_28 [12];
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,hnd);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    _Vector_Init3Reversed(local_28);
    _Vector_Init3Reversed(local_34);
    local_1c = minx;
    local_18 = miny;
    local_14 = minz;
    local_10 = maxx;
    local_c = maxy;
    local_8 = maxz;
    FUN_004c5390(&local_1c,local_b4);
    FUN_004ca134(pTVar2,local_f4);
    FUN_004c4f10(local_b4,local_f4);
    uVar1 = FUN_004c5798(local_b4,local_28,local_34);
  }
  return (bool)uVar1;
}


// --- GetGameObjectRayCastIntersectEnabledByHandle  @00651f30  body=33  c=0/3 ---
//   callees: FUN_007ccff8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer): Boolean
    */

bool __stdcall GetGameObjectRayCastIntersectEnabledByHandle(int gohnd)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007ccff8();
  }
  return (bool)uVar1;
}


// --- GetGameObjectRayCastNormalizeFrameChangedByHandle  @00650a88  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle: Integer):
   Boolean */

bool __stdcall GetGameObjectRayCastNormalizeFrameChangedByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  bool bVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    bVar2 = false;
  }
  else {
    bVar2 = *(short *)&pTVar1->field_0x112 != 0;
  }
  return bVar2;
}


// --- GetGameObjectRayCastNotifyStateByHandle  @00652800  body=83  c=0/5 ---
//   callees: FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer): String */

char * __stdcall GetGameObjectRayCastNotifyStateByHandle(int gohnd)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  char *pcVar3;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if ((pTVar2 != (TGameObject *)0x0) &&
     (cVar1 = FUN_00846754(pTVar2->sync_wrapper,*(undefined4 *)(pTVar2->sync_wrapper + 0x1c)),
     cVar1 != '\0')) {
    _System_LStrAsg((char **)gohnd,*(char **)(*(int *)(pTVar2->sync_wrapper + 0x1c) + 0x48));
    return (char *)gohnd;
  }
  pcVar3 = _System_LStrClr((char **)gohnd);
  return pcVar3;
}


// --- GetGameObjectRayCastUsingTLFByHandle  @00652740  body=66  c=0/3 ---
//   callees: FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectRayCastUsingTLFByHandle(int gohnd)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar2 != (TGameObject *)0x0) &&
     (cVar1 = FUN_00846754(pTVar2->sync_wrapper,*(undefined4 *)(pTVar2->sync_wrapper + 0x1c)),
     cVar1 != '\0')) {
    return (bool)*(undefined1 *)(*(int *)(pTVar2->sync_wrapper + 0x1c) + 0x44);
  }
  return false;
}


// --- SetGameObjectRayCastIntersectEnabledByHandle  @00651f54  body=65  c=0/3 ---
//   callees: FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectRayCastIntersectEnabledByHandle(const gohnd: Integer; val:
   Boolean) */

void __stdcall SetGameObjectRayCastIntersectEnabledByHandle(int gohnd,bool val)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    cVar1 = FUN_00846754(pTVar2->sync_wrapper,*(undefined4 *)(pTVar2->sync_wrapper + 0x1c));
    if (cVar1 != '\0') {
      *(bool *)(*(int *)(pTVar2->sync_wrapper + 0x1c) + 0xd) = val;
    }
  }
  return;
}


// --- SetGameObjectRayCastNormalizeFrameChangedByHandle  @006509e8  body=62  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectRayCastNormalizeFrameChangedByHandle(gohandle: Integer; mode:
   Boolean) */

void __stdcall SetGameObjectRayCastNormalizeFrameChangedByHandle(int gohandle,bool mode)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    if (mode) {
      *(TGameObject **)&pTVar1->field_0x114 = pTVar1;
      *(code **)&pTVar1->field_0x110 = FUN_007cf4dc;
    }
    else {
      *(undefined4 *)&pTVar1->field_0x110 = 0;
      *(undefined4 *)&pTVar1->field_0x114 = 0;
    }
  }
  return;
}


// --- SetGameObjectRayCastNotifyStateByHandle  @00652854  body=108  c=0/6 ---
//   callees: FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAddRef, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer; val: String)
    */

void __stdcall SetGameObjectRayCastNotifyStateByHandle(int gohnd,char *val)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  
  puStack_10 = (undefined1 *)0x652861;
  _System_LStrAddRef(val);
  puStack_14 = &LAB_006528c0;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  puStack_10 = &stack0xfffffffc;
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    cVar1 = FUN_00846754(pTVar2->sync_wrapper,*(undefined4 *)(pTVar2->sync_wrapper + 0x1c));
    if (cVar1 != '\0') {
      _System_LStrAsg((char **)(*(int *)(pTVar2->sync_wrapper + 0x1c) + 0x48),val);
    }
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006528c7;
  puStack_14 = (undefined1 *)0x6528bf;
  _System_LStrClr(&val);
  return;
}


// --- SetGameObjectRayCastUsingTLFByHandle  @00652784  body=124  c=0/3 ---
//   callees: FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer; val: Boolean) */

void __stdcall SetGameObjectRayCastUsingTLFByHandle(int gohnd,bool val)

{
  int iVar1;
  char cVar2;
  DMScriptRoot *root;
  TGameObject *pTVar3;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar3 != (TGameObject *)0x0) {
    cVar2 = FUN_00846754(pTVar3->sync_wrapper,*(undefined4 *)(pTVar3->sync_wrapper + 0x1c));
    if (cVar2 != '\0') {
      *(bool *)(*(int *)(pTVar3->sync_wrapper + 0x1c) + 0x44) = val;
      iVar1 = *(int *)(pTVar3->sync_wrapper + 0x1c);
      if (((*(char *)(iVar1 + 0xc) == '\0') || (*(char *)(iVar1 + 0xd) == '\0')) ||
         (*(char *)(iVar1 + 0x44) == '\0')) {
        *(undefined4 *)&pTVar3->field_0x110 = 0;
        *(undefined4 *)&pTVar3->field_0x114 = 0;
      }
      else {
        *(TGameObject **)&pTVar3->field_0x114 = pTVar3;
        *(code **)&pTVar3->field_0x110 = FUN_007cf4f4;
      }
    }
  }
  return;
}


