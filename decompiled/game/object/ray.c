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
//   callees: FUN_00710238, FUN_008233f4, GetDMScriptRoot


/* DWS-native: function GameObjectRayCast(x: Float; z: Float): Integer */

int __stdcall GameObjectRayCast(float x,float z)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)(iVar1 + 0x5c) + 0x48))();
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = GetDMScriptRoot();
  FUN_008233f4(uVar2,*(undefined4 *)(iVar1 + 0x5c),extraout_ECX,z,x);
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(iVar1 + 0x5c) + 0xc);
}


// --- GameObjectRayCastByRadius  @006aaaec  body=68  c=0/3 ---
//   callees: FUN_00710238, FUN_008231c0, GetDMScriptRoot


/* DWS-native: function GameObjectRayCastByRadius(x, y, radius: Float): Integer */

int __stdcall GameObjectRayCastByRadius(float x,float y,float radius)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)(iVar1 + 0x5c) + 0x48))();
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = GetDMScriptRoot();
  FUN_008231c0(uVar2,*(undefined4 *)(iVar1 + 0x5c),extraout_ECX,radius,y,x);
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(iVar1 + 0x5c) + 0xc);
}


// --- GameObjectRayCastMouseRay  @006aab30  body=163  c=0/7 ---
//   callees: FUN_004a215c, FUN_004ca428, FUN_00710238, FUN_00717620, FUN_0082176c, GetCameraManager, GetDMScriptRoot


/* DWS-native: function GameObjectRayCastMouseRay: Integer */

int __stdcall GameObjectRayCastMouseRay(void)

{
  int iVar1;
  undefined4 uVar2;
  undefined1 *puVar3;
  undefined4 uStack_38;
  undefined4 uStack_34;
  undefined4 uStack_30;
  undefined1 auStack_28 [12];
  undefined1 auStack_1c [12];
  undefined1 auStack_10 [16];
  
  iVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)(iVar1 + 0x5c) + 0x48))();
  iVar1 = GetDMScriptRoot();
  FUN_00717620(*(undefined4 *)(iVar1 + 0x4c),&uStack_38);
  FUN_004a215c(&uStack_38,auStack_28);
  puVar3 = auStack_28;
  iVar1 = GetDMScriptRoot();
  uVar2 = GetCameraManager(*(undefined4 *)(iVar1 + 0x4c));
  FUN_004ca428(uVar2,auStack_10);
  FUN_004a215c(auStack_10,auStack_1c);
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = GetDMScriptRoot();
  FUN_0082176c(uVar2,*(undefined4 *)(iVar1 + 0x5c),auStack_1c,puVar3);
  *(undefined4 *)PTR_DAT_008fc508 = uStack_38;
  *(undefined4 *)PTR_DAT_008fbe6c = uStack_34;
  *(undefined4 *)PTR_DAT_008fbf40 = uStack_30;
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(iVar1 + 0x5c) + 0xc);
}


// --- GetGameObjectRayCastAABBByHandle  @00652244  body=296  c=0/13 ---
//   callees: FUN_004a2144, FUN_004c4f10, FUN_004c5390, FUN_004c5798, FUN_004ca134, FUN_005624f4, FUN_005658f4, FUN_0056a530, ... +5 more


/* DWS-native: function GetGameObjectRayCastAABBByHandle(const gohnd: Integer; x1, y1, z1, x2, y2,
   z2: Float): Boolean */

bool __stdcall
GetGameObjectRayCastAABBByHandle(int gohnd,float x1,float y1,float z1,float x2,float y2,float z2)

{
  int iVar1;
  char cVar2;
  undefined1 uVar3;
  undefined4 uVar4;
  int *piVar5;
  int iVar6;
  undefined4 uVar7;
  undefined1 unaff_BL;
  undefined1 *puVar8;
  undefined1 local_f4 [64];
  undefined1 local_b4 [128];
  undefined1 local_34 [12];
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  uVar4 = GetDMScriptRoot();
  piVar5 = (int *)ValidateGameObjectHandle(uVar4,gohnd);
  if (piVar5 == (int *)0x0) {
    return (bool)unaff_BL;
  }
  cVar2 = _System_IsClass(piVar5[0x26],&DAT_0081eca4);
  if (cVar2 != '\0') {
    FUN_004a2144(local_10);
    FUN_004a2144(local_1c);
    if (*(char *)(piVar5[0x26] + 0x31) == '\x01') {
      FUN_0081f95c(piVar5[0x26],local_b4);
    }
    else {
      iVar1 = piVar5[0x29];
      if ((*(char *)(*(int *)(iVar1 + 0xa0) + 0xec) == '\x02') ||
         ((*(char *)(*(int *)(iVar1 + 0xa0) + 0xec) == '\0' &&
          (iVar6 = FUN_0056a530(iVar1), iVar6 < 2)))) {
        (**(code **)(*piVar5 + 0x5c))(piVar5,local_34);
      }
      else {
        puVar8 = local_28;
        uVar4 = FUN_005658f4(*(undefined4 *)(iVar1 + 0xa0),*(undefined4 *)(iVar1 + 0xa4));
        uVar7 = FUN_007c772c(piVar5);
        FUN_005624f4(uVar4,uVar7,local_34,puVar8);
      }
      FUN_004c5390(local_34,local_b4);
      FUN_004ca134(piVar5,local_f4);
      FUN_004c4f10(local_b4,local_f4);
    }
    uVar3 = FUN_004c5798(local_b4,local_10,local_1c);
    return (bool)uVar3;
  }
  return (bool)unaff_BL;
}


// --- GetGameObjectRayCastByIndex  @006aad74  body=48  c=0/2 ---
//   callees: FUN_0089df30, GetDMScriptRoot


/* DWS-native: function GetGameObjectRayCastByIndex(index: Integer): Integer */

int __stdcall GetGameObjectRayCastByIndex(int index)

{
  int iVar1;
  
  if ((-1 < index) && (iVar1 = GetDMScriptRoot(), index < *(int *)(*(int *)(iVar1 + 0x5c) + 0xc))) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0089df30(*(undefined4 *)(iVar1 + 0x5c),index);
    return iVar1;
  }
  return 0;
}


// --- GetGameObjectRayCastCount  @006aada4  body=12  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGameObjectRayCastCount(): Integer */

int __stdcall GetGameObjectRayCastCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(iVar1 + 0x5c) + 0xc);
}


// --- GetGameObjectRayCastCustAABBByHandle  @0065236c  body=175  c=0/7 ---
//   callees: FUN_004a2144, FUN_004c4f10, FUN_004c5390, FUN_004c5798, FUN_004ca134, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRayCastCustAABBByHandle(const hnd: Integer; x1, y1, z1, x2, y2,
   z2, minx, miny, minz, maxx, maxy, maxz: Float): Boolean */

bool __stdcall
GetGameObjectRayCastCustAABBByHandle
          (int hnd,float x1,float y1,float z1,float x2,float y2,float z2,float minx,float miny,
          float minz,float maxx,float maxy,float maxz)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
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
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,hnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_004a2144(local_28);
    FUN_004a2144(local_34);
    local_1c = minx;
    local_18 = miny;
    local_14 = minz;
    local_10 = maxx;
    local_c = maxy;
    local_8 = maxz;
    FUN_004c5390(&local_1c,local_b4);
    FUN_004ca134(iVar3,local_f4);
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
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (iVar3 == 0) {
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
  undefined4 uVar1;
  int iVar2;
  bool bVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 == 0) {
    bVar3 = false;
  }
  else {
    bVar3 = *(short *)(iVar2 + 0x112) != 0;
  }
  return bVar3;
}


// --- GetGameObjectRayCastNotifyStateByHandle  @00652800  body=83  c=0/5 ---
//   callees: FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer): String */

char * __stdcall GetGameObjectRayCastNotifyStateByHandle(int gohnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,in_stack_00000008);
  if ((iVar3 != 0) &&
     (cVar1 = FUN_00846754(*(int *)(iVar3 + 200),*(undefined4 *)(*(int *)(iVar3 + 200) + 0x1c)),
     cVar1 != '\0')) {
    pcVar4 = (char *)_System_LStrAsg(gohnd,*(undefined4 *)
                                            (*(int *)(*(int *)(iVar3 + 200) + 0x1c) + 0x48));
    return pcVar4;
  }
  pcVar4 = (char *)_System_LStrClr(gohnd);
  return pcVar4;
}


// --- GetGameObjectRayCastUsingTLFByHandle  @00652740  body=66  c=0/3 ---
//   callees: FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectRayCastUsingTLFByHandle(int gohnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if ((iVar3 != 0) &&
     (cVar1 = FUN_00846754(*(int *)(iVar3 + 200),*(undefined4 *)(*(int *)(iVar3 + 200) + 0x1c)),
     cVar1 != '\0')) {
    return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar3 + 200) + 0x1c) + 0x44);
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
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_00846754(*(int *)(iVar3 + 200),*(undefined4 *)(*(int *)(iVar3 + 200) + 0x1c));
    if (cVar1 != '\0') {
      *(bool *)(*(int *)(*(int *)(iVar3 + 200) + 0x1c) + 0xd) = val;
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
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    if (mode) {
      *(int *)(iVar2 + 0x114) = iVar2;
      *(code **)(iVar2 + 0x110) = FUN_007cf4dc;
    }
    else {
      *(undefined4 *)(iVar2 + 0x110) = 0;
      *(undefined4 *)(iVar2 + 0x114) = 0;
    }
  }
  return;
}


// --- SetGameObjectRayCastNotifyStateByHandle  @00652854  body=108  c=0/6 ---
//   callees: FUN_004058b0, FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetGameObjectRayCastNotifyStateByHandle(const gohnd: Integer; val: String)
    */

void __stdcall SetGameObjectRayCastNotifyStateByHandle(int gohnd,char *val)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  
  puStack_10 = (undefined1 *)0x652861;
  FUN_004058b0(val);
  puStack_14 = &LAB_006528c0;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  puStack_10 = &stack0xfffffffc;
  uVar3 = GetDMScriptRoot();
  iVar4 = ValidateGameObjectHandle(uVar3,gohnd);
  if (iVar4 != 0) {
    cVar2 = FUN_00846754(*(int *)(iVar4 + 200),*(undefined4 *)(*(int *)(iVar4 + 200) + 0x1c));
    if (cVar2 != '\0') {
      _System_LStrAsg(*(int *)(*(int *)(iVar4 + 200) + 0x1c) + 0x48,val);
    }
  }
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006528c7;
  puStack_14 = (undefined1 *)0x6528bf;
  _System_LStrClr(&val,uStack_18,puVar1);
  return;
}


// --- SetGameObjectRayCastUsingTLFByHandle  @00652784  body=124  c=0/3 ---
//   callees: FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectRayCastUsingTLFByHandle(const gohnd: Integer; val: Boolean) */

void __stdcall SetGameObjectRayCastUsingTLFByHandle(int gohnd,bool val)

{
  int iVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = ValidateGameObjectHandle(uVar3,gohnd);
  if (iVar4 != 0) {
    cVar2 = FUN_00846754(*(int *)(iVar4 + 200),*(undefined4 *)(*(int *)(iVar4 + 200) + 0x1c));
    if (cVar2 != '\0') {
      *(bool *)(*(int *)(*(int *)(iVar4 + 200) + 0x1c) + 0x44) = val;
      iVar1 = *(int *)(*(int *)(iVar4 + 200) + 0x1c);
      if (((*(char *)(iVar1 + 0xc) == '\0') || (*(char *)(iVar1 + 0xd) == '\0')) ||
         (*(char *)(iVar1 + 0x44) == '\0')) {
        *(undefined4 *)(iVar4 + 0x110) = 0;
        *(undefined4 *)(iVar4 + 0x114) = 0;
      }
      else {
        *(int *)(iVar4 + 0x114) = iVar4;
        *(code **)(iVar4 + 0x110) = FUN_007cf4f4;
      }
    }
  }
  return;
}


