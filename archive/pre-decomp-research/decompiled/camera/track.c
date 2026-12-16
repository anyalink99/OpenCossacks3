// =============================================================== //
// Bucket: camera/track
// Functions: 24
// =============================================================== //
//
// Table of contents:
//   AddCameraTrack                                               @ 005ff850  body=50, c=0/4
//   AddCameraTrackPoint                                          @ 005ff884  body=138, c=0/5
//   CameraTrackClear                                             @ 005ff1d0  body=44, c=0/4
//   CameraTrackListClear                                         @ 005ff1b0  body=30, c=0/3
//   DeleteCameraTrack                                            @ 005ff1fc  body=39, c=0/3
//   DeleteCameraTrackPointByIndex                                @ 005ff224  body=47, c=0/4
//   GetCameraTrackIndexByName                                    @ 005ff294  body=61, c=0/4
//   GetCameraTrackListCount                                      @ 005ff18c  body=36, c=0/3
//   GetCameraTrackListEnable                                     @ 005ff08c  body=31, c=0/2
//   GetCameraTrackMovementMode                                   @ 005ff128  body=65, c=0/6
//   GetCameraTrackNameByIndex                                    @ 005ff254  body=63, c=0/5
//   GetCameraTrackSmooth                                         @ 005ffb30  body=54, c=0/3
//   GetCameraTrackSmoothLocalMoveTime                            @ 005ffba8  body=64, c=0/4
//   GetCameraTrackSmoothMoveTime                                 @ 005ffb68  body=64, c=0/4
//   SetCameraTrackAccelerationFactor                             @ 005ff9a0  body=45, c=0/3
//   SetCameraTrackListEnable                                     @ 005ff060  body=43, c=0/3
//   SetCameraTrackMovementMode                                   @ 005ff0ac  body=108, c=0/7
//   SetCameraTrackSmooth                                         @ 005ffafc  body=51, c=0/4
//   SetCameraTrackSmoothLocalMoveStep                            @ 005ffac8  body=49, c=0/3
//   SetCameraTrackSmoothLocalMoveStepInterval                    @ 005ffa98  body=45, c=0/3
//   SetCameraTrackSmoothLocalMoveTime                            @ 005ffa64  body=51, c=0/4
//   SetCameraTrackSmoothMoveStep                                 @ 005ffa00  body=45, c=0/3
//   SetCameraTrackSmoothMoveStepInterval                         @ 005ff9d0  body=45, c=0/3
//   SetCameraTrackSmoothMoveTime                                 @ 005ffa30  body=51, c=0/4
//
// =============================================================== //

// --- AddCameraTrack  @005ff850  body=50  c=0/4 ---
//   callees: FUN_00599930, FUN_00599b04, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: function AddCameraTrack(): Integer */

int __stdcall AddCameraTrack(void)

{
  undefined *puVar1;
  int iVar2;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    GetCameraTrackManager();
    FUN_00599930();
    GetDMScriptRoot();
    GetCameraTrackManager();
    iVar2 = FUN_00599b04();
    return iVar2 + -1;
  }
  return -1;
}


// --- AddCameraTrackPoint  @005ff884  body=138  c=0/5 ---
//   callees: FUN_00599494, FUN_005999b0, FUN_00890d34, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure AddCameraTrackPoint(const name: String; targetx: Float; targety: Float;
   targetz: Float; eyex: Float; eyey: Float; eyez: Float) */

void __stdcall
AddCameraTrackPoint(char *name,float targetx,float targety,float targetz,float eyex,float eyey,
                   float eyez)

{
  undefined *puVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  undefined4 extraout_ECX_02;
  undefined4 extraout_ECX_03;
  undefined4 extraout_ECX_04;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    FUN_005999b0(puVar1,name);
    iVar2 = FUN_00599494();
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x14),0,extraout_ECX,eyex);
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x14),1,extraout_ECX_00,eyey);
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x14),2,extraout_ECX_01,eyez);
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x10),0,extraout_ECX_02,targetx);
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x10),1,extraout_ECX_03,targety);
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x10),2,extraout_ECX_04,targetz);
  }
  return;
}


// --- CameraTrackClear  @005ff1d0  body=44  c=0/4 ---
//   callees: FUN_00599514, FUN_005999b0, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure CameraTrackClear(const name: String) */

void __stdcall CameraTrackClear(char *name)

{
  undefined *puVar1;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    FUN_005999b0(puVar1,name);
    FUN_00599514();
  }
  return;
}


// --- CameraTrackListClear  @005ff1b0  body=30  c=0/3 ---
//   callees: FUN_00599acc, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure CameraTrackListClear() */

void __stdcall CameraTrackListClear(void)

{
  undefined *puVar1;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    GetCameraTrackManager();
    FUN_00599acc();
  }
  return;
}


// --- DeleteCameraTrack  @005ff1fc  body=39  c=0/3 ---
//   callees: FUN_00599954, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure DeleteCameraTrack(index: Integer) */

void __stdcall DeleteCameraTrack(int index)

{
  undefined *puVar1;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    FUN_00599954(puVar1,index);
  }
  return;
}


// --- DeleteCameraTrackPointByIndex  @005ff224  body=47  c=0/4 ---
//   callees: FUN_005994e0, FUN_005999b0, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure DeleteCameraTrackPointByIndex(const name: String; index: Integer) */

void __stdcall DeleteCameraTrackPointByIndex(char *name,int index)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    uVar2 = FUN_005999b0(puVar1,name);
    FUN_005994e0(uVar2,index);
  }
  return;
}


// --- GetCameraTrackIndexByName  @005ff294  body=61  c=0/4 ---
//   callees: FUN_005999b0, FUN_00599ac0, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: function GetCameraTrackIndexByName(const name: String): Integer */

int __stdcall GetCameraTrackIndexByName(char *name)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 == (undefined *)0x0) {
    iVar3 = -1;
  }
  else {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    uVar2 = FUN_005999b0(puVar1,name);
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    iVar3 = FUN_00599ac0(puVar1,uVar2);
  }
  return iVar3;
}


// --- GetCameraTrackListCount  @005ff18c  body=36  c=0/3 ---
//   callees: FUN_00599b04, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: function GetCameraTrackListCount(): Integer */

int __stdcall GetCameraTrackListCount(void)

{
  undefined *puVar1;
  int unaff_EBX;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    GetCameraTrackManager();
    unaff_EBX = FUN_00599b04();
  }
  return unaff_EBX;
}


// --- GetCameraTrackListEnable  @005ff08c  body=31  c=0/2 ---
//   callees: GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: function GetCameraTrackListEnable(): Boolean */

bool __stdcall GetCameraTrackListEnable(void)

{
  undefined *puVar1;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    return (bool)puVar1[0x38];
  }
  return false;
}


// --- GetCameraTrackMovementMode  @005ff128  body=65  c=0/6 ---
//   callees: FUN_00597f88, FUN_005999b0, FUN_0084707c, GetCameraTrackManager, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetCameraTrackMovementMode(const name: String): String */

char * __stdcall GetCameraTrackMovementMode(char *name)

{
  undefined *puVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 == (undefined *)0x0) {
    pcVar3 = _System_LStrClr((char **)name);
  }
  else {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    FUN_005999b0(puVar1,in_stack_00000008);
    uVar2 = FUN_00597f88();
    pcVar3 = (char *)FUN_0084707c(uVar2,name);
  }
  return pcVar3;
}


// --- GetCameraTrackNameByIndex  @005ff254  body=63  c=0/5 ---
//   callees: FUN_00599988, GetCameraTrackManager, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetCameraTrackNameByIndex(index: Integer): String */

char * __stdcall GetCameraTrackNameByIndex(int index)

{
  undefined *puVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 == (undefined *)0x0) {
    index = (int)_System_LStrClr((char **)index);
  }
  else {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    iVar2 = FUN_00599988(puVar1,in_stack_00000008);
    _System_LStrAsg((char **)index,*(char **)(iVar2 + 4));
  }
  return (char *)index;
}


// --- GetCameraTrackSmooth  @005ffb30  body=54  c=0/3 ---
//   callees: FUN_005999b0, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: function GetCameraTrackSmooth(const name: String): Boolean */

bool __stdcall GetCameraTrackSmooth(char *name)

{
  undefined *puVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 == (undefined *)0x0) {
    unaff_BL = 0;
  }
  else {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    iVar2 = FUN_005999b0(puVar1,name);
    if (iVar2 != 0) {
      unaff_BL = *(undefined1 *)(iVar2 + 0x20);
    }
  }
  return (bool)unaff_BL;
}


// --- GetCameraTrackSmoothLocalMoveTime  @005ffba8  body=64  c=0/4 ---
//   callees: FUN_00598804, FUN_005999b0, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: function GetCameraTrackSmoothLocalMoveTime(const name: String): Float */

float __stdcall GetCameraTrackSmoothLocalMoveTime(char *name)

{
  undefined *puVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 == (undefined *)0x0) {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    iVar2 = FUN_005999b0(puVar1,name);
    fVar3 = 0.0;
    if (iVar2 != 0) {
      fVar3 = (float)FUN_00598804();
    }
  }
  return fVar3;
}


// --- GetCameraTrackSmoothMoveTime  @005ffb68  body=64  c=0/4 ---
//   callees: FUN_00598740, FUN_005999b0, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: function GetCameraTrackSmoothMoveTime(const name: String): Float */

float __stdcall GetCameraTrackSmoothMoveTime(char *name)

{
  undefined *puVar1;
  int iVar2;
  float fVar3;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 == (undefined *)0x0) {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    iVar2 = FUN_005999b0(puVar1,name);
    fVar3 = 0.0;
    if (iVar2 != 0) {
      fVar3 = (float)FUN_00598740();
    }
  }
  return fVar3;
}


// --- SetCameraTrackAccelerationFactor  @005ff9a0  body=45  c=0/3 ---
//   callees: FUN_005999b0, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraTrackAccelerationFactor(const name: String; accelerationfactor:
   Float) */

void __stdcall SetCameraTrackAccelerationFactor(char *name,float accelerationfactor)

{
  undefined *puVar1;
  int iVar2;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    iVar2 = FUN_005999b0(puVar1,name);
    *(float *)(iVar2 + 0x3c) = accelerationfactor;
  }
  return;
}


// --- SetCameraTrackListEnable  @005ff060  body=43  c=0/3 ---
//   callees: FUN_00599900, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraTrackListEnable(enable: Boolean) */

void __stdcall SetCameraTrackListEnable(bool enable)

{
  undefined *puVar1;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    FUN_00599900(puVar1,enable);
  }
  return;
}


// --- SetCameraTrackMovementMode  @005ff0ac  body=108  c=0/7 ---
//   callees: FUN_00597f8c, FUN_005999b0, FUN_0084709c, GetCameraTrackManager, GetDMScriptRoot, _System_IntfCopy, _System_LStrClr


/* DWS-native: procedure SetCameraTrackMovementMode(const name: String; const movementmode: String)
    */

void __stdcall SetCameraTrackMovementMode(char *name,char *movementmode)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_005ff118;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    _System_IntfCopy(&local_8,name);
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    iVar2 = FUN_005999b0(puVar1,local_8);
    if (iVar2 != 0) {
      uVar3 = FUN_0084709c(movementmode);
      FUN_00597f8c(iVar2,uVar3);
    }
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_005ff11f;
  puStack_14 = (undefined1 *)0x5ff117;
  _System_LStrClr(&local_8);
  return;
}


// --- SetCameraTrackSmooth  @005ffafc  body=51  c=0/4 ---
//   callees: FUN_00597fa4, FUN_005999b0, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraTrackSmooth(const name: String; smooth: Boolean) */

void __stdcall SetCameraTrackSmooth(char *name,bool smooth)

{
  undefined *puVar1;
  int iVar2;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    iVar2 = FUN_005999b0(puVar1,name);
    if (iVar2 != 0) {
      FUN_00597fa4(iVar2,smooth);
    }
  }
  return;
}


// --- SetCameraTrackSmoothLocalMoveStep  @005ffac8  body=49  c=0/3 ---
//   callees: FUN_005999b0, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraTrackSmoothLocalMoveStep(const name: String; smoothlocalmovestep:
   Float) */

void __stdcall SetCameraTrackSmoothLocalMoveStep(char *name,float smoothlocalmovestep)

{
  undefined *puVar1;
  int iVar2;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    iVar2 = FUN_005999b0(puVar1,name);
    if (iVar2 != 0) {
      *(float *)(iVar2 + 0x30) = smoothlocalmovestep;
    }
  }
  return;
}


// --- SetCameraTrackSmoothLocalMoveStepInterval  @005ffa98  body=45  c=0/3 ---
//   callees: FUN_005999b0, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraTrackSmoothLocalMoveStepInterval(const name: String;
   smoothlocalmovestepinterval: Integer) */

void __stdcall SetCameraTrackSmoothLocalMoveStepInterval(char *name,int smoothlocalmovestepinterval)

{
  undefined *puVar1;
  int iVar2;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    iVar2 = FUN_005999b0(puVar1,name);
    *(int *)(iVar2 + 0x2c) = smoothlocalmovestepinterval;
  }
  return;
}


// --- SetCameraTrackSmoothLocalMoveTime  @005ffa64  body=51  c=0/4 ---
//   callees: FUN_0059879c, FUN_005999b0, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraTrackSmoothLocalMoveTime(const name: String; time: Float) */

void __stdcall SetCameraTrackSmoothLocalMoveTime(char *name,float time)

{
  undefined *puVar1;
  int iVar2;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    iVar2 = FUN_005999b0(puVar1,name);
    if (iVar2 != 0) {
      FUN_0059879c();
    }
  }
  return;
}


// --- SetCameraTrackSmoothMoveStep  @005ffa00  body=45  c=0/3 ---
//   callees: FUN_005999b0, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraTrackSmoothMoveStep(const name: String; smoothmovestep: Float) */

void __stdcall SetCameraTrackSmoothMoveStep(char *name,float smoothmovestep)

{
  undefined *puVar1;
  int iVar2;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    iVar2 = FUN_005999b0(puVar1,name);
    *(float *)(iVar2 + 0x28) = smoothmovestep;
  }
  return;
}


// --- SetCameraTrackSmoothMoveStepInterval  @005ff9d0  body=45  c=0/3 ---
//   callees: FUN_005999b0, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraTrackSmoothMoveStepInterval(const name: String;
   smoothmovestepinterval: Integer) */

void __stdcall SetCameraTrackSmoothMoveStepInterval(char *name,int smoothmovestepinterval)

{
  undefined *puVar1;
  int iVar2;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    iVar2 = FUN_005999b0(puVar1,name);
    *(int *)(iVar2 + 0x24) = smoothmovestepinterval;
  }
  return;
}


// --- SetCameraTrackSmoothMoveTime  @005ffa30  body=51  c=0/4 ---
//   callees: FUN_005986d8, FUN_005999b0, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraTrackSmoothMoveTime(const name: String; time: Float) */

void __stdcall SetCameraTrackSmoothMoveTime(char *name,float time)

{
  undefined *puVar1;
  int iVar2;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    iVar2 = FUN_005999b0(puVar1,name);
    if (iVar2 != 0) {
      FUN_005986d8();
    }
  }
  return;
}


