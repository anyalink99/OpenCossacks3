// =============================================================== //
// Bucket: game/object/switch
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   GameObjectSwitchToAnimationCyclesBlendByHandle               @ 0064f9ac  body=142, callers=0
//   GameObjectSwitchToAnimationCyclesBlendDefaultByHandle        @ 0064fd64  body=110, callers=0
//   GameObjectSwitchToAnimationCyclesByHandle                    @ 0064f540  body=65, callers=0
//   GameObjectSwitchToAnimationCyclesDefaultByHandle             @ 0064f734  body=42, callers=0
//   GameObjectSwitchToFBAnimationCyclesBlendByHandle             @ 0064fad8  body=142, callers=0
//   GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle      @ 0064fe4c  body=110, callers=0
//   GameObjectSwitchToFBAnimationCyclesByHandle                  @ 0064f6bc  body=65, callers=0
//   GameObjectSwitchToFBAnimationCyclesDefaultByHandle           @ 0064f7fc  body=38, callers=0
//   GameObjectSwitchToFrameAnimationBlendByHandle                @ 0064f89c  body=113, callers=0
//   GameObjectSwitchToFrameAnimationByHandle                     @ 0064f4c0  body=43, callers=0
//   GameObjectSwitchToStateByHandle                              @ 00648134  body=82, callers=0
//   GameObjectSwitchToTreeAnimationCyclesBlendByHandle           @ 0064fc30  body=186, callers=0
//   GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle    @ 0064ff38  body=114, callers=0
//   GameObjectSwitchToTreeAnimationCyclesByHandle                @ 0064f600  body=104, callers=0
//   GameObjectSwitchToTreeAnimationCyclesDefaultByHandle         @ 0064f798  body=46, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0064f9ac
// name:      GameObjectSwitchToAnimationCyclesBlendByHandle
// signature: DWS-native: procedure GameObjectSwitchToAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)
// body_size: 142
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086fb08, GetDMScriptRoot
// ====================================================================== //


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
  undefined4 uVar4;
  int iVar5;
  undefined4 uVar6;
  
  uVar4 = GetDMScriptRoot();
  iVar5 = FUN_00706090(uVar4,gohnd);
  if (iVar5 != 0) {
    if (randomcycles) {
      uVar4 = 2;
    }
    else {
      uVar4 = 1;
    }
    if (randomframe) {
      uVar6 = 2;
    }
    else {
      uVar6 = 1;
    }
    iVar1 = *(int *)(iVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086fb08(*(undefined4 *)(iVar5 + 0xd4),name,uVar4,uVar6);
    iVar5 = *(int *)(iVar5 + 0xa4);
    *(undefined4 *)(iVar5 + 0xc4) = uVar2;
    *(undefined4 *)(iVar5 + 0xc0) = uVar3;
  }
  return;
}


// ====================================================================== //
// addr:      0064fd64
// name:      GameObjectSwitchToAnimationCyclesBlendDefaultByHandle
// signature: DWS-native: procedure GameObjectSwitchToAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)
// body_size: 110
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086fb08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSwitchToAnimationCyclesBlendDefaultByHandle(const gohnd: Integer;
   const name: String; const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectSwitchToAnimationCyclesBlendDefaultByHandle
          (int gohnd,char *name,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohnd);
  if (iVar4 != 0) {
    iVar1 = *(int *)(iVar4 + 0xa4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086fb08(*(undefined4 *)(iVar4 + 0xd4),name,0,0);
    iVar4 = *(int *)(iVar4 + 0xa4);
    *(undefined4 *)(iVar4 + 0xc4) = uVar3;
    *(undefined4 *)(iVar4 + 0xc0) = uVar2;
  }
  return;
}


// ====================================================================== //
// addr:      0064f540
// name:      GameObjectSwitchToAnimationCyclesByHandle
// signature: DWS-native: procedure GameObjectSwitchToAnimationCyclesByHandle(gohandle: Integer; const name: String; randomcycles: Boolean; randomframe: Boolean)
// body_size: 65
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086fb08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSwitchToAnimationCyclesByHandle(gohandle: Integer; const name:
   String; randomcycles: Boolean; randomframe: Boolean) */

void __stdcall
GameObjectSwitchToAnimationCyclesByHandle
          (int gohandle,char *name,bool randomcycles,bool randomframe)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    if (randomcycles) {
      uVar1 = 2;
    }
    else {
      uVar1 = 1;
    }
    if (randomframe) {
      uVar3 = 2;
    }
    else {
      uVar3 = 1;
    }
    FUN_0086fb08(*(undefined4 *)(iVar2 + 0xd4),name,uVar1,uVar3);
  }
  return;
}


// ====================================================================== //
// addr:      0064f734
// name:      GameObjectSwitchToAnimationCyclesDefaultByHandle
// signature: DWS-native: procedure GameObjectSwitchToAnimationCyclesDefaultByHandle(gohandle: Integer; const name: String)
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086fb08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSwitchToAnimationCyclesDefaultByHandle(gohandle: Integer; const
   name: String) */

void __stdcall GameObjectSwitchToAnimationCyclesDefaultByHandle(int gohandle,char *name)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0086fb08(*(undefined4 *)(iVar2 + 0xd4),name,0,0);
  }
  return;
}


// ====================================================================== //
// addr:      0064fad8
// name:      GameObjectSwitchToFBAnimationCyclesBlendByHandle
// signature: DWS-native: procedure GameObjectSwitchToFBAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe: Boolean; const minframeblend, maxframeblend: Integer)
// body_size: 142
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086f770, GetDMScriptRoot
// ====================================================================== //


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
  undefined4 uVar4;
  int iVar5;
  undefined4 uVar6;
  
  uVar4 = GetDMScriptRoot();
  iVar5 = FUN_00706090(uVar4,gohnd);
  if (iVar5 != 0) {
    if (randomcycles) {
      uVar4 = 2;
    }
    else {
      uVar4 = 1;
    }
    if (randomframe) {
      uVar6 = 2;
    }
    else {
      uVar6 = 1;
    }
    iVar1 = *(int *)(iVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086f770(*(undefined4 *)(iVar5 + 0xd4),name,uVar4,uVar6);
    iVar5 = *(int *)(iVar5 + 0xa4);
    *(undefined4 *)(iVar5 + 0xc4) = uVar2;
    *(undefined4 *)(iVar5 + 0xc0) = uVar3;
  }
  return;
}


// ====================================================================== //
// addr:      0064fe4c
// name:      GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle
// signature: DWS-native: procedure GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)
// body_size: 110
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086f770, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle(const gohnd:
   Integer; const name: String; const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectSwitchToFBAnimationCyclesBlendDefaultByHandle
          (int gohnd,char *name,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohnd);
  if (iVar4 != 0) {
    iVar1 = *(int *)(iVar4 + 0xa4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086f770(*(undefined4 *)(iVar4 + 0xd4),name,0,0);
    iVar4 = *(int *)(iVar4 + 0xa4);
    *(undefined4 *)(iVar4 + 0xc4) = uVar3;
    *(undefined4 *)(iVar4 + 0xc0) = uVar2;
  }
  return;
}


// ====================================================================== //
// addr:      0064f6bc
// name:      GameObjectSwitchToFBAnimationCyclesByHandle
// signature: DWS-native: procedure GameObjectSwitchToFBAnimationCyclesByHandle(gohandle: Integer; const name: String; randomcycles: Boolean; randomframe: Boolean)
// body_size: 65
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086f770, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSwitchToFBAnimationCyclesByHandle(gohandle: Integer; const name:
   String; randomcycles: Boolean; randomframe: Boolean) */

void __stdcall
GameObjectSwitchToFBAnimationCyclesByHandle
          (int gohandle,char *name,bool randomcycles,bool randomframe)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    if (randomcycles) {
      uVar1 = 2;
    }
    else {
      uVar1 = 1;
    }
    if (randomframe) {
      uVar3 = 2;
    }
    else {
      uVar3 = 1;
    }
    FUN_0086f770(*(undefined4 *)(iVar2 + 0xd4),name,uVar1,uVar3);
  }
  return;
}


// ====================================================================== //
// addr:      0064f7fc
// name:      GameObjectSwitchToFBAnimationCyclesDefaultByHandle
// signature: DWS-native: procedure GameObjectSwitchToFBAnimationCyclesDefaultByHandle(gohandle: Integer; const name: String)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086f770, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSwitchToFBAnimationCyclesDefaultByHandle(gohandle: Integer; const
   name: String) */

void __stdcall GameObjectSwitchToFBAnimationCyclesDefaultByHandle(int gohandle,char *name)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  FUN_0086f770(*(undefined4 *)(iVar2 + 0xd4),name,0,0);
  return;
}


// ====================================================================== //
// addr:      0064f89c
// name:      GameObjectSwitchToFrameAnimationBlendByHandle
// signature: DWS-native: procedure GameObjectSwitchToFrameAnimationBlendByHandle(const gohnd: Integer; const name: String; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer)
// body_size: 113
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086fc3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSwitchToFrameAnimationBlendByHandle(const gohnd: Integer; const
   name: String; const randomframe, smooth: Boolean; const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectSwitchToFrameAnimationBlendByHandle
          (int gohnd,char *name,bool randomframe,bool smooth,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohnd);
  if (iVar4 != 0) {
    iVar1 = *(int *)(iVar4 + 0xa4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086fc3c(*(undefined4 *)(iVar4 + 0xd4),name,randomframe,
                 CONCAT31((int3)((uint)iVar1 >> 8),smooth));
    iVar4 = *(int *)(iVar4 + 0xa4);
    *(undefined4 *)(iVar4 + 0xc4) = uVar3;
    *(undefined4 *)(iVar4 + 0xc0) = uVar2;
  }
  return;
}


// ====================================================================== //
// addr:      0064f4c0
// name:      GameObjectSwitchToFrameAnimationByHandle
// signature: DWS-native: procedure GameObjectSwitchToFrameAnimationByHandle(gohandle: Integer; const frameanimationname: String; randomoffsetframeanimation: Boolean)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086fc3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSwitchToFrameAnimationByHandle(gohandle: Integer; const
   frameanimationname: String; randomoffsetframeanimation: Boolean) */

void __stdcall
GameObjectSwitchToFrameAnimationByHandle
          (int gohandle,char *frameanimationname,bool randomoffsetframeanimation)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0086fc3c(*(undefined4 *)(iVar2 + 0xd4),frameanimationname,randomoffsetframeanimation,1);
  }
  return;
}


// ====================================================================== //
// addr:      00648134
// name:      GameObjectSwitchToStateByHandle
// signature: DWS-native: procedure GameObjectSwitchToStateByHandle(gohandle: Integer; const statename: String)
// body_size: 82
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405498, FUN_00706090, FUN_007ca2fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSwitchToStateByHandle(gohandle: Integer; const statename: String)
    */

void __stdcall GameObjectSwitchToStateByHandle(int gohandle,char *statename)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_00648186;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  FUN_00405498(&local_8,statename);
  if (iVar3 != 0) {
    FUN_007ca2fc(iVar3,local_8);
  }
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0064818d;
  puStack_14 = (undefined1 *)0x648185;
  FUN_00405400(&local_8,uStack_18,puVar1);
  return;
}


// ====================================================================== //
// addr:      0064fc30
// name:      GameObjectSwitchToTreeAnimationCyclesBlendByHandle
// signature: DWS-native: procedure GameObjectSwitchToTreeAnimationCyclesBlendByHandle(const gohnd: Integer; const name: String; const randomcycles, randomframe, randomfbcycles, randomfbframe: Boolean; const minframeblend, maxframeblend: Integer)
// body_size: 186
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086f894, GetDMScriptRoot
// ====================================================================== //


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
  undefined4 uVar4;
  int iVar5;
  undefined4 uVar6;
  undefined3 uVar7;
  undefined1 local_6;
  undefined1 local_5;
  
  uVar4 = GetDMScriptRoot();
  iVar5 = FUN_00706090(uVar4,gohnd);
  if (iVar5 != 0) {
    if (randomcycles) {
      uVar4 = 2;
    }
    else {
      uVar4 = 1;
    }
    uVar7 = (undefined3)((uint)iVar5 >> 8);
    if (randomframe) {
      uVar6 = CONCAT31(uVar7,2);
    }
    else {
      uVar6 = CONCAT31(uVar7,1);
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
    iVar1 = *(int *)(iVar5 + 0xa4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    uVar7 = (undefined3)((uint)uVar6 >> 8);
    FUN_0086f894(*(undefined4 *)(iVar5 + 0xd4),name,uVar4,CONCAT31(uVar7,local_6),
                 CONCAT31(uVar7,local_5),uVar6);
    iVar5 = *(int *)(iVar5 + 0xa4);
    *(undefined4 *)(iVar5 + 0xc4) = uVar2;
    *(undefined4 *)(iVar5 + 0xc0) = uVar3;
  }
  return;
}


// ====================================================================== //
// addr:      0064ff38
// name:      GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle
// signature: DWS-native: procedure GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle(const gohnd: Integer; const name: String; const minframeblend, maxframeblend: Integer)
// body_size: 114
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086f894, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle(const gohnd:
   Integer; const name: String; const minframeblend, maxframeblend: Integer) */

void __stdcall
GameObjectSwitchToTreeAnimationCyclesBlendDefaultByHandle
          (int gohnd,char *name,int minframeblend,int maxframeblend)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohnd);
  if (iVar4 != 0) {
    iVar1 = *(int *)(iVar4 + 0xa4);
    uVar3 = *(undefined4 *)(iVar1 + 0xc4);
    uVar2 = *(undefined4 *)(iVar1 + 0xc0);
    *(int *)(iVar1 + 0xc4) = minframeblend;
    *(int *)(iVar1 + 0xc0) = maxframeblend;
    FUN_0086f894(*(undefined4 *)(iVar4 + 0xd4),name,0,0,0,0);
    iVar4 = *(int *)(iVar4 + 0xa4);
    *(undefined4 *)(iVar4 + 0xc4) = uVar3;
    *(undefined4 *)(iVar4 + 0xc0) = uVar2;
  }
  return;
}


// ====================================================================== //
// addr:      0064f600
// name:      GameObjectSwitchToTreeAnimationCyclesByHandle
// signature: DWS-native: procedure GameObjectSwitchToTreeAnimationCyclesByHandle(gohandle: Integer; const name: String; randomcycles: Boolean; randomframe: Boolean; randomfbcycles: Boolean; randomfbframe: Boolean)
// body_size: 104
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086f894, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSwitchToTreeAnimationCyclesByHandle(gohandle: Integer; const
   name: String; randomcycles: Boolean; randomframe: Boolean; randomfbcycles: Boolean;
   randomfbframe: Boolean) */

void __stdcall
GameObjectSwitchToTreeAnimationCyclesByHandle
          (int gohandle,char *name,bool randomcycles,bool randomframe,bool randomfbcycles,
          bool randomfbframe)

{
  undefined4 uVar1;
  int iVar2;
  undefined3 uVar4;
  undefined4 uVar3;
  undefined4 uVar5;
  undefined1 local_5;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    if (randomcycles) {
      uVar1 = 2;
    }
    else {
      uVar1 = 1;
    }
    if (randomframe) {
      uVar5 = 2;
    }
    else {
      uVar5 = 1;
    }
    uVar4 = (undefined3)((uint)iVar2 >> 8);
    if (randomfbcycles) {
      uVar3 = CONCAT31(uVar4,2);
    }
    else {
      uVar3 = CONCAT31(uVar4,1);
    }
    if (randomfbframe) {
      local_5 = 2;
    }
    else {
      local_5 = 1;
    }
    FUN_0086f894(*(undefined4 *)(iVar2 + 0xd4),name,uVar1,CONCAT31((int3)((uint)uVar3 >> 8),local_5)
                 ,uVar3,uVar5);
  }
  return;
}


// ====================================================================== //
// addr:      0064f798
// name:      GameObjectSwitchToTreeAnimationCyclesDefaultByHandle
// signature: DWS-native: procedure GameObjectSwitchToTreeAnimationCyclesDefaultByHandle(gohandle: Integer; const name: String)
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086f894, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectSwitchToTreeAnimationCyclesDefaultByHandle(gohandle: Integer;
   const name: String) */

void __stdcall GameObjectSwitchToTreeAnimationCyclesDefaultByHandle(int gohandle,char *name)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0086f894(*(undefined4 *)(iVar2 + 0xd4),name,0,0,0,0);
  }
  return;
}


