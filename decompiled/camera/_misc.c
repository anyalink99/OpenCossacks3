// =============================================================== //
// Bucket: camera/_misc
// Functions: 68
// =============================================================== //
//
// Table of contents:
//   GetCameraAbsoluteBackwardDirection                           @ 005ff500  body=62, c=0/2
//   GetCameraAbsoluteForwardDirection                            @ 005ff4c8  body=53, c=0/2
//   GetCameraAbsoluteHeightByXZ                                  @ 005ff810  body=64, c=0/3
//   GetCameraAbsoluteLeftDirection                               @ 005ff450  body=53, c=0/2
//   GetCameraAbsolutePosition                                    @ 005ff540  body=83, c=0/3
//   GetCameraAbsoluteRightDirection                              @ 005ff488  body=62, c=0/2
//   GetCameraAutoRayCast                                         @ 005ffe1c  body=34, c=0/2
//   GetCameraBounded                                             @ 00600774  body=20, c=0/2
//   GetCameraControlMode                                         @ 005fefe0  body=32, c=0/2
//   GetCameraControlMouseWheelDistance                           @ 005ff04c  body=18, c=0/1
//   GetCameraControlMouseWheelRotate                             @ 005ff038  body=18, c=0/1
//   GetCameraCurrentTrackIndex                                   @ 005ff16c  body=31, c=0/2
//   GetCameraDepthOfView                                         @ 006009e8  body=28, c=0/2
//   GetCameraDistToGroups                                        @ 00600738  body=28, c=0/2
//   GetCameraDistanceToTargetObject                              @ 00600854  body=48, c=0/4
//   GetCameraDynamicDOF                                          @ 00600a20  body=20, c=0/2
//   GetCameraDynamicFocalLength                                  @ 00600884  body=20, c=0/2
//   GetCameraExist                                               @ 006007fc  body=65, c=0/4
//   GetCameraFieldOfViewByFocalLength                            @ 00600f28  body=86, c=0/2
//   GetCameraFocalLengthByFieldOfView                            @ 00600f8c  body=58, c=0/2
//   GetCameraFocalLengthInfo                                     @ 00600ddc  body=79, c=0/2
//   GetCameraFreeRotationInfo                                    @ 00600d20  body=109, c=0/2
//   GetCameraFreeRotationMode                                    @ 00600840  body=20, c=0/2
//   GetCameraFrustumQuadrangle                                   @ 00600e98  body=144, c=0/2
//   GetCameraHandle                                              @ 00600fcc  body=14, c=0/2
//   GetCameraHeightTarget                                        @ 006007a4  body=28, c=0/2
//   GetCameraMarkObjectHandle                                    @ 005ffdd0  body=33, c=0/3
//   GetCameraMouseDistanceSpeed                                  @ 00600ff0  body=26, c=0/1
//   GetCameraMouseRotateFactor                                   @ 00601028  body=26, c=0/1
//   GetCameraMoveSpeedToMark                                     @ 005ffc10  body=46, c=0/2
//   GetCameraMoveToMarkObject                                    @ 005ffd2c  body=34, c=0/2
//   GetCameraPosition                                            @ 005ff594  body=49, c=0/2
//   GetCameraProgressEnable                                      @ 005fefa8  body=20, c=0/2
//   GetCameraPropertieFileName                                   @ 006007dc  body=32, c=0/2
//   GetCameraRelativeMarkQuarter                                 @ 005ffcc8  body=58, c=0/4
//   GetCameraRestrictInfo                                        @ 00600c2c  body=117, c=0/2
//   GetCameraSceneScale                                          @ 00600e60  body=55, c=0/2
//   GetCameraTargetHandle                                        @ 00600fdc  body=20, c=0/2
//   GetCameraTargetPosition                                      @ 005ff5c8  body=55, c=0/2
//   GetCameraTurnSpeedToMark                                     @ 005ffc68  body=46, c=0/2
//   GetCameraTurnToMarkObject                                    @ 005ffd78  body=34, c=0/2
//   IsCameraMoveToPosition                                       @ 006006b4  body=20, c=0/2
//   SetCameraAutoRayCast                                         @ 005ffdf4  body=40, c=0/2
//   SetCameraBounded                                             @ 00600788  body=28, c=0/3
//   SetCameraControlMode                                         @ 005fefbc  body=33, c=0/3
//   SetCameraControlMouseWheelDistance                           @ 005ff01c  body=27, c=0/1
//   SetCameraControlMouseWheelRotate                             @ 005ff000  body=27, c=0/1
//   SetCameraCurrentTrackIndex                                   @ 005ff2d4  body=43, c=0/3
//   SetCameraDepthOfView                                         @ 00600a04  body=28, c=0/3
//   SetCameraDistToGroups                                        @ 00600754  body=29, c=0/2
//   SetCameraDynamicDOF                                          @ 00600a34  body=29, c=0/2
//   SetCameraDynamicFocalLength                                  @ 00600898  body=29, c=0/2
//   SetCameraEventDistance                                       @ 006010ec  body=26, c=0/2
//   SetCameraEventWheelDelta                                     @ 00601060  body=139, c=0/3
//   SetCameraFocalLengthInfo                                     @ 00600d90  body=73, c=0/2
//   SetCameraFreeRotationInfo                                    @ 00600ca4  body=122, c=0/2
//   SetCameraMarkObjectByHandle                                  @ 005ffd9c  body=51, c=0/4
//   SetCameraMouseDistanceSpeed                                  @ 0060100c  body=26, c=0/2
//   SetCameraMouseRotateFactor                                   @ 00601044  body=26, c=0/2
//   SetCameraMoveSpeedToMark                                     @ 005ffbe8  body=40, c=0/2
//   SetCameraMoveToMarkObject                                    @ 005ffd04  body=39, c=0/3
//   SetCameraProgressEnable                                      @ 005fef88  body=29, c=0/2
//   SetCameraPropertiesFromFile                                  @ 006007c0  body=26, c=0/2
//   SetCameraRelativeMarkQuarter                                 @ 005ffc98  body=46, c=0/4
//   SetCameraRestrictInfo                                        @ 00600bb4  body=120, c=0/3
//   SetCameraSceneScale                                          @ 00600e2c  body=49, c=0/4
//   SetCameraTurnSpeedToMark                                     @ 005ffc40  body=40, c=0/2
//   SetCameraTurnToMarkObject                                    @ 005ffd50  body=39, c=0/3
//
// =============================================================== //

// --- GetCameraAbsoluteBackwardDirection  @005ff500  body=62  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure GetCameraAbsoluteBackwardDirection(var x: Float; var y: Float; var z:
   Float) */

void __stdcall GetCameraAbsoluteBackwardDirection(float *x,float *y,float *z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *x = -*(float *)(puVar2 + 0x1b4);
  *y = -*(float *)(puVar2 + 0x1b8);
  *z = -*(float *)(puVar2 + 0x1bc);
  return;
}


// --- GetCameraAbsoluteForwardDirection  @005ff4c8  body=53  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure GetCameraAbsoluteForwardDirection(var x: Float; var y: Float; var z: Float)
    */

void __stdcall GetCameraAbsoluteForwardDirection(float *x,float *y,float *z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *x = *(float *)(puVar2 + 0x1b4);
  *y = *(float *)(puVar2 + 0x1b8);
  *z = *(float *)(puVar2 + 0x1bc);
  return;
}


// --- GetCameraAbsoluteHeightByXZ  @005ff810  body=64  c=0/3 ---
//   callees: FUN_007101f8, FUN_0080ffe0, GetDMScriptRoot


/* DWS-native: function GetCameraAbsoluteHeightByXZ(x: Float; z: Float): Float */

float __stdcall GetCameraAbsoluteHeightByXZ(float x,float z)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  fVar2 = -z;
  pDVar1 = GetDMScriptRoot();
  FUN_007101f8(pDVar1->submanager,extraout_EDX,extraout_ECX,fVar2,x);
  fVar2 = (float)FUN_0080ffe0();
  return fVar2;
}


// --- GetCameraAbsoluteLeftDirection  @005ff450  body=53  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure GetCameraAbsoluteLeftDirection(var x: Float; var y: Float; var z: Float) */

void __stdcall GetCameraAbsoluteLeftDirection(float *x,float *y,float *z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *x = *(float *)(puVar2 + 0x1a8);
  *y = *(float *)(puVar2 + 0x1ac);
  *z = *(float *)(puVar2 + 0x1b0);
  return;
}


// --- GetCameraAbsolutePosition  @005ff540  body=83  c=0/3 ---
//   callees: FUN_004ca428, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure GetCameraAbsolutePosition(var x: Float; var y: Float; var z: Float) */

void __stdcall GetCameraAbsolutePosition(float *x,float *y,float *z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  float local_14;
  float local_10;
  float local_c;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_004ca428(puVar2,&local_14);
  *x = local_14;
  FUN_004ca428(puVar2,&local_14);
  *y = local_10;
  FUN_004ca428(puVar2,&local_14);
  *z = local_c;
  return;
}


// --- GetCameraAbsoluteRightDirection  @005ff488  body=62  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure GetCameraAbsoluteRightDirection(var x: Float; var y: Float; var z: Float)
    */

void __stdcall GetCameraAbsoluteRightDirection(float *x,float *y,float *z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *x = -*(float *)(puVar2 + 0x1a8);
  *y = -*(float *)(puVar2 + 0x1ac);
  *z = -*(float *)(puVar2 + 0x1b0);
  return;
}


// --- GetCameraAutoRayCast  @005ffe1c  body=34  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraAutoRayCast(): Boolean */

bool __stdcall GetCameraAutoRayCast(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    return (bool)puVar2[0x1e0];
  }
  return false;
}


// --- GetCameraBounded  @00600774  body=20  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraBounded(): Boolean */

bool __stdcall GetCameraBounded(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return (bool)puVar2[0x31c];
}


// --- GetCameraControlMode  @005fefe0  body=32  c=0/2 ---
//   callees: FUN_008471dc, GetDMScriptRoot


/* DWS-native: function GetCameraControlMode(): String */

char * __stdcall GetCameraControlMode(void)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  pDVar2 = GetDMScriptRoot();
  iVar1 = *(int *)&pDVar2->submanager->field_0x68;
  pcVar3 = (char *)FUN_008471dc(CONCAT31((int3)((uint)iVar1 >> 8),*(undefined1 *)(iVar1 + 0x115)),
                                in_stack_00000004);
  return pcVar3;
}


// --- GetCameraControlMouseWheelDistance  @005ff04c  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCameraControlMouseWheelDistance : Boolean */

bool __stdcall GetCameraControlMouseWheelDistance(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)&pDVar1->submanager->field_0x68 + 0x117);
}


// --- GetCameraControlMouseWheelRotate  @005ff038  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCameraControlMouseWheelRotate : Boolean */

bool __stdcall GetCameraControlMouseWheelRotate(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)&pDVar1->submanager->field_0x68 + 0x116);
}


// --- GetCameraCurrentTrackIndex  @005ff16c  body=31  c=0/2 ---
//   callees: GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: function GetCameraCurrentTrackIndex(): Integer */

int __stdcall GetCameraCurrentTrackIndex(void)

{
  undefined *puVar1;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    return *(int *)(puVar1 + 0x34);
  }
  return 0;
}


// --- GetCameraDepthOfView  @006009e8  body=28  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraDepthOfView() : Float */

float __stdcall GetCameraDepthOfView(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return *(float *)(puVar2 + 0xa4);
}


// --- GetCameraDistToGroups  @00600738  body=28  c=0/2 ---
//   callees: GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: function GetCameraDistToGroups(): Float */

float __stdcall GetCameraDistToGroups(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraInfoManager((undefined *)pDVar1->submanager);
  return *(float *)(puVar2 + 0x118);
}


// --- GetCameraDistanceToTargetObject  @00600854  body=48  c=0/4 ---
//   callees: FUN_004a31fc, GetCameraManager, GetDMScriptRoot, _TTransform_CopyPositionTo


/* DWS-native: function GetCameraDistanceToTargetObject() : Float */

float __stdcall GetCameraDistanceToTargetObject(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  float fVar3;
  undefined1 local_c [12];
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  _TTransform_CopyPositionTo(*(undefined4 *)(puVar2 + 0x44),local_c);
  fVar3 = (float)FUN_004a31fc(local_c);
  return fVar3;
}


// --- GetCameraDynamicDOF  @00600a20  body=20  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraDynamicDOF() : Boolean */

bool __stdcall GetCameraDynamicDOF(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return (bool)puVar2[0x364];
}


// --- GetCameraDynamicFocalLength  @00600884  body=20  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraDynamicFocalLength() : Boolean */

bool __stdcall GetCameraDynamicFocalLength(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return (bool)puVar2[0x34c];
}


// --- GetCameraExist  @006007fc  body=65  c=0/4 ---
//   callees: FUN_0040569c, FUN_007aa044, GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: function GetCameraExist(const cameraname: String) : boolean */

bool __stdcall GetCameraExist(char *cameraname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  undefined1 local_104 [256];
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraInfoManager((undefined *)pDVar1->submanager);
  FUN_0040569c(local_104,cameraname,0xff);
  iVar3 = FUN_007aa044(puVar2,local_104);
  return -1 < iVar3;
}


// --- GetCameraFieldOfViewByFocalLength  @00600f28  body=86  c=0/2 ---
//   callees: FUN_004a64f4, FUN_004a6828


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


// --- GetCameraFocalLengthByFieldOfView  @00600f8c  body=58  c=0/2 ---
//   callees: FUN_004a64b8, FUN_004a6914


/* DWS-native: function GetCameraFocalLengthByFieldOfView(const fieldofview, viewportdimension :
   Float) : Float */

float __stdcall GetCameraFocalLengthByFieldOfView(float fieldofview,float viewportdimension)

{
  float fVar1;
  
  FUN_004a64b8();
  fVar1 = (float)FUN_004a6914();
  return fVar1;
}


// --- GetCameraFocalLengthInfo  @00600ddc  body=79  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure GetCameraFocalLengthInfo(var minfocallength : Float; var maxfocallength :
   Float; var focallengthpower : Float) */

void __stdcall
GetCameraFocalLengthInfo(float *minfocallength,float *maxfocallength,float *focallengthpower)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *minfocallength = *(float *)(puVar2 + 0x350);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *maxfocallength = *(float *)(puVar2 + 0x354);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *focallengthpower = *(float *)(puVar2 + 0x360);
  return;
}


// --- GetCameraFreeRotationInfo  @00600d20  body=109  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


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
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  float *pfVar4;
  float *pfVar5;
  byte bVar6;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  bVar6 = 0;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  pfVar4 = (float *)(puVar2 + 0x24c);
  pfVar5 = &local_24;
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
    *pfVar5 = *pfVar4;
    pfVar4 = pfVar4 + (uint)bVar6 * -2 + 1;
    pfVar5 = pfVar5 + (uint)bVar6 * -2 + 1;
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


// --- GetCameraFreeRotationMode  @00600840  body=20  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraFreeRotationMode() : Boolean */

bool __stdcall GetCameraFreeRotationMode(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return (bool)puVar2[799];
}


// --- GetCameraFrustumQuadrangle  @00600e98  body=144  c=0/2 ---
//   callees: GetDMScriptRoot, GetSoundManager


/* DWS-native: procedure GetCameraFrustumQuadrangle(var x0 : Float; var y0 : Float; var z0 : Float;
   var x1 : Float; var y1 : Float; var z1 : Float; var x2 : Float; var y2 : Float; var z2 : Float;
   var x3 : Float; var y3 : Float; var z3 : Float) */

void __stdcall
GetCameraFrustumQuadrangle
          (float *x0,float *y0,float *z0,float *x1,float *y1,float *z1,float *x2,float *y2,float *z2
          ,float *x3,float *y3,float *z3)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  float *pfVar4;
  float *pfVar5;
  byte bVar6;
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
  
  bVar6 = 0;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
  pfVar4 = (float *)(puVar2 + 0xe8);
  pfVar5 = &local_34;
  for (iVar3 = 0xc; iVar3 != 0; iVar3 = iVar3 + -1) {
    *pfVar5 = *pfVar4;
    pfVar4 = pfVar4 + (uint)bVar6 * -2 + 1;
    pfVar5 = pfVar5 + (uint)bVar6 * -2 + 1;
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


// --- GetCameraHandle  @00600fcc  body=14  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraHandle : Integer */

int __stdcall GetCameraHandle(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return (int)puVar2;
}


// --- GetCameraHeightTarget  @006007a4  body=28  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraHeightTarget : Float */

float __stdcall GetCameraHeightTarget(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return *(float *)(puVar2 + 0x298);
}


// --- GetCameraMarkObjectHandle  @005ffdd0  body=33  c=0/3 ---
//   callees: FUN_007a8e94, GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraMarkObjectHandle(): integer */

int __stdcall GetCameraMarkObjectHandle(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    GetCameraManager((undefined *)pDVar1->submanager);
    iVar2 = FUN_007a8e94();
    return iVar2;
  }
  return 0;
}


// --- GetCameraMouseDistanceSpeed  @00600ff0  body=26  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCameraMouseDistanceSpeed : Float */

float __stdcall GetCameraMouseDistanceSpeed(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(float *)(*(int *)&pDVar1->submanager->field_0x68 + 0x10c);
}


// --- GetCameraMouseRotateFactor  @00601028  body=26  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCameraMouseRotateFactor : Float */

float __stdcall GetCameraMouseRotateFactor(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(float *)(*(int *)&pDVar1->submanager->field_0x68 + 0x110);
}


// --- GetCameraMoveSpeedToMark  @005ffc10  body=46  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraMoveSpeedToMark(): Float */

float __stdcall GetCameraMoveSpeedToMark(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    fVar3 = 0.0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    fVar3 = *(float *)(puVar2 + 0x1c0);
  }
  return fVar3;
}


// --- GetCameraMoveToMarkObject  @005ffd2c  body=34  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraMoveToMarkObject(): Boolean */

bool __stdcall GetCameraMoveToMarkObject(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    return (bool)puVar2[0x1c9];
  }
  return false;
}


// --- GetCameraPosition  @005ff594  body=49  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure GetCameraPosition(var x: Float; var y: Float; var z: Float) */

void __stdcall GetCameraPosition(float *x,float *y,float *z)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetCameraManager((undefined *)pDVar2->submanager);
  iVar1 = *(int *)(puVar3 + 0x44);
  *x = *(float *)(iVar1 + 0x1c);
  *y = *(float *)(iVar1 + 0x20);
  *z = *(float *)(iVar1 + 0x24);
  return;
}


// --- GetCameraProgressEnable  @005fefa8  body=20  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraProgressEnable(): Boolean */

bool __stdcall GetCameraProgressEnable(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return (bool)puVar2[0x31e];
}


// --- GetCameraPropertieFileName  @006007dc  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetCameraPropertieFileName: String */

char * __stdcall GetCameraPropertieFileName(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)&pDVar1->submanager->field_0x50 + 300));
  return (char *)in_stack_00000004;
}


// --- GetCameraRelativeMarkQuarter  @005ffcc8  body=58  c=0/4 ---
//   callees: FUN_00847184, GetCameraManager, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetCameraRelativeMarkQuarter(): String */

char * __stdcall GetCameraRelativeMarkQuarter(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char *pcVar3;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    pcVar3 = _System_LStrClr(in_stack_00000004);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    pcVar3 = (char *)FUN_00847184(puVar2[0x1c8],in_stack_00000004);
  }
  return pcVar3;
}


// --- GetCameraRestrictInfo  @00600c2c  body=117  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure GetCameraRestrictInfo(var leftx : Float; var rightx : Float; var forwardy :
   Float; var backwardy : Float; var heighttargetmin : Float; var sphereheight : Float; var
   sphereheightmin : Float; var spherelength : Float; var spherelengthmin : Float) */

void __stdcall
GetCameraRestrictInfo
          (float *leftx,float *rightx,float *forwardy,float *backwardy,float *heighttargetmin,
          float *sphereheight,float *sphereheightmin,float *spherelength,float *spherelengthmin)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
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
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  pfVar4 = (float *)(puVar2 + 0x1f0);
  pfVar5 = &local_28;
  for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
    *pfVar5 = *pfVar4;
    pfVar4 = pfVar4 + (uint)bVar6 * -2 + 1;
    pfVar5 = pfVar5 + (uint)bVar6 * -2 + 1;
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


// --- GetCameraSceneScale  @00600e60  body=55  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure GetCameraSceneScale(var scenescalex : Float; var scenescaley : Float) */

void __stdcall GetCameraSceneScale(float *scenescalex,float *scenescaley)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *scenescalex = *(float *)(puVar2 + 0xcc);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *scenescaley = *(float *)(puVar2 + 0xd0);
  return;
}


// --- GetCameraTargetHandle  @00600fdc  body=20  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraTargetHandle : Integer */

int __stdcall GetCameraTargetHandle(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return *(int *)(puVar2 + 0xb4);
}


// --- GetCameraTargetPosition  @005ff5c8  body=55  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure GetCameraTargetPosition(var x: Float; var y: Float; var z: Float) */

void __stdcall GetCameraTargetPosition(float *x,float *y,float *z)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetCameraManager((undefined *)pDVar2->submanager);
  iVar1 = *(int *)(*(int *)(puVar3 + 0xb4) + 0x44);
  *x = *(float *)(iVar1 + 0x1c);
  *y = *(float *)(iVar1 + 0x20);
  *z = *(float *)(iVar1 + 0x24);
  return;
}


// --- GetCameraTurnSpeedToMark  @005ffc68  body=46  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraTurnSpeedToMark(): Float */

float __stdcall GetCameraTurnSpeedToMark(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    fVar3 = 0.0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    fVar3 = *(float *)(puVar2 + 0x1c4);
  }
  return fVar3;
}


// --- GetCameraTurnToMarkObject  @005ffd78  body=34  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraTurnToMarkObject(): Boolean */

bool __stdcall GetCameraTurnToMarkObject(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    return (bool)puVar2[0x1ca];
  }
  return false;
}


// --- IsCameraMoveToPosition  @006006b4  body=20  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function IsCameraMoveToPosition(): Boolean */

bool __stdcall IsCameraMoveToPosition(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return (bool)puVar2[0x164];
}


// --- SetCameraAutoRayCast  @005ffdf4  body=40  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraAutoRayCast(autoraycast: Boolean) */

void __stdcall SetCameraAutoRayCast(bool autoraycast)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    puVar2[0x1e0] = autoraycast;
  }
  return;
}


// --- SetCameraBounded  @00600788  body=28  c=0/3 ---
//   callees: FUN_007a93ec, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraBounded(bounded: Boolean) */

void __stdcall SetCameraBounded(bool bounded)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007a93ec(puVar2,bounded);
  return;
}


// --- SetCameraControlMode  @005fefbc  body=33  c=0/3 ---
//   callees: FUN_007424c0, FUN_008471fc, GetDMScriptRoot


/* DWS-native: procedure SetCameraControlMode(const cameracontrolmode: String) */

void __stdcall SetCameraControlMode(char *cameracontrolmode)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  
  uVar1 = FUN_008471fc(cameracontrolmode);
  pDVar2 = GetDMScriptRoot();
  FUN_007424c0(*(undefined4 *)&pDVar2->submanager->field_0x68,uVar1);
  return;
}


// --- SetCameraControlMouseWheelDistance  @005ff01c  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetCameraControlMouseWheelDistance(val : Boolean) */

void __stdcall SetCameraControlMouseWheelDistance(bool val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)&pDVar1->submanager->field_0x68 + 0x117) = val;
  return;
}


// --- SetCameraControlMouseWheelRotate  @005ff000  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetCameraControlMouseWheelRotate(val : Boolean) */

void __stdcall SetCameraControlMouseWheelRotate(bool val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)&pDVar1->submanager->field_0x68 + 0x116) = val;
  return;
}


// --- SetCameraCurrentTrackIndex  @005ff2d4  body=43  c=0/3 ---
//   callees: FUN_00599890, GetCameraTrackManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraCurrentTrackIndex(currenttrackindex: Integer) */

void __stdcall SetCameraCurrentTrackIndex(int currenttrackindex)

{
  undefined *puVar1;
  
  GetDMScriptRoot();
  puVar1 = GetCameraTrackManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetCameraTrackManager();
    FUN_00599890(puVar1,currenttrackindex);
  }
  return;
}


// --- SetCameraDepthOfView  @00600a04  body=28  c=0/3 ---
//   callees: FUN_004ce890, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraDepthOfView(const d : Float) */

void __stdcall SetCameraDepthOfView(float d)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  GetCameraManager((undefined *)pDVar1->submanager);
  FUN_004ce890();
  return;
}


// --- SetCameraDistToGroups  @00600754  body=29  c=0/2 ---
//   callees: GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraDistToGroups(disttogroups: Float) */

void __stdcall SetCameraDistToGroups(float disttogroups)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraInfoManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x118) = disttogroups;
  return;
}


// --- SetCameraDynamicDOF  @00600a34  body=29  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraDynamicDOF(const dynamicdof : Boolean) */

void __stdcall SetCameraDynamicDOF(bool dynamicdof)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  puVar2[0x364] = dynamicdof;
  return;
}


// --- SetCameraDynamicFocalLength  @00600898  body=29  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraDynamicFocalLength(adynamicfocallength : Boolean) */

void __stdcall SetCameraDynamicFocalLength(bool adynamicfocallength)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  puVar2[0x34c] = adynamicfocallength;
  return;
}


// --- SetCameraEventDistance  @006010ec  body=26  c=0/2 ---
//   callees: FUN_007414f0, GetDMScriptRoot


/* DWS-native: procedure SetCameraEventDistance(const dist : Float) */

void __stdcall SetCameraEventDistance(float dist)

{
  DMScriptRoot *pDVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  pDVar1 = GetDMScriptRoot();
  FUN_007414f0(*(undefined4 *)&pDVar1->submanager->field_0x68,extraout_EDX,extraout_ECX,dist);
  return;
}


// --- SetCameraEventWheelDelta  @00601060  body=139  c=0/3 ---
//   callees: FUN_007414f0, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraEventWheelDelta(const wheeldelta : Integer) */

void __stdcall SetCameraEventWheelDelta(int wheeldelta)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  float *pfVar3;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  float fVar4;
  
  if (wheeldelta < 1) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    pfVar3 = (float *)(puVar2 + 0x294);
    pDVar1 = GetDMScriptRoot();
    fVar4 = *(float *)(*(int *)&pDVar1->submanager->field_0x68 + 0x10c) + *pfVar3;
    pDVar1 = GetDMScriptRoot();
    FUN_007414f0(*(undefined4 *)&pDVar1->submanager->field_0x68,extraout_EDX_00,extraout_ECX_00,
                 fVar4);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    pfVar3 = (float *)(puVar2 + 0x294);
    pDVar1 = GetDMScriptRoot();
    fVar4 = *pfVar3 - *(float *)(*(int *)&pDVar1->submanager->field_0x68 + 0x10c);
    pDVar1 = GetDMScriptRoot();
    FUN_007414f0(*(undefined4 *)&pDVar1->submanager->field_0x68,extraout_EDX,extraout_ECX,fVar4);
  }
  return;
}


// --- SetCameraFocalLengthInfo  @00600d90  body=73  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraFocalLengthInfo(const minfocallength, maxfocallength,
   focallengthpower : Float) */

void __stdcall
SetCameraFocalLengthInfo(float minfocallength,float maxfocallength,float focallengthpower)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x350) = minfocallength;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x354) = maxfocallength;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x360) = focallengthpower;
  return;
}


// --- SetCameraFreeRotationInfo  @00600ca4  body=122  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraFreeRotationInfo(const minheightminangle, minheightmaxangle,
   maxheightminangle, maxheightmaxangle, anglelerppower, mindisttotargetobject,
   maxdisttotargetobject, maxheightlerpfactor : Float) */

void __stdcall
SetCameraFreeRotationInfo
          (float minheightminangle,float minheightmaxangle,float maxheightminangle,
          float maxheightmaxangle,float anglelerppower,float mindisttotargetobject,
          float maxdisttotargetobject,float maxheightlerpfactor)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  float *pfVar4;
  float *pfVar5;
  byte bVar6;
  float local_24;
  float local_20;
  float local_1c;
  float local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  bVar6 = 0;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  pfVar4 = (float *)(puVar2 + 0x24c);
  pfVar5 = &local_24;
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
    *pfVar5 = *pfVar4;
    pfVar4 = pfVar4 + (uint)bVar6 * -2 + 1;
    pfVar5 = pfVar5 + (uint)bVar6 * -2 + 1;
  }
  local_24 = minheightminangle;
  local_20 = minheightmaxangle;
  local_1c = maxheightminangle;
  local_18 = maxheightmaxangle;
  local_14 = anglelerppower;
  local_10 = mindisttotargetobject;
  local_c = maxdisttotargetobject;
  local_8 = maxheightlerpfactor;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  pfVar4 = &local_24;
  pfVar5 = (float *)(puVar2 + 0x24c);
  for (iVar3 = 8; iVar3 != 0; iVar3 = iVar3 + -1) {
    *pfVar5 = *pfVar4;
    pfVar4 = pfVar4 + (uint)bVar6 * -2 + 1;
    pfVar5 = pfVar5 + (uint)bVar6 * -2 + 1;
  }
  return;
}


// --- SetCameraMarkObjectByHandle  @005ffd9c  body=51  c=0/4 ---
//   callees: FUN_007a8de8, GetCameraManager, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetCameraMarkObjectByHandle(gohandle: integer) */

void __stdcall SetCameraMarkObjectByHandle(int gohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetCameraManager((undefined *)pDVar1->submanager);
    FUN_007a8de8(puVar3,pTVar2);
  }
  return;
}


// --- SetCameraMouseDistanceSpeed  @0060100c  body=26  c=0/2 ---
//   callees: FUN_00742aa0, GetDMScriptRoot


/* DWS-native: procedure SetCameraMouseDistanceSpeed(const val : Float) */

void __stdcall SetCameraMouseDistanceSpeed(float val)

{
  DMScriptRoot *pDVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00742aa0(*(undefined4 *)&pDVar1->submanager->field_0x68,extraout_EDX,extraout_ECX,val);
  return;
}


// --- SetCameraMouseRotateFactor  @00601044  body=26  c=0/2 ---
//   callees: FUN_00742ab0, GetDMScriptRoot


/* DWS-native: procedure SetCameraMouseRotateFactor(const val : Float) */

void __stdcall SetCameraMouseRotateFactor(float val)

{
  DMScriptRoot *pDVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00742ab0(*(undefined4 *)&pDVar1->submanager->field_0x68,extraout_EDX,extraout_ECX,val);
  return;
}


// --- SetCameraMoveSpeedToMark  @005ffbe8  body=40  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraMoveSpeedToMark(movespeedtomark: Float) */

void __stdcall SetCameraMoveSpeedToMark(float movespeedtomark)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    *(float *)(puVar2 + 0x1c0) = movespeedtomark;
  }
  return;
}


// --- SetCameraMoveToMarkObject  @005ffd04  body=39  c=0/3 ---
//   callees: FUN_007a8c14, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraMoveToMarkObject(movetomarkobject: Boolean) */

void __stdcall SetCameraMoveToMarkObject(bool movetomarkobject)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    FUN_007a8c14(puVar2,movetomarkobject);
  }
  return;
}


// --- SetCameraProgressEnable  @005fef88  body=29  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraProgressEnable(bval: Boolean) */

void __stdcall SetCameraProgressEnable(bool bval)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  puVar2[0x31e] = bval;
  return;
}


// --- SetCameraPropertiesFromFile  @006007c0  body=26  c=0/2 ---
//   callees: FUN_00753b38, GetDMScriptRoot


/* DWS-native: procedure SetCameraPropertiesFromFile(const sfilename: String) */

void __stdcall SetCameraPropertiesFromFile(char *sfilename)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00753b38(*(undefined4 *)&pDVar1->submanager->field_0x50,sfilename);
  return;
}


// --- SetCameraRelativeMarkQuarter  @005ffc98  body=46  c=0/4 ---
//   callees: FUN_007a8c0c, FUN_008471a4, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraRelativeMarkQuarter(const relativemarkquarter: String) */

void __stdcall SetCameraRelativeMarkQuarter(char *relativemarkquarter)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    uVar2 = FUN_008471a4(relativemarkquarter);
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetCameraManager((undefined *)pDVar1->submanager);
    FUN_007a8c0c(puVar3,uVar2);
  }
  return;
}


// --- SetCameraRestrictInfo  @00600bb4  body=120  c=0/3 ---
//   callees: FUN_007ab648, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraRestrictInfo(const leftx, rightx, forwardy, backwardy,
   heighttargetmin, sphereheight, sphereheightmin, spherelength, spherelengthmin : Float) */

void __stdcall
SetCameraRestrictInfo
          (float leftx,float rightx,float forwardy,float backwardy,float heighttargetmin,
          float sphereheight,float sphereheightmin,float spherelength,float spherelengthmin)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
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
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  pfVar4 = (float *)(puVar2 + 0x1f0);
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
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007ab648(puVar2,&local_28);
  return;
}


// --- SetCameraSceneScale  @00600e2c  body=49  c=0/4 ---
//   callees: FUN_004ce9f4, FUN_004cea30, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraSceneScale(const scenescalex, scenescaley : Float) */

void __stdcall SetCameraSceneScale(float scenescalex,float scenescaley)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  GetCameraManager((undefined *)pDVar1->submanager);
  FUN_004ce9f4();
  pDVar1 = GetDMScriptRoot();
  GetCameraManager((undefined *)pDVar1->submanager);
  FUN_004cea30();
  return;
}


// --- SetCameraTurnSpeedToMark  @005ffc40  body=40  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraTurnSpeedToMark(turnspeedtomark: Float) */

void __stdcall SetCameraTurnSpeedToMark(float turnspeedtomark)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    *(float *)(puVar2 + 0x1c4) = turnspeedtomark;
  }
  return;
}


// --- SetCameraTurnToMarkObject  @005ffd50  body=39  c=0/3 ---
//   callees: FUN_007a8d6c, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraTurnToMarkObject(turntomarkobject: Boolean) */

void __stdcall SetCameraTurnToMarkObject(bool turntomarkobject)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
    FUN_007a8d6c(puVar2,turntomarkobject);
  }
  return;
}


