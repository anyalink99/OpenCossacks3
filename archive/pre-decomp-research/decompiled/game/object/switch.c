// =============================================================== //
// Bucket: game/object/switch
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   GameObjectSwitchToAnimationCyclesBlendByHandle               @ 0064f9ac  body=142, c=0/3
//   GameObjectSwitchToAnimationCyclesBlendDefaultByHandle        @ 0064fd64  body=110, c=0/3
//   GameObjectSwitchToAnimationCyclesByHandle                    @ 0064f540  body=65, c=0/3
//   GameObjectSwitchToAnimationCyclesDefaultByHandle             @ 0064f734  body=42, c=0/3
//   GameObjectSwitchToFBAnimationCyclesBlendByHandle             @ 0064fad8  body=142, c=0/3
//   GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle      @ 0064fe4c  body=110, c=0/3
//   GameObjectSwitchToFBAnimationCyclesByHandle                  @ 0064f6bc  body=65, c=0/3
//   GameObjectSwitchToFBAnimationCyclesDefaultByHandle           @ 0064f7fc  body=38, c=0/3
//   GameObjectSwitchToFrameAnimationBlendByHandle                @ 0064f89c  body=113, c=0/3
//   GameObjectSwitchToFrameAnimationByHandle                     @ 0064f4c0  body=43, c=0/3
//   GameObjectSwitchToStateByHandle                              @ 00648134  body=82, c=0/5
//   GameObjectSwitchToTreeAnimationCyclesBlendByHandle           @ 0064fc30  body=186, c=0/3
//   GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle    @ 0064ff38  body=114, c=0/3
//   GameObjectSwitchToTreeAnimationCyclesByHandle                @ 0064f600  body=104, c=0/3
//   GameObjectSwitchToTreeAnimationCyclesDefaultByHandle         @ 0064f798  body=46, c=0/3
//
// =============================================================== //

// --- GameObjectSwitchToAnimationCyclesBlendByHandle  @0064f9ac  body=142  c=0/3 ---
//   callees: FUN_0086fb08, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSwitchToAnimationCyclesBlendByHandle(const gohnd: Integer; const
   name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend:
   Integer) */

void __stdcall
GameObjectSwitchToAnimationCyclesBlendByHandle
          (int gohnd,char *name,bool randomcycles,bool randomframe,int minframeblend,
          int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  DMScriptRoot *root;
  TGameObject *pTVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  
  root = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar4 != (TGameObject *)0x0) {
    if (randomcycles) {
      uVar6 = 2;
    }
    else {
      uVar6 = 1;
    }
    if (randomframe) {
      uVar5 = 2;
    }
    else {
      uVar5 = 1;
    }
    iVar1 = *(int *)&pTVar4->field_0xa4;
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086fb08(*(undefined4 *)&pTVar4->field_0xd4,name,uVar6,uVar5);
    iVar1 = *(int *)&pTVar4->field_0xa4;
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// --- GameObjectSwitchToAnimationCyclesBlendDefaultByHandle  @0064fd64  body=110  c=0/3 ---
//   callees: FUN_0086fb08, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSwitchToAnimationCyclesBlendDefaultByHandle(const gohnd: Integer;
   const name: String; const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectSwitchToAnimationCyclesBlendDefaultByHandle
          (int gohnd,char *name,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  DMScriptRoot *root;
  TGameObject *pTVar4;
  
  root = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar4 != (TGameObject *)0x0) {
    iVar1 = *(int *)&pTVar4->field_0xa4;
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086fb08(*(undefined4 *)&pTVar4->field_0xd4,name,0,0);
    iVar1 = *(int *)&pTVar4->field_0xa4;
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// --- GameObjectSwitchToAnimationCyclesByHandle  @0064f540  body=65  c=0/3 ---
//   callees: FUN_0086fb08, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSwitchToAnimationCyclesByHandle(gohandle: Integer; const name:
   String; randomcycles: Boolean; randomframe: Boolean) */

void __stdcall
GameObjectSwitchToAnimationCyclesByHandle
          (int gohandle,char *name,bool randomcycles,bool randomframe)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    if (randomcycles) {
      uVar3 = 2;
    }
    else {
      uVar3 = 1;
    }
    if (randomframe) {
      uVar2 = 2;
    }
    else {
      uVar2 = 1;
    }
    FUN_0086fb08(*(undefined4 *)&pTVar1->field_0xd4,name,uVar3,uVar2);
  }
  return;
}


// --- GameObjectSwitchToAnimationCyclesDefaultByHandle  @0064f734  body=42  c=0/3 ---
//   callees: FUN_0086fb08, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSwitchToAnimationCyclesDefaultByHandle(gohandle: Integer; const
   name: String) */

void __stdcall GameObjectSwitchToAnimationCyclesDefaultByHandle(int gohandle,char *name)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_0086fb08(*(undefined4 *)&pTVar1->field_0xd4,name,0,0);
  }
  return;
}


// --- GameObjectSwitchToFBAnimationCyclesBlendByHandle  @0064fad8  body=142  c=0/3 ---
//   callees: FUN_0086f770, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSwitchToFBAnimationCyclesBlendByHandle(const gohnd: Integer;
   const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend:
   Integer) */

void __stdcall
GameObjectSwitchToFBAnimationCyclesBlendByHandle
          (int gohnd,char *name,bool randomcycles,bool randomframe,int minframeblend,
          int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  DMScriptRoot *root;
  TGameObject *pTVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  
  root = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar4 != (TGameObject *)0x0) {
    if (randomcycles) {
      uVar6 = 2;
    }
    else {
      uVar6 = 1;
    }
    if (randomframe) {
      uVar5 = 2;
    }
    else {
      uVar5 = 1;
    }
    iVar1 = *(int *)&pTVar4->field_0xa4;
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086f770(*(undefined4 *)&pTVar4->field_0xd4,name,uVar6,uVar5);
    iVar1 = *(int *)&pTVar4->field_0xa4;
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// --- GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle  @0064fe4c  body=110  c=0/3 ---
//   callees: FUN_0086f770, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle(const gohnd:
   Integer; const name: String; const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle
          (int gohnd,char *name,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  DMScriptRoot *root;
  TGameObject *pTVar4;
  
  root = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar4 != (TGameObject *)0x0) {
    iVar1 = *(int *)&pTVar4->field_0xa4;
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086f770(*(undefined4 *)&pTVar4->field_0xd4,name,0,0);
    iVar1 = *(int *)&pTVar4->field_0xa4;
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// --- GameObjectSwitchToFBAnimationCyclesByHandle  @0064f6bc  body=65  c=0/3 ---
//   callees: FUN_0086f770, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSwitchToFBAnimationCyclesByHandle(gohandle: Integer; const name:
   String; randomcycles: Boolean; randomframe: Boolean) */

void __stdcall
GameObjectSwitchToFBAnimationCyclesByHandle
          (int gohandle,char *name,bool randomcycles,bool randomframe)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    if (randomcycles) {
      uVar3 = 2;
    }
    else {
      uVar3 = 1;
    }
    if (randomframe) {
      uVar2 = 2;
    }
    else {
      uVar2 = 1;
    }
    FUN_0086f770(*(undefined4 *)&pTVar1->field_0xd4,name,uVar3,uVar2);
  }
  return;
}


// --- GameObjectSwitchToFBAnimationCyclesDefaultByHandle  @0064f7fc  body=38  c=0/3 ---
//   callees: FUN_0086f770, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSwitchToFBAnimationCyclesDefaultByHandle(gohandle: Integer; const
   name: String) */

void __stdcall GameObjectSwitchToFBAnimationCyclesDefaultByHandle(int gohandle,char *name)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  FUN_0086f770(*(undefined4 *)&pTVar1->field_0xd4,name,0,0);
  return;
}


// --- GameObjectSwitchToFrameAnimationBlendByHandle  @0064f89c  body=113  c=0/3 ---
//   callees: FUN_0086fc3c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSwitchToFrameAnimationBlendByHandle(const gohnd: Integer; const
   name: String; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectSwitchToFrameAnimationBlendByHandle
          (int gohnd,char *name,bool randomframe,bool smooth,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  DMScriptRoot *root;
  TGameObject *pTVar4;
  
  root = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar4 != (TGameObject *)0x0) {
    iVar1 = *(int *)&pTVar4->field_0xa4;
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086fc3c(*(undefined4 *)&pTVar4->field_0xd4,name,randomframe,
                 CONCAT31((int3)((uint)iVar1 >> 8),smooth));
    iVar1 = *(int *)&pTVar4->field_0xa4;
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// --- GameObjectSwitchToFrameAnimationByHandle  @0064f4c0  body=43  c=0/3 ---
//   callees: FUN_0086fc3c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSwitchToFrameAnimationByHandle(gohandle: Integer; const
   frameanimationname: String; randomoffsetframeanimation: Boolean) */

void __stdcall
GameObjectSwitchToFrameAnimationByHandle
          (int gohandle,char *frameanimationname,bool randomoffsetframeanimation)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_0086fc3c(*(undefined4 *)&pTVar1->field_0xd4,frameanimationname,randomoffsetframeanimation,1)
    ;
  }
  return;
}


// --- GameObjectSwitchToStateByHandle  @00648134  body=82  c=0/5 ---
//   callees: FUN_007ca2fc, GetDMScriptRoot, ValidateGameObjectHandle, _System_IntfCopy, _System_LStrClr


/* DWS-native: procedure GameObjectSwitchToStateByHandle(gohandle: Integer; const statename: String)
    */

void __stdcall GameObjectSwitchToStateByHandle(int gohandle,char *statename)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_00648186;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  _System_IntfCopy(&local_8,statename);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007ca2fc(pTVar1,local_8);
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0064818d;
  puStack_14 = (undefined1 *)0x648185;
  _System_LStrClr(&local_8);
  return;
}


// --- GameObjectSwitchToTreeAnimationCyclesBlendByHandle  @0064fc30  body=186  c=0/3 ---
//   callees: FUN_0086f894, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSwitchToTreeAnimationCyclesBlendByHandle(const gohnd: Integer;
   const name: String; const randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean;
   const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectSwitchToTreeAnimationCyclesBlendByHandle
          (int gohnd,char *name,bool randomcycles,bool randomframe,bool randomfbcycles,
          bool randomfbframe,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  DMScriptRoot *root;
  TGameObject *pTVar4;
  undefined4 uVar5;
  undefined3 uVar6;
  undefined4 uVar7;
  undefined1 local_6;
  undefined1 local_5;
  
  root = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar4 != (TGameObject *)0x0) {
    if (randomcycles) {
      uVar7 = 2;
    }
    else {
      uVar7 = 1;
    }
    uVar6 = (undefined3)((uint)pTVar4 >> 8);
    if (randomframe) {
      uVar5 = CONCAT31(uVar6,2);
    }
    else {
      uVar5 = CONCAT31(uVar6,1);
    }
    if (randomfbcycles) {
      local_5 = 2;
    }
    else {
      local_5 = 1;
    }
    if (randomfbframe) {
      local_6 = 2;
    }
    else {
      local_6 = 1;
    }
    iVar1 = *(int *)&pTVar4->field_0xa4;
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    uVar6 = (undefined3)((uint)uVar5 >> 8);
    FUN_0086f894(*(undefined4 *)&pTVar4->field_0xd4,name,uVar7,CONCAT31(uVar6,local_6),
                 CONCAT31(uVar6,local_5),uVar5);
    iVar1 = *(int *)&pTVar4->field_0xa4;
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// --- GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle  @0064ff38  body=114  c=0/3 ---
//   callees: FUN_0086f894, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle(const gohnd:
   Integer; const name: String; const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle
          (int gohnd,char *name,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  DMScriptRoot *root;
  TGameObject *pTVar4;
  
  root = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar4 != (TGameObject *)0x0) {
    iVar1 = *(int *)&pTVar4->field_0xa4;
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086f894(*(undefined4 *)&pTVar4->field_0xd4,name,0,0,0,0);
    iVar1 = *(int *)&pTVar4->field_0xa4;
    *(undefined4 *)(iVar1 + 0xc4) = uVar2;
    *(undefined4 *)(iVar1 + 0xc0) = uVar3;
  }
  return;
}


// --- GameObjectSwitchToTreeAnimationCyclesByHandle  @0064f600  body=104  c=0/3 ---
//   callees: FUN_0086f894, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSwitchToTreeAnimationCyclesByHandle(gohandle: Integer; const
   name: String; randomcycles: Boolean; randomframe: Boolean; randomfbcycles: Boolean;
   randomfbframe: Boolean) */

void __stdcall
GameObjectSwitchToTreeAnimationCyclesByHandle
          (int gohandle,char *name,bool randomcycles,bool randomframe,bool randomfbcycles,
          bool randomfbframe)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined3 uVar3;
  undefined4 uVar2;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined1 local_5;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    if (randomcycles) {
      uVar5 = 2;
    }
    else {
      uVar5 = 1;
    }
    if (randomframe) {
      uVar4 = 2;
    }
    else {
      uVar4 = 1;
    }
    uVar3 = (undefined3)((uint)pTVar1 >> 8);
    if (randomfbcycles) {
      uVar2 = CONCAT31(uVar3,2);
    }
    else {
      uVar2 = CONCAT31(uVar3,1);
    }
    if (randomfbframe) {
      local_5 = 2;
    }
    else {
      local_5 = 1;
    }
    FUN_0086f894(*(undefined4 *)&pTVar1->field_0xd4,name,uVar5,
                 CONCAT31((int3)((uint)uVar2 >> 8),local_5),uVar2,uVar4);
  }
  return;
}


// --- GameObjectSwitchToTreeAnimationCyclesDefaultByHandle  @0064f798  body=46  c=0/3 ---
//   callees: FUN_0086f894, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectSwitchToTreeAnimationCyclesDefaultByHandle(gohandle: Integer;
   const name: String) */

void __stdcall GameObjectSwitchToTreeAnimationCyclesDefaultByHandle(int gohandle,char *name)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_0086f894(*(undefined4 *)&pTVar1->field_0xd4,name,0,0,0,0);
  }
  return;
}


