// =============================================================== //
// Bucket: camera/_misc
// Functions: 68
// =============================================================== //
//
// Table of contents:
//   GetCameraAbsoluteBackwardDirection                           @ 005ff500  body=62, callers=0
//   GetCameraAbsoluteForwardDirection                            @ 005ff4c8  body=53, callers=0
//   GetCameraAbsoluteHeightByXZ                                  @ 005ff810  body=64, callers=0
//   GetCameraAbsoluteLeftDirection                               @ 005ff450  body=53, callers=0
//   GetCameraAbsolutePosition                                    @ 005ff540  body=83, callers=0
//   GetCameraAbsoluteRightDirection                              @ 005ff488  body=62, callers=0
//   GetCameraAutoRayCast                                         @ 005ffe1c  body=34, callers=0
//   GetCameraBounded                                             @ 00600774  body=20, callers=0
//   GetCameraControlMode                                         @ 005fefe0  body=32, callers=0
//   GetCameraControlMouseWheelDistance                           @ 005ff04c  body=18, callers=0
//   GetCameraControlMouseWheelRotate                             @ 005ff038  body=18, callers=0
//   GetCameraCurrentTrackIndex                                   @ 005ff16c  body=31, callers=0
//   GetCameraDepthOfView                                         @ 006009e8  body=28, callers=0
//   GetCameraDistToGroups                                        @ 00600738  body=28, callers=0
//   GetCameraDistanceToTargetObject                              @ 00600854  body=48, callers=0
//   GetCameraDynamicDOF                                          @ 00600a20  body=20, callers=0
//   GetCameraDynamicFocalLength                                  @ 00600884  body=20, callers=0
//   GetCameraExist                                               @ 006007fc  body=65, callers=0
//   GetCameraFieldOfViewByFocalLength                            @ 00600f28  body=86, callers=0
//   GetCameraFocalLengthByFieldOfView                            @ 00600f8c  body=58, callers=0
//   GetCameraFocalLengthInfo                                     @ 00600ddc  body=79, callers=0
//   GetCameraFreeRotationInfo                                    @ 00600d20  body=109, callers=0
//   GetCameraFreeRotationMode                                    @ 00600840  body=20, callers=0
//   GetCameraFrustumQuadrangle                                   @ 00600e98  body=144, callers=0
//   GetCameraHandle                                              @ 00600fcc  body=14, callers=0
//   GetCameraHeightTarget                                        @ 006007a4  body=28, callers=0
//   GetCameraMarkObjectHandle                                    @ 005ffdd0  body=33, callers=0
//   GetCameraMouseDistanceSpeed                                  @ 00600ff0  body=26, callers=0
//   GetCameraMouseRotateFactor                                   @ 00601028  body=26, callers=0
//   GetCameraMoveSpeedToMark                                     @ 005ffc10  body=46, callers=0
//   GetCameraMoveToMarkObject                                    @ 005ffd2c  body=34, callers=0
//   GetCameraPosition                                            @ 005ff594  body=49, callers=0
//   GetCameraProgressEnable                                      @ 005fefa8  body=20, callers=0
//   GetCameraPropertieFileName                                   @ 006007dc  body=32, callers=0
//   GetCameraRelativeMarkQuarter                                 @ 005ffcc8  body=58, callers=0
//   GetCameraRestrictInfo                                        @ 00600c2c  body=117, callers=0
//   GetCameraSceneScale                                          @ 00600e60  body=55, callers=0
//   GetCameraTargetHandle                                        @ 00600fdc  body=20, callers=0
//   GetCameraTargetPosition                                      @ 005ff5c8  body=55, callers=0
//   GetCameraTurnSpeedToMark                                     @ 005ffc68  body=46, callers=0
//   GetCameraTurnToMarkObject                                    @ 005ffd78  body=34, callers=0
//   IsCameraMoveToPosition                                       @ 006006b4  body=20, callers=0
//   SetCameraAutoRayCast                                         @ 005ffdf4  body=40, callers=0
//   SetCameraBounded                                             @ 00600788  body=28, callers=0
//   SetCameraControlMode                                         @ 005fefbc  body=33, callers=0
//   SetCameraControlMouseWheelDistance                           @ 005ff01c  body=27, callers=0
//   SetCameraControlMouseWheelRotate                             @ 005ff000  body=27, callers=0
//   SetCameraCurrentTrackIndex                                   @ 005ff2d4  body=43, callers=0
//   SetCameraDepthOfView                                         @ 00600a04  body=28, callers=0
//   SetCameraDistToGroups                                        @ 00600754  body=29, callers=0
//   SetCameraDynamicDOF                                          @ 00600a34  body=29, callers=0
//   SetCameraDynamicFocalLength                                  @ 00600898  body=29, callers=0
//   SetCameraEventDistance                                       @ 006010ec  body=26, callers=0
//   SetCameraEventWheelDelta                                     @ 00601060  body=139, callers=0
//   SetCameraFocalLengthInfo                                     @ 00600d90  body=73, callers=0
//   SetCameraFreeRotationInfo                                    @ 00600ca4  body=122, callers=0
//   SetCameraMarkObjectByHandle                                  @ 005ffd9c  body=51, callers=0
//   SetCameraMouseDistanceSpeed                                  @ 0060100c  body=26, callers=0
//   SetCameraMouseRotateFactor                                   @ 00601044  body=26, callers=0
//   SetCameraMoveSpeedToMark                                     @ 005ffbe8  body=40, callers=0
//   SetCameraMoveToMarkObject                                    @ 005ffd04  body=39, callers=0
//   SetCameraProgressEnable                                      @ 005fef88  body=29, callers=0
//   SetCameraPropertiesFromFile                                  @ 006007c0  body=26, callers=0
//   SetCameraRelativeMarkQuarter                                 @ 005ffc98  body=46, callers=0
//   SetCameraRestrictInfo                                        @ 00600bb4  body=120, callers=0
//   SetCameraSceneScale                                          @ 00600e2c  body=49, callers=0
//   SetCameraTurnSpeedToMark                                     @ 005ffc40  body=40, callers=0
//   SetCameraTurnToMarkObject                                    @ 005ffd50  body=39, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      005ff500
// name:      GetCameraAbsoluteBackwardDirection
// signature: DWS-native: procedure GetCameraAbsoluteBackwardDirection(var x: Float; var y: Float; var z: Float)
// body_size: 62
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCameraAbsoluteBackwardDirection(var x: Float; var y: Float; var z:
   Float) */

void __stdcall GetCameraAbsoluteBackwardDirection(float *x,float *y,float *z)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *x = -*(float *)(iVar1 + 0x1b4);
  *y = -*(float *)(iVar1 + 0x1b8);
  *z = -*(float *)(iVar1 + 0x1bc);
  return;
}


// ====================================================================== //
// addr:      005ff4c8
// name:      GetCameraAbsoluteForwardDirection
// signature: DWS-native: procedure GetCameraAbsoluteForwardDirection(var x: Float; var y: Float; var z: Float)
// body_size: 53
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCameraAbsoluteForwardDirection(var x: Float; var y: Float; var z: Float)
    */

void __stdcall GetCameraAbsoluteForwardDirection(float *x,float *y,float *z)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *x = *(float *)(iVar1 + 0x1b4);
  *y = *(float *)(iVar1 + 0x1b8);
  *z = *(float *)(iVar1 + 0x1bc);
  return;
}


// ====================================================================== //
// addr:      005ff810
// name:      GetCameraAbsoluteHeightByXZ
// signature: DWS-native: function GetCameraAbsoluteHeightByXZ(x: Float; z: Float): Float
// body_size: 64
// callers (0): (none)
// callees (3): FUN_007101f8, FUN_0080ffe0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraAbsoluteHeightByXZ(x: Float; z: Float): Float */

float __stdcall GetCameraAbsoluteHeightByXZ(float x,float z)

{
  int iVar1;
  float fVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  fVar2 = -z;
  iVar1 = GetDMScriptRoot();
  FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,fVar2,x);
  fVar2 = (float)FUN_0080ffe0();
  return fVar2;
}


// ====================================================================== //
// addr:      005ff450
// name:      GetCameraAbsoluteLeftDirection
// signature: DWS-native: procedure GetCameraAbsoluteLeftDirection(var x: Float; var y: Float; var z: Float)
// body_size: 53
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCameraAbsoluteLeftDirection(var x: Float; var y: Float; var z: Float) */

void __stdcall GetCameraAbsoluteLeftDirection(float *x,float *y,float *z)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *x = *(float *)(iVar1 + 0x1a8);
  *y = *(float *)(iVar1 + 0x1ac);
  *z = *(float *)(iVar1 + 0x1b0);
  return;
}


// ====================================================================== //
// addr:      005ff540
// name:      GetCameraAbsolutePosition
// signature: DWS-native: procedure GetCameraAbsolutePosition(var x: Float; var y: Float; var z: Float)
// body_size: 83
// callers (0): (none)
// callees (3): FUN_004ca428, FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCameraAbsolutePosition(var x: Float; var y: Float; var z: Float) */

void __stdcall GetCameraAbsolutePosition(float *x,float *y,float *z)

{
  int iVar1;
  undefined4 uVar2;
  float local_14;
  float local_10;
  float local_c;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_004ca428(uVar2,&local_14);
  *x = local_14;
  FUN_004ca428(uVar2,&local_14);
  *y = local_10;
  FUN_004ca428(uVar2,&local_14);
  *z = local_c;
  return;
}


// ====================================================================== //
// addr:      005ff488
// name:      GetCameraAbsoluteRightDirection
// signature: DWS-native: procedure GetCameraAbsoluteRightDirection(var x: Float; var y: Float; var z: Float)
// body_size: 62
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCameraAbsoluteRightDirection(var x: Float; var y: Float; var z: Float)
    */

void __stdcall GetCameraAbsoluteRightDirection(float *x,float *y,float *z)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *x = -*(float *)(iVar1 + 0x1a8);
  *y = -*(float *)(iVar1 + 0x1ac);
  *z = -*(float *)(iVar1 + 0x1b0);
  return;
}


// ====================================================================== //
// addr:      005ffe1c
// name:      GetCameraAutoRayCast
// signature: DWS-native: function GetCameraAutoRayCast(): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraAutoRayCast(): Boolean */

bool __stdcall GetCameraAutoRayCast(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    return (bool)*(undefined1 *)(iVar1 + 0x1e0);
  }
  return false;
}


// ====================================================================== //
// addr:      00600774
// name:      GetCameraBounded
// signature: DWS-native: function GetCameraBounded(): Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraBounded(): Boolean */

bool __stdcall GetCameraBounded(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(iVar1 + 0x31c);
}


// ====================================================================== //
// addr:      005fefe0
// name:      GetCameraControlMode
// signature: DWS-native: function GetCameraControlMode(): String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_008471dc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraControlMode(): String */

char * __stdcall GetCameraControlMode(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x68);
  pcVar2 = (char *)FUN_008471dc(CONCAT31((int3)((uint)iVar1 >> 8),*(undefined1 *)(iVar1 + 0x115)),
                                in_stack_00000004);
  return pcVar2;
}


// ====================================================================== //
// addr:      005ff04c
// name:      GetCameraControlMouseWheelDistance
// signature: DWS-native: function GetCameraControlMouseWheelDistance : Boolean
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraControlMouseWheelDistance : Boolean */

bool __stdcall GetCameraControlMouseWheelDistance(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x117);
}


// ====================================================================== //
// addr:      005ff038
// name:      GetCameraControlMouseWheelRotate
// signature: DWS-native: function GetCameraControlMouseWheelRotate : Boolean
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraControlMouseWheelRotate : Boolean */

bool __stdcall GetCameraControlMouseWheelRotate(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x116);
}


// ====================================================================== //
// addr:      005ff16c
// name:      GetCameraCurrentTrackIndex
// signature: DWS-native: function GetCameraCurrentTrackIndex(): Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraCurrentTrackIndex(): Integer */

int __stdcall GetCameraCurrentTrackIndex(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705df4();
    return *(int *)(iVar1 + 0x34);
  }
  return 0;
}


// ====================================================================== //
// addr:      006009e8
// name:      GetCameraDepthOfView
// signature: DWS-native: function GetCameraDepthOfView() : Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraDepthOfView() : Float */

float __stdcall GetCameraDepthOfView(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0xa4);
}


// ====================================================================== //
// addr:      00600738
// name:      GetCameraDistToGroups
// signature: DWS-native: function GetCameraDistToGroups(): Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710270, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraDistToGroups(): Float */

float __stdcall GetCameraDistToGroups(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0x118);
}


// ====================================================================== //
// addr:      00600854
// name:      GetCameraDistanceToTargetObject
// signature: DWS-native: function GetCameraDistanceToTargetObject() : Float
// body_size: 48
// callers (0): (none)
// callees (4): FUN_004a31fc, FUN_00710280, FUN_00890d28, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraDistanceToTargetObject() : Float */

float __stdcall GetCameraDistanceToTargetObject(void)

{
  int iVar1;
  float fVar2;
  undefined1 local_c [12];
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00890d28(*(undefined4 *)(iVar1 + 0x44),local_c);
  fVar2 = (float)FUN_004a31fc(local_c);
  return fVar2;
}


// ====================================================================== //
// addr:      00600a20
// name:      GetCameraDynamicDOF
// signature: DWS-native: function GetCameraDynamicDOF() : Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraDynamicDOF() : Boolean */

bool __stdcall GetCameraDynamicDOF(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(iVar1 + 0x364);
}


// ====================================================================== //
// addr:      00600884
// name:      GetCameraDynamicFocalLength
// signature: DWS-native: function GetCameraDynamicFocalLength() : Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraDynamicFocalLength() : Boolean */

bool __stdcall GetCameraDynamicFocalLength(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(iVar1 + 0x34c);
}


// ====================================================================== //
// addr:      006007fc
// name:      GetCameraExist
// signature: DWS-native: function GetCameraExist(const cameraname: String) : boolean
// body_size: 65
// callers (0): (none)
// callees (4): FUN_0040569c, FUN_00710270, FUN_007aa044, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraExist(const cameraname: String) : boolean */

bool __stdcall GetCameraExist(char *cameraname)

{
  int iVar1;
  undefined4 uVar2;
  undefined1 local_104 [256];
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar1 = FUN_007aa044(uVar2,local_104);
  return -1 < iVar1;
}


// ====================================================================== //
// addr:      00600f28
// name:      GetCameraFieldOfViewByFocalLength
// signature: DWS-native: function GetCameraFieldOfViewByFocalLength(const focallength, viewportdimension : Float) : Float
// body_size: 86
// callers (0): (none)
// callees (2): FUN_004a64f4, FUN_004a6828
// ====================================================================== //


/* DWS-native: function GetCameraFieldOfViewByFocalLength(const focallength, viewportdimension :
   Float) : Float */

float __stdcall GetCameraFieldOfViewByFocalLength(float focallength,float viewportdimension)

{
  float fVar1;
  
  if (focallength == 0.0) {
    fVar1 = 0.0;
  }
  else {
    FUN_004a6828();
    fVar1 = (float)FUN_004a64f4();
  }
  return fVar1;
}


// ====================================================================== //
// addr:      00600f8c
// name:      GetCameraFocalLengthByFieldOfView
// signature: DWS-native: function GetCameraFocalLengthByFieldOfView(const fieldofview, viewportdimension : Float) : Float
// body_size: 58
// callers (0): (none)
// callees (2): FUN_004a64b8, FUN_004a6914
// ====================================================================== //


/* DWS-native: function GetCameraFocalLengthByFieldOfView(const fieldofview, viewportdimension :
   Float) : Float */

float __stdcall GetCameraFocalLengthByFieldOfView(float fieldofview,float viewportdimension)

{
  float fVar1;
  
  FUN_004a64b8();
  fVar1 = (float)FUN_004a6914();
  return fVar1;
}


// ====================================================================== //
// addr:      00600ddc
// name:      GetCameraFocalLengthInfo
// signature: DWS-native: procedure GetCameraFocalLengthInfo(var minfocallength : Float; var maxfocallength : Float; var focallengthpower : Float)
// body_size: 79
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCameraFocalLengthInfo(var minfocallength : Float; var maxfocallength :
   Float; var focallengthpower : Float) */

void __stdcall
GetCameraFocalLengthInfo(float *minfocallength,float *maxfocallength,float *focallengthpower)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *minfocallength = *(float *)(iVar1 + 0x350);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *maxfocallength = *(float *)(iVar1 + 0x354);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *focallengthpower = *(float *)(iVar1 + 0x360);
  return;
}


// ====================================================================== //
// addr:      00600d20
// name:      GetCameraFreeRotationInfo
// signature: DWS-native: procedure GetCameraFreeRotationInfo(var minheightminangle:Float;var minheightmaxangle:Float;var maxheightminangle:Float;var maxheightmaxangle:Float;var anglelerppower:Float;var MinDistToTarget:Float;var MaxDistToTarget:Float;var maxheightlerpfactor:Float)
// body_size: 109
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCameraFreeRotationInfo(var minheightminangle:Float;var
   minheightmaxangle:Float;var maxheightminangle:Float;var maxheightmaxangle:Float;var
   anglelerppower:Float;var MinDistToTarget:Float;var MaxDistToTarget:Float;var
   maxheightlerpfactor:Float) */

void __stdcall
GetCameraFreeRotationInfo
          (float *minheightminangle,float *minheightmaxangle,float *maxheightminangle,
          float *maxheightmaxangle,float *anglelerppower,float *MinDistToTarget,
          float *MaxDistToTarget,float *maxheightlerpfactor)

{
  int iVar1;
  int iVar2;
  float *pfVar3;
  float *pfVar4;
  byte bVar5;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  bVar5 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  pfVar3 = (float *)(iVar1 + 0x24c);
  pfVar4 = &local_24;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pfVar4 = *pfVar3;
    pfVar3 = pfVar3 + (uint)bVar5 * -2 + 1;
    pfVar4 = pfVar4 + (uint)bVar5 * -2 + 1;
  }
  *minheightminangle = local_24;
  *minheightmaxangle = local_20;
  *maxheightminangle = local_1c;
  *maxheightmaxangle = local_18;
  *anglelerppower = local_14;
  *MinDistToTarget = local_10;
  *MaxDistToTarget = local_c;
  *maxheightlerpfactor = local_8;
  return;
}


// ====================================================================== //
// addr:      00600840
// name:      GetCameraFreeRotationMode
// signature: DWS-native: function GetCameraFreeRotationMode() : Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraFreeRotationMode() : Boolean */

bool __stdcall GetCameraFreeRotationMode(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(iVar1 + 799);
}


// ====================================================================== //
// addr:      00600e98
// name:      GetCameraFrustumQuadrangle
// signature: DWS-native: procedure GetCameraFrustumQuadrangle(var x0 : Float; var y0 : Float; var z0 : Float; var x1 : Float; var y1 : Float; var z1 : Float; var x2 : Float; var y2 : Float; var z2 : Float; var x3 : Float; var y3 : Float; var z3 : Float)
// body_size: 144
// callers (0): (none)
// callees (2): FUN_00710238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCameraFrustumQuadrangle(var x0 : Float; var y0 : Float; var z0 : Float;
   var x1 : Float; var y1 : Float; var z1 : Float; var x2 : Float; var y2 : Float; var z2 : Float;
   var x3 : Float; var y3 : Float; var z3 : Float) */

void __stdcall
GetCameraFrustumQuadrangle
          (float *x0,float *y0,float *z0,float *x1,float *y1,float *z1,float *x2,float *y2,float *z2
          ,float *x3,float *y3,float *z3)

{
  int iVar1;
  int iVar2;
  float *pfVar3;
  float *pfVar4;
  byte bVar5;
  float local_34;
  float local_30;
  float local_2c;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  bVar5 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  pfVar3 = (float *)(iVar1 + 0xe8);
  pfVar4 = &local_34;
  for (iVar2 = 0xc; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pfVar4 = *pfVar3;
    pfVar3 = pfVar3 + (uint)bVar5 * -2 + 1;
    pfVar4 = pfVar4 + (uint)bVar5 * -2 + 1;
  }
  *x0 = local_34;
  *y0 = local_30;
  *z0 = local_2c;
  *x1 = local_28;
  *y1 = local_24;
  *z1 = local_20;
  *x2 = local_1c;
  *y2 = local_18;
  *z2 = local_14;
  *x3 = local_10;
  *y3 = local_c;
  *z3 = local_8;
  return;
}


// ====================================================================== //
// addr:      00600fcc
// name:      GetCameraHandle
// signature: DWS-native: function GetCameraHandle : Integer
// body_size: 14
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraHandle : Integer */

int __stdcall GetCameraHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return iVar1;
}


// ====================================================================== //
// addr:      006007a4
// name:      GetCameraHeightTarget
// signature: DWS-native: function GetCameraHeightTarget : Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraHeightTarget : Float */

float __stdcall GetCameraHeightTarget(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0x298);
}


// ====================================================================== //
// addr:      005ffdd0
// name:      GetCameraMarkObjectHandle
// signature: DWS-native: function GetCameraMarkObjectHandle(): integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007a8e94, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraMarkObjectHandle(): integer */

int __stdcall GetCameraMarkObjectHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    iVar1 = FUN_007a8e94();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      00600ff0
// name:      GetCameraMouseDistanceSpeed
// signature: DWS-native: function GetCameraMouseDistanceSpeed : Float
// body_size: 26
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraMouseDistanceSpeed : Float */

float __stdcall GetCameraMouseDistanceSpeed(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(float *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x10c);
}


// ====================================================================== //
// addr:      00601028
// name:      GetCameraMouseRotateFactor
// signature: DWS-native: function GetCameraMouseRotateFactor : Float
// body_size: 26
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraMouseRotateFactor : Float */

float __stdcall GetCameraMouseRotateFactor(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(float *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x110);
}


// ====================================================================== //
// addr:      005ffc10
// name:      GetCameraMoveSpeedToMark
// signature: DWS-native: function GetCameraMoveSpeedToMark(): Float
// body_size: 46
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraMoveSpeedToMark(): Float */

float __stdcall GetCameraMoveSpeedToMark(void)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    fVar2 = 0.0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    fVar2 = *(float *)(iVar1 + 0x1c0);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      005ffd2c
// name:      GetCameraMoveToMarkObject
// signature: DWS-native: function GetCameraMoveToMarkObject(): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraMoveToMarkObject(): Boolean */

bool __stdcall GetCameraMoveToMarkObject(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    return (bool)*(undefined1 *)(iVar1 + 0x1c9);
  }
  return false;
}


// ====================================================================== //
// addr:      005ff594
// name:      GetCameraPosition
// signature: DWS-native: procedure GetCameraPosition(var x: Float; var y: Float; var z: Float)
// body_size: 49
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCameraPosition(var x: Float; var y: Float; var z: Float) */

void __stdcall GetCameraPosition(float *x,float *y,float *z)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = *(int *)(iVar1 + 0x44);
  *x = *(float *)(iVar1 + 0x1c);
  *y = *(float *)(iVar1 + 0x20);
  *z = *(float *)(iVar1 + 0x24);
  return;
}


// ====================================================================== //
// addr:      005fefa8
// name:      GetCameraProgressEnable
// signature: DWS-native: function GetCameraProgressEnable(): Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraProgressEnable(): Boolean */

bool __stdcall GetCameraProgressEnable(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(iVar1 + 0x31e);
}


// ====================================================================== //
// addr:      006007dc
// name:      GetCameraPropertieFileName
// signature: DWS-native: function GetCameraPropertieFileName: String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraPropertieFileName: String */

char * __stdcall GetCameraPropertieFileName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 300));
  return pcVar2;
}


// ====================================================================== //
// addr:      005ffcc8
// name:      GetCameraRelativeMarkQuarter
// signature: DWS-native: function GetCameraRelativeMarkQuarter(): String
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00710280, FUN_00847184, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraRelativeMarkQuarter(): String */

char * __stdcall GetCameraRelativeMarkQuarter(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    pcVar2 = (char *)FUN_00847184(*(undefined1 *)(iVar1 + 0x1c8),in_stack_00000004);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      00600c2c
// name:      GetCameraRestrictInfo
// signature: DWS-native: procedure GetCameraRestrictInfo(var leftx : Float; var rightx : Float; var forwardy : Float; var backwardy : Float; var heighttargetmin : Float; var sphereheight : Float; var sphereheightmin : Float; var spherelength : Float; var spherelengthmin : Float)
// body_size: 117
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCameraRestrictInfo(var leftx : Float; var rightx : Float; var forwardy :
   Float; var backwardy : Float; var heighttargetmin : Float; var sphereheight : Float; var
   sphereheightmin : Float; var spherelength : Float; var spherelengthmin : Float) */

void __stdcall
GetCameraRestrictInfo
          (float *leftx,float *rightx,float *forwardy,float *backwardy,float *heighttargetmin,
          float *sphereheight,float *sphereheightmin,float *spherelength,float *spherelengthmin)

{
  int iVar1;
  int iVar2;
  float *pfVar3;
  float *pfVar4;
  byte bVar5;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  bVar5 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  pfVar3 = (float *)(iVar1 + 0x1f0);
  pfVar4 = &local_28;
  for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pfVar4 = *pfVar3;
    pfVar3 = pfVar3 + (uint)bVar5 * -2 + 1;
    pfVar4 = pfVar4 + (uint)bVar5 * -2 + 1;
  }
  *leftx = local_28;
  *rightx = local_24;
  *forwardy = local_20;
  *backwardy = local_1c;
  *heighttargetmin = local_18;
  *sphereheight = local_14;
  *sphereheightmin = local_10;
  *spherelength = local_c;
  *spherelengthmin = local_8;
  return;
}


// ====================================================================== //
// addr:      00600e60
// name:      GetCameraSceneScale
// signature: DWS-native: procedure GetCameraSceneScale(var scenescalex : Float; var scenescaley : Float)
// body_size: 55
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCameraSceneScale(var scenescalex : Float; var scenescaley : Float) */

void __stdcall GetCameraSceneScale(float *scenescalex,float *scenescaley)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *scenescalex = *(float *)(iVar1 + 0xcc);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *scenescaley = *(float *)(iVar1 + 0xd0);
  return;
}


// ====================================================================== //
// addr:      00600fdc
// name:      GetCameraTargetHandle
// signature: DWS-native: function GetCameraTargetHandle : Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraTargetHandle : Integer */

int __stdcall GetCameraTargetHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 0xb4);
}


// ====================================================================== //
// addr:      005ff5c8
// name:      GetCameraTargetPosition
// signature: DWS-native: procedure GetCameraTargetPosition(var x: Float; var y: Float; var z: Float)
// body_size: 55
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCameraTargetPosition(var x: Float; var y: Float; var z: Float) */

void __stdcall GetCameraTargetPosition(float *x,float *y,float *z)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = *(int *)(*(int *)(iVar1 + 0xb4) + 0x44);
  *x = *(float *)(iVar1 + 0x1c);
  *y = *(float *)(iVar1 + 0x20);
  *z = *(float *)(iVar1 + 0x24);
  return;
}


// ====================================================================== //
// addr:      005ffc68
// name:      GetCameraTurnSpeedToMark
// signature: DWS-native: function GetCameraTurnSpeedToMark(): Float
// body_size: 46
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraTurnSpeedToMark(): Float */

float __stdcall GetCameraTurnSpeedToMark(void)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    fVar2 = 0.0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    fVar2 = *(float *)(iVar1 + 0x1c4);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      005ffd78
// name:      GetCameraTurnToMarkObject
// signature: DWS-native: function GetCameraTurnToMarkObject(): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraTurnToMarkObject(): Boolean */

bool __stdcall GetCameraTurnToMarkObject(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    return (bool)*(undefined1 *)(iVar1 + 0x1ca);
  }
  return false;
}


// ====================================================================== //
// addr:      006006b4
// name:      IsCameraMoveToPosition
// signature: DWS-native: function IsCameraMoveToPosition(): Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsCameraMoveToPosition(): Boolean */

bool __stdcall IsCameraMoveToPosition(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(iVar1 + 0x164);
}


// ====================================================================== //
// addr:      005ffdf4
// name:      SetCameraAutoRayCast
// signature: DWS-native: procedure SetCameraAutoRayCast(autoraycast: Boolean)
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraAutoRayCast(autoraycast: Boolean) */

void __stdcall SetCameraAutoRayCast(bool autoraycast)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    *(bool *)(iVar1 + 0x1e0) = autoraycast;
  }
  return;
}


// ====================================================================== //
// addr:      00600788
// name:      SetCameraBounded
// signature: DWS-native: procedure SetCameraBounded(bounded: Boolean)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007a93ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraBounded(bounded: Boolean) */

void __stdcall SetCameraBounded(bool bounded)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007a93ec(uVar2,bounded);
  return;
}


// ====================================================================== //
// addr:      005fefbc
// name:      SetCameraControlMode
// signature: DWS-native: procedure SetCameraControlMode(const cameracontrolmode: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_007424c0, FUN_008471fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraControlMode(const cameracontrolmode: String) */

void __stdcall SetCameraControlMode(char *cameracontrolmode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = FUN_008471fc(cameracontrolmode);
  iVar2 = GetDMScriptRoot();
  FUN_007424c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1);
  return;
}


// ====================================================================== //
// addr:      005ff01c
// name:      SetCameraControlMouseWheelDistance
// signature: DWS-native: procedure SetCameraControlMouseWheelDistance(val : Boolean)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraControlMouseWheelDistance(val : Boolean) */

void __stdcall SetCameraControlMouseWheelDistance(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x117) = val;
  return;
}


// ====================================================================== //
// addr:      005ff000
// name:      SetCameraControlMouseWheelRotate
// signature: DWS-native: procedure SetCameraControlMouseWheelRotate(val : Boolean)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraControlMouseWheelRotate(val : Boolean) */

void __stdcall SetCameraControlMouseWheelRotate(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x116) = val;
  return;
}


// ====================================================================== //
// addr:      005ff2d4
// name:      SetCameraCurrentTrackIndex
// signature: DWS-native: procedure SetCameraCurrentTrackIndex(currenttrackindex: Integer)
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00599890, FUN_00705df4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraCurrentTrackIndex(currenttrackindex: Integer) */

void __stdcall SetCameraCurrentTrackIndex(int currenttrackindex)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705df4();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705df4();
    FUN_00599890(uVar2,currenttrackindex);
  }
  return;
}


// ====================================================================== //
// addr:      00600a04
// name:      SetCameraDepthOfView
// signature: DWS-native: procedure SetCameraDepthOfView(const d : Float)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_004ce890, FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraDepthOfView(const d : Float) */

void __stdcall SetCameraDepthOfView(float d)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710280(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,d);
  FUN_004ce890();
  return;
}


// ====================================================================== //
// addr:      00600754
// name:      SetCameraDistToGroups
// signature: DWS-native: procedure SetCameraDistToGroups(disttogroups: Float)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710270, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraDistToGroups(disttogroups: Float) */

void __stdcall SetCameraDistToGroups(float disttogroups)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x118) = disttogroups;
  return;
}


// ====================================================================== //
// addr:      00600a34
// name:      SetCameraDynamicDOF
// signature: DWS-native: procedure SetCameraDynamicDOF(const dynamicdof : Boolean)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraDynamicDOF(const dynamicdof : Boolean) */

void __stdcall SetCameraDynamicDOF(bool dynamicdof)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(iVar1 + 0x364) = dynamicdof;
  return;
}


// ====================================================================== //
// addr:      00600898
// name:      SetCameraDynamicFocalLength
// signature: DWS-native: procedure SetCameraDynamicFocalLength(adynamicfocallength : Boolean)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraDynamicFocalLength(adynamicfocallength : Boolean) */

void __stdcall SetCameraDynamicFocalLength(bool adynamicfocallength)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(iVar1 + 0x34c) = adynamicfocallength;
  return;
}


// ====================================================================== //
// addr:      006010ec
// name:      SetCameraEventDistance
// signature: DWS-native: procedure SetCameraEventDistance(const dist : Float)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_007414f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraEventDistance(const dist : Float) */

void __stdcall SetCameraEventDistance(float dist)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  FUN_007414f0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68),extraout_EDX,extraout_ECX,dist);
  return;
}


// ====================================================================== //
// addr:      00601060
// name:      SetCameraEventWheelDelta
// signature: DWS-native: procedure SetCameraEventWheelDelta(const wheeldelta : Integer)
// body_size: 139
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007414f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraEventWheelDelta(const wheeldelta : Integer) */

void __stdcall SetCameraEventWheelDelta(int wheeldelta)

{
  int iVar1;
  float *pfVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  float fVar3;
  
  if (wheeldelta < 1) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    pfVar2 = (float *)(iVar1 + 0x294);
    iVar1 = GetDMScriptRoot();
    fVar3 = *(float *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x10c) + *pfVar2;
    iVar1 = GetDMScriptRoot();
    FUN_007414f0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68),extraout_EDX_00,extraout_ECX_00,
                 fVar3);
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    pfVar2 = (float *)(iVar1 + 0x294);
    iVar1 = GetDMScriptRoot();
    fVar3 = *pfVar2 - *(float *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x10c);
    iVar1 = GetDMScriptRoot();
    FUN_007414f0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68),extraout_EDX,extraout_ECX,fVar3);
  }
  return;
}


// ====================================================================== //
// addr:      00600d90
// name:      SetCameraFocalLengthInfo
// signature: DWS-native: procedure SetCameraFocalLengthInfo(const minfocallength, maxfocallength, focallengthpower : Float)
// body_size: 73
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraFocalLengthInfo(const minfocallength, maxfocallength,
   focallengthpower : Float) */

void __stdcall
SetCameraFocalLengthInfo(float minfocallength,float maxfocallength,float focallengthpower)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x350) = minfocallength;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x354) = maxfocallength;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x360) = focallengthpower;
  return;
}


// ====================================================================== //
// addr:      00600ca4
// name:      SetCameraFreeRotationInfo
// signature: DWS-native: procedure SetCameraFreeRotationInfo(const minheightminangle, minheightmaxangle, maxheightminangle, maxheightmaxangle, anglelerppower, mindisttotargetobject, maxdisttotargetobject, maxheightlerpfactor : Float)
// body_size: 122
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraFreeRotationInfo(const minheightminangle, minheightmaxangle,
   maxheightminangle, maxheightmaxangle, anglelerppower, mindisttotargetobject,
   maxdisttotargetobject, maxheightlerpfactor : Float) */

void __stdcall
SetCameraFreeRotationInfo
          (float minheightminangle,float minheightmaxangle,float maxheightminangle,
          float maxheightmaxangle,float anglelerppower,float mindisttotargetobject,
          float maxdisttotargetobject,float maxheightlerpfactor)

{
  int iVar1;
  int iVar2;
  float *pfVar3;
  float *pfVar4;
  byte bVar5;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  bVar5 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  pfVar3 = (float *)(iVar1 + 0x24c);
  pfVar4 = &local_24;
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pfVar4 = *pfVar3;
    pfVar3 = pfVar3 + (uint)bVar5 * -2 + 1;
    pfVar4 = pfVar4 + (uint)bVar5 * -2 + 1;
  }
  local_24 = minheightminangle;
  local_20 = minheightmaxangle;
  local_1c = maxheightminangle;
  local_18 = maxheightmaxangle;
  local_14 = anglelerppower;
  local_10 = mindisttotargetobject;
  local_c = maxdisttotargetobject;
  local_8 = maxheightlerpfactor;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  pfVar3 = &local_24;
  pfVar4 = (float *)(iVar1 + 0x24c);
  for (iVar2 = 8; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pfVar4 = *pfVar3;
    pfVar3 = pfVar3 + (uint)bVar5 * -2 + 1;
    pfVar4 = pfVar4 + (uint)bVar5 * -2 + 1;
  }
  return;
}


// ====================================================================== //
// addr:      005ffd9c
// name:      SetCameraMarkObjectByHandle
// signature: DWS-native: procedure SetCameraMarkObjectByHandle(gohandle: integer)
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00706090, FUN_00710280, FUN_007a8de8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraMarkObjectByHandle(gohandle: integer) */

void __stdcall SetCameraMarkObjectByHandle(int gohandle)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    uVar2 = GetDMScriptRoot();
    uVar2 = FUN_00706090(uVar2,gohandle);
    iVar1 = GetDMScriptRoot();
    uVar3 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    FUN_007a8de8(uVar3,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      0060100c
// name:      SetCameraMouseDistanceSpeed
// signature: DWS-native: procedure SetCameraMouseDistanceSpeed(const val : Float)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00742aa0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraMouseDistanceSpeed(const val : Float) */

void __stdcall SetCameraMouseDistanceSpeed(float val)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  FUN_00742aa0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68),extraout_EDX,extraout_ECX,val);
  return;
}


// ====================================================================== //
// addr:      00601044
// name:      SetCameraMouseRotateFactor
// signature: DWS-native: procedure SetCameraMouseRotateFactor(const val : Float)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00742ab0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraMouseRotateFactor(const val : Float) */

void __stdcall SetCameraMouseRotateFactor(float val)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  FUN_00742ab0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68),extraout_EDX,extraout_ECX,val);
  return;
}


// ====================================================================== //
// addr:      005ffbe8
// name:      SetCameraMoveSpeedToMark
// signature: DWS-native: procedure SetCameraMoveSpeedToMark(movespeedtomark: Float)
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraMoveSpeedToMark(movespeedtomark: Float) */

void __stdcall SetCameraMoveSpeedToMark(float movespeedtomark)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    *(float *)(iVar1 + 0x1c0) = movespeedtomark;
  }
  return;
}


// ====================================================================== //
// addr:      005ffd04
// name:      SetCameraMoveToMarkObject
// signature: DWS-native: procedure SetCameraMoveToMarkObject(movetomarkobject: Boolean)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007a8c14, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraMoveToMarkObject(movetomarkobject: Boolean) */

void __stdcall SetCameraMoveToMarkObject(bool movetomarkobject)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    FUN_007a8c14(uVar2,movetomarkobject);
  }
  return;
}


// ====================================================================== //
// addr:      005fef88
// name:      SetCameraProgressEnable
// signature: DWS-native: procedure SetCameraProgressEnable(bval: Boolean)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraProgressEnable(bval: Boolean) */

void __stdcall SetCameraProgressEnable(bool bval)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(iVar1 + 0x31e) = bval;
  return;
}


// ====================================================================== //
// addr:      006007c0
// name:      SetCameraPropertiesFromFile
// signature: DWS-native: procedure SetCameraPropertiesFromFile(const sfilename: String)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00753b38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraPropertiesFromFile(const sfilename: String) */

void __stdcall SetCameraPropertiesFromFile(char *sfilename)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00753b38(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x50),sfilename);
  return;
}


// ====================================================================== //
// addr:      005ffc98
// name:      SetCameraRelativeMarkQuarter
// signature: DWS-native: procedure SetCameraRelativeMarkQuarter(const relativemarkquarter: String)
// body_size: 46
// callers (0): (none)
// callees (4): FUN_00710280, FUN_007a8c0c, FUN_008471a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraRelativeMarkQuarter(const relativemarkquarter: String) */

void __stdcall SetCameraRelativeMarkQuarter(char *relativemarkquarter)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    uVar2 = FUN_008471a4(relativemarkquarter);
    iVar1 = GetDMScriptRoot();
    uVar3 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    FUN_007a8c0c(uVar3,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      00600bb4
// name:      SetCameraRestrictInfo
// signature: DWS-native: procedure SetCameraRestrictInfo(const leftx, rightx, forwardy, backwardy, heighttargetmin, sphereheight, sphereheightmin, spherelength, spherelengthmin : Float)
// body_size: 120
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007ab648, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraRestrictInfo(const leftx, rightx, forwardy, backwardy,
   heighttargetmin, sphereheight, sphereheightmin, spherelength, spherelengthmin : Float) */

void __stdcall
SetCameraRestrictInfo
          (float leftx,float rightx,float forwardy,float backwardy,float heighttargetmin,
          float sphereheight,float sphereheightmin,float spherelength,float spherelengthmin)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  float *pfVar4;
  float *pfVar5;
  byte bVar6;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  bVar6 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  pfVar4 = (float *)(iVar1 + 0x1f0);
  pfVar5 = &local_28;
  for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
    *pfVar5 = *pfVar4;
    pfVar4 = pfVar4 + (uint)bVar6 * -2 + 1;
    pfVar5 = pfVar5 + (uint)bVar6 * -2 + 1;
  }
  local_28 = leftx;
  local_24 = rightx;
  local_20 = forwardy;
  local_1c = backwardy;
  local_18 = heighttargetmin;
  local_14 = sphereheight;
  local_10 = sphereheightmin;
  local_c = spherelength;
  local_8 = spherelengthmin;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007ab648(uVar2,&local_28);
  return;
}


// ====================================================================== //
// addr:      00600e2c
// name:      SetCameraSceneScale
// signature: DWS-native: procedure SetCameraSceneScale(const scenescalex, scenescaley : Float)
// body_size: 49
// callers (0): (none)
// callees (4): FUN_004ce9f4, FUN_004cea30, FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraSceneScale(const scenescalex, scenescaley : Float) */

void __stdcall SetCameraSceneScale(float scenescalex,float scenescaley)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710280(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,scenescalex);
  FUN_004ce9f4();
  iVar1 = GetDMScriptRoot();
  FUN_00710280(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX_00,extraout_ECX_00,scenescaley);
  FUN_004cea30();
  return;
}


// ====================================================================== //
// addr:      005ffc40
// name:      SetCameraTurnSpeedToMark
// signature: DWS-native: procedure SetCameraTurnSpeedToMark(turnspeedtomark: Float)
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraTurnSpeedToMark(turnspeedtomark: Float) */

void __stdcall SetCameraTurnSpeedToMark(float turnspeedtomark)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    *(float *)(iVar1 + 0x1c4) = turnspeedtomark;
  }
  return;
}


// ====================================================================== //
// addr:      005ffd50
// name:      SetCameraTurnToMarkObject
// signature: DWS-native: procedure SetCameraTurnToMarkObject(turntomarkobject: Boolean)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007a8d6c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraTurnToMarkObject(turntomarkobject: Boolean) */

void __stdcall SetCameraTurnToMarkObject(bool turntomarkobject)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    FUN_007a8d6c(uVar2,turntomarkobject);
  }
  return;
}


