// =============================================================== //
// Bucket: camera/track
// Functions: 24
// =============================================================== //
//
// Table of contents:
//   AddCameraTrack                                               @ 005ff850  body=50, callers=0
//   AddCameraTrackPoint                                          @ 005ff884  body=138, callers=0
//   CameraTrackClear                                             @ 005ff1d0  body=44, callers=0
//   CameraTrackListClear                                         @ 005ff1b0  body=30, callers=0
//   DeleteCameraTrack                                            @ 005ff1fc  body=39, callers=0
//   DeleteCameraTrackPointByIndex                                @ 005ff224  body=47, callers=0
//   GetCameraTrackIndexByName                                    @ 005ff294  body=61, callers=0
//   GetCameraTrackListCount                                      @ 005ff18c  body=36, callers=0
//   GetCameraTrackListEnable                                     @ 005ff08c  body=31, callers=0
//   GetCameraTrackMovementMode                                   @ 005ff128  body=65, callers=0
//   GetCameraTrackNameByIndex                                    @ 005ff254  body=63, callers=0
//   GetCameraTrackSmooth                                         @ 005ffb30  body=54, callers=0
//   GetCameraTrackSmoothLocalMoveTime                            @ 005ffba8  body=64, callers=0
//   GetCameraTrackSmoothMoveTime                                 @ 005ffb68  body=64, callers=0
//   SetCameraTrackAccelerationFactor                             @ 005ff9a0  body=45, callers=0
//   SetCameraTrackListEnable                                     @ 005ff060  body=43, callers=0
//   SetCameraTrackMovementMode                                   @ 005ff0ac  body=108, callers=0
//   SetCameraTrackSmooth                                         @ 005ffafc  body=51, callers=0
//   SetCameraTrackSmoothLocalMoveStep                            @ 005ffac8  body=49, callers=0
//   SetCameraTrackSmoothLocalMoveStepInterval                    @ 005ffa98  body=45, callers=0
//   SetCameraTrackSmoothLocalMoveTime                            @ 005ffa64  body=51, callers=0
//   SetCameraTrackSmoothMoveStep                                 @ 005ffa00  body=45, callers=0
//   SetCameraTrackSmoothMoveStepInterval                         @ 005ff9d0  body=45, callers=0
//   SetCameraTrackSmoothMoveTime                                 @ 005ffa30  body=51, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      005ff850
// name:      AddCameraTrack
// signature: DWS-native: function AddCameraTrack(): Integer
// body_size: 50
// callers (0): (none)
// callees (4): FUN_00599930, FUN_00599b04, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function AddCameraTrack(): Integer */

int __stdcall AddCameraTrack(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    FUN_00705df4();
    FUN_00599930();
    GetDMScriptRoot();
    FUN_00705df4();
    iVar1 = FUN_00599b04();
    return iVar1 + -1;
  }
  return -1;
}


// ====================================================================== //
// addr:      005ff884
// name:      AddCameraTrackPoint
// signature: DWS-native: procedure AddCameraTrackPoint(const name: String; targetx: Float; targety: Float; targetz: Float; eyex: Float; eyey: Float; eyez: Float)
// body_size: 138
// callers (0): (none)
// callees (5): FUN_00599494, FUN_005999b0, FUN_00705df4, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure AddCameraTrackPoint(const name: String; targetx: Float; targety: Float;
   targetz: Float; eyex: Float; eyey: Float; eyez: Float) */

void __stdcall
AddCameraTrackPoint(char *name,float targetx,float targety,float targetz,float eyex,float eyey,
                   float eyez)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  undefined4 extraout_ECX_02;
  undefined4 extraout_ECX_03;
  undefined4 extraout_ECX_04;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    FUN_005999b0(uVar2,name);
    iVar1 = FUN_00599494();
    FUN_00890d34(*(undefined4 *)(iVar1 + 0x14),0,extraout_ECX,eyex);
    FUN_00890d34(*(undefined4 *)(iVar1 + 0x14),1,extraout_ECX_00,eyey);
    FUN_00890d34(*(undefined4 *)(iVar1 + 0x14),2,extraout_ECX_01,eyez);
    FUN_00890d34(*(undefined4 *)(iVar1 + 0x10),0,extraout_ECX_02,targetx);
    FUN_00890d34(*(undefined4 *)(iVar1 + 0x10),1,extraout_ECX_03,targety);
    FUN_00890d34(*(undefined4 *)(iVar1 + 0x10),2,extraout_ECX_04,targetz);
  }
  return;
}


// ====================================================================== //
// addr:      005ff1d0
// name:      CameraTrackClear
// signature: DWS-native: procedure CameraTrackClear(const name: String)
// body_size: 44
// callers (0): (none)
// callees (4): FUN_00599514, FUN_005999b0, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure CameraTrackClear(const name: String) */

void __stdcall CameraTrackClear(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    FUN_005999b0(uVar2,name);
    FUN_00599514();
  }
  return;
}


// ====================================================================== //
// addr:      005ff1b0
// name:      CameraTrackListClear
// signature: DWS-native: procedure CameraTrackListClear()
// body_size: 30
// callers (0): (none)
// callees (3): FUN_00599acc, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure CameraTrackListClear() */

void __stdcall CameraTrackListClear(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    FUN_00705df4();
    FUN_00599acc();
  }
  return;
}


// ====================================================================== //
// addr:      005ff1fc
// name:      DeleteCameraTrack
// signature: DWS-native: procedure DeleteCameraTrack(index: Integer)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00599954, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DeleteCameraTrack(index: Integer) */

void __stdcall DeleteCameraTrack(int index)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    FUN_00599954(uVar2,index);
  }
  return;
}


// ====================================================================== //
// addr:      005ff224
// name:      DeleteCameraTrackPointByIndex
// signature: DWS-native: procedure DeleteCameraTrackPointByIndex(const name: String; index: Integer)
// body_size: 47
// callers (0): (none)
// callees (4): FUN_005994e0, FUN_005999b0, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DeleteCameraTrackPointByIndex(const name: String; index: Integer) */

void __stdcall DeleteCameraTrackPointByIndex(char *name,int index)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    uVar2 = FUN_005999b0(uVar2,name);
    FUN_005994e0(uVar2,index);
  }
  return;
}


// ====================================================================== //
// addr:      005ff294
// name:      GetCameraTrackIndexByName
// signature: DWS-native: function GetCameraTrackIndexByName(const name: String): Integer
// body_size: 61
// callers (0): (none)
// callees (4): FUN_005999b0, FUN_00599ac0, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraTrackIndexByName(const name: String): Integer */

int __stdcall GetCameraTrackIndexByName(char *name)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 == 0) {
    iVar1 = -1;
  }
  else {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    uVar2 = FUN_005999b0(uVar2,name);
    GetDMScriptRoot();
    uVar3 = FUN_00705df4();
    iVar1 = FUN_00599ac0(uVar3,uVar2);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      005ff18c
// name:      GetCameraTrackListCount
// signature: DWS-native: function GetCameraTrackListCount(): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00599b04, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraTrackListCount(): Integer */

int __stdcall GetCameraTrackListCount(void)

{
  int iVar1;
  int unaff_EBX;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    FUN_00705df4();
    unaff_EBX = FUN_00599b04();
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      005ff08c
// name:      GetCameraTrackListEnable
// signature: DWS-native: function GetCameraTrackListEnable(): Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraTrackListEnable(): Boolean */

bool __stdcall GetCameraTrackListEnable(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705df4();
    return (bool)*(undefined1 *)(iVar1 + 0x38);
  }
  return false;
}


// ====================================================================== //
// addr:      005ff128
// name:      GetCameraTrackMovementMode
// signature: DWS-native: function GetCameraTrackMovementMode(const name: String): String
// body_size: 65
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00597f88, FUN_005999b0, FUN_00705df4, FUN_0084707c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraTrackMovementMode(const name: String): String */

char * __stdcall GetCameraTrackMovementMode(char *name)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 == 0) {
    pcVar3 = (char *)FUN_00405400(name);
  }
  else {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    FUN_005999b0(uVar2,in_stack_00000008);
    uVar2 = FUN_00597f88();
    pcVar3 = (char *)FUN_0084707c(uVar2,name);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      005ff254
// name:      GetCameraTrackNameByIndex
// signature: DWS-native: function GetCameraTrackNameByIndex(index: Integer): String
// body_size: 63
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00599988, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraTrackNameByIndex(index: Integer): String */

char * __stdcall GetCameraTrackNameByIndex(int index)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 == 0) {
    pcVar3 = (char *)FUN_00405400(index);
  }
  else {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    iVar1 = FUN_00599988(uVar2,in_stack_00000008);
    pcVar3 = (char *)FUN_00405454(index,*(undefined4 *)(iVar1 + 4));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      005ffb30
// name:      GetCameraTrackSmooth
// signature: DWS-native: function GetCameraTrackSmooth(const name: String): Boolean
// body_size: 54
// callers (0): (none)
// callees (3): FUN_005999b0, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraTrackSmooth(const name: String): Boolean */

bool __stdcall GetCameraTrackSmooth(char *name)

{
  int iVar1;
  undefined4 uVar2;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 == 0) {
    unaff_BL = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    iVar1 = FUN_005999b0(uVar2,name);
    if (iVar1 != 0) {
      unaff_BL = *(undefined1 *)(iVar1 + 0x20);
    }
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      005ffba8
// name:      GetCameraTrackSmoothLocalMoveTime
// signature: DWS-native: function GetCameraTrackSmoothLocalMoveTime(const name: String): Float
// body_size: 64
// callers (0): (none)
// callees (4): FUN_00598804, FUN_005999b0, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraTrackSmoothLocalMoveTime(const name: String): Float */

float __stdcall GetCameraTrackSmoothLocalMoveTime(char *name)

{
  int iVar1;
  undefined4 uVar2;
  float fVar3;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 == 0) {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    iVar1 = FUN_005999b0(uVar2,name);
    fVar3 = 0.0;
    if (iVar1 != 0) {
      fVar3 = (float)FUN_00598804();
    }
  }
  return fVar3;
}


// ====================================================================== //
// addr:      005ffb68
// name:      GetCameraTrackSmoothMoveTime
// signature: DWS-native: function GetCameraTrackSmoothMoveTime(const name: String): Float
// body_size: 64
// callers (0): (none)
// callees (4): FUN_00598740, FUN_005999b0, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraTrackSmoothMoveTime(const name: String): Float */

float __stdcall GetCameraTrackSmoothMoveTime(char *name)

{
  int iVar1;
  undefined4 uVar2;
  float fVar3;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 == 0) {
    fVar3 = 0.0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    iVar1 = FUN_005999b0(uVar2,name);
    fVar3 = 0.0;
    if (iVar1 != 0) {
      fVar3 = (float)FUN_00598740();
    }
  }
  return fVar3;
}


// ====================================================================== //
// addr:      005ff9a0
// name:      SetCameraTrackAccelerationFactor
// signature: DWS-native: procedure SetCameraTrackAccelerationFactor(const name: String; accelerationfactor: Float)
// body_size: 45
// callers (0): (none)
// callees (3): FUN_005999b0, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraTrackAccelerationFactor(const name: String; accelerationfactor:
   Float) */

void __stdcall SetCameraTrackAccelerationFactor(char *name,float accelerationfactor)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    iVar1 = FUN_005999b0(uVar2,name);
    *(float *)(iVar1 + 0x3c) = accelerationfactor;
  }
  return;
}


// ====================================================================== //
// addr:      005ff060
// name:      SetCameraTrackListEnable
// signature: DWS-native: procedure SetCameraTrackListEnable(enable: Boolean)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00599900, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraTrackListEnable(enable: Boolean) */

void __stdcall SetCameraTrackListEnable(bool enable)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    FUN_00599900(uVar2,enable);
  }
  return;
}


// ====================================================================== //
// addr:      005ff0ac
// name:      SetCameraTrackMovementMode
// signature: DWS-native: procedure SetCameraTrackMovementMode(const name: String; const movementmode: String)
// body_size: 108
// callers (0): (none)
// callees (7): FUN_00405400, FUN_00405498, FUN_00597f8c, FUN_005999b0, FUN_00705df4, FUN_0084709c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraTrackMovementMode(const name: String; const movementmode: String)
    */

void __stdcall SetCameraTrackMovementMode(char *name,char *movementmode)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_005ff118;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  GetDMScriptRoot();
  iVar2 = FUN_00705df4();
  if (iVar2 != 0) {
    FUN_00405498(&local_8,name);
    GetDMScriptRoot();
    uVar3 = FUN_00705df4();
    iVar2 = FUN_005999b0(uVar3,local_8);
    if (iVar2 != 0) {
      uVar3 = FUN_0084709c(movementmode);
      FUN_00597f8c(iVar2,uVar3);
    }
  }
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_005ff11f;
  puStack_14 = (undefined1 *)0x5ff117;
  FUN_00405400(&local_8,uStack_18,puVar1);
  return;
}


// ====================================================================== //
// addr:      005ffafc
// name:      SetCameraTrackSmooth
// signature: DWS-native: procedure SetCameraTrackSmooth(const name: String; smooth: Boolean)
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00597fa4, FUN_005999b0, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraTrackSmooth(const name: String; smooth: Boolean) */

void __stdcall SetCameraTrackSmooth(char *name,bool smooth)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    iVar1 = FUN_005999b0(uVar2,name);
    if (iVar1 != 0) {
      FUN_00597fa4(iVar1,smooth);
    }
  }
  return;
}


// ====================================================================== //
// addr:      005ffac8
// name:      SetCameraTrackSmoothLocalMoveStep
// signature: DWS-native: procedure SetCameraTrackSmoothLocalMoveStep(const name: String; smoothlocalmovestep: Float)
// body_size: 49
// callers (0): (none)
// callees (3): FUN_005999b0, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraTrackSmoothLocalMoveStep(const name: String; smoothlocalmovestep:
   Float) */

void __stdcall SetCameraTrackSmoothLocalMoveStep(char *name,float smoothlocalmovestep)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    iVar1 = FUN_005999b0(uVar2,name);
    if (iVar1 != 0) {
      *(float *)(iVar1 + 0x30) = smoothlocalmovestep;
    }
  }
  return;
}


// ====================================================================== //
// addr:      005ffa98
// name:      SetCameraTrackSmoothLocalMoveStepInterval
// signature: DWS-native: procedure SetCameraTrackSmoothLocalMoveStepInterval(const name: String; smoothlocalmovestepinterval: Integer)
// body_size: 45
// callers (0): (none)
// callees (3): FUN_005999b0, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraTrackSmoothLocalMoveStepInterval(const name: String;
   smoothlocalmovestepinterval: Integer) */

void __stdcall SetCameraTrackSmoothLocalMoveStepInterval(char *name,int smoothlocalmovestepinterval)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    iVar1 = FUN_005999b0(uVar2,name);
    *(int *)(iVar1 + 0x2c) = smoothlocalmovestepinterval;
  }
  return;
}


// ====================================================================== //
// addr:      005ffa64
// name:      SetCameraTrackSmoothLocalMoveTime
// signature: DWS-native: procedure SetCameraTrackSmoothLocalMoveTime(const name: String; time: Float)
// body_size: 51
// callers (0): (none)
// callees (4): FUN_0059879c, FUN_005999b0, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraTrackSmoothLocalMoveTime(const name: String; time: Float) */

void __stdcall SetCameraTrackSmoothLocalMoveTime(char *name,float time)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    iVar1 = FUN_005999b0(uVar2,name);
    if (iVar1 != 0) {
      FUN_0059879c();
    }
  }
  return;
}


// ====================================================================== //
// addr:      005ffa00
// name:      SetCameraTrackSmoothMoveStep
// signature: DWS-native: procedure SetCameraTrackSmoothMoveStep(const name: String; smoothmovestep: Float)
// body_size: 45
// callers (0): (none)
// callees (3): FUN_005999b0, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraTrackSmoothMoveStep(const name: String; smoothmovestep: Float) */

void __stdcall SetCameraTrackSmoothMoveStep(char *name,float smoothmovestep)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    iVar1 = FUN_005999b0(uVar2,name);
    *(float *)(iVar1 + 0x28) = smoothmovestep;
  }
  return;
}


// ====================================================================== //
// addr:      005ff9d0
// name:      SetCameraTrackSmoothMoveStepInterval
// signature: DWS-native: procedure SetCameraTrackSmoothMoveStepInterval(const name: String; smoothmovestepinterval: Integer)
// body_size: 45
// callers (0): (none)
// callees (3): FUN_005999b0, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraTrackSmoothMoveStepInterval(const name: String;
   smoothmovestepinterval: Integer) */

void __stdcall SetCameraTrackSmoothMoveStepInterval(char *name,int smoothmovestepinterval)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    iVar1 = FUN_005999b0(uVar2,name);
    *(int *)(iVar1 + 0x24) = smoothmovestepinterval;
  }
  return;
}


// ====================================================================== //
// addr:      005ffa30
// name:      SetCameraTrackSmoothMoveTime
// signature: DWS-native: procedure SetCameraTrackSmoothMoveTime(const name: String; time: Float)
// body_size: 51
// callers (0): (none)
// callees (4): FUN_005986d8, FUN_005999b0, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraTrackSmoothMoveTime(const name: String; time: Float) */

void __stdcall SetCameraTrackSmoothMoveTime(char *name,float time)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    iVar1 = FUN_005999b0(uVar2,name);
    if (iVar1 != 0) {
      FUN_005986d8();
    }
  }
  return;
}


