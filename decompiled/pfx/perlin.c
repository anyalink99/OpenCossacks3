// =============================================================== //
// Bucket: pfx/perlin
// Functions: 42
// =============================================================== //
//
// Table of contents:
//   GetPFXPerlinPFXManagerAcceleration                           @ 006dedd4  body=81, callers=0
//   GetPFXPerlinPFXManagerAspectRatio                            @ 006df280  body=75, callers=0
//   GetPFXPerlinPFXManagerBlendingMode                           @ 006def18  body=88, callers=0
//   GetPFXPerlinPFXManagerBrightness                             @ 006df4d0  body=75, callers=0
//   GetPFXPerlinPFXManagerColorMode                              @ 006df30c  body=91, callers=0
//   GetPFXPerlinPFXManagerExisted                                @ 006dec60  body=57, callers=0
//   GetPFXPerlinPFXManagerFriction                               @ 006dee94  body=72, callers=0
//   GetPFXPerlinPFXManagerGamma                                  @ 006df55c  body=75, callers=0
//   GetPFXPerlinPFXManagerMixLSDiff0                             @ 006df050  body=64, callers=0
//   GetPFXPerlinPFXManagerMixLSDiff0Factor                       @ 006defc4  body=75, callers=0
//   GetPFXPerlinPFXManagerNoiseAmplitude                         @ 006df6e8  body=64, callers=0
//   GetPFXPerlinPFXManagerNoiseScale                             @ 006df668  body=64, callers=0
//   GetPFXPerlinPFXManagerNoiseSeed                              @ 006df5e8  body=64, callers=0
//   GetPFXPerlinPFXManagerParticleCount                          @ 006dec9c  body=63, callers=0
//   GetPFXPerlinPFXManagerParticleSize                           @ 006df0d0  body=77, callers=0
//   GetPFXPerlinPFXManagerRotation                               @ 006df1f4  body=75, callers=0
//   GetPFXPerlinPFXManagerShareLibMaterialName                   @ 006df160  body=81, callers=0
//   GetPFXPerlinPFXManagerSmoothness                             @ 006df444  body=75, callers=0
//   GetPFXPerlinPFXManagerSpritesPerTexture                      @ 006df768  body=91, callers=0
//   GetPFXPerlinPFXManagerTexMapSize                             @ 006df3c4  body=64, callers=0
//   GetPFXPerlinPFXManagerZSort                                  @ 006decdc  body=61, callers=0
//   GetPFXPerlinPFXManagerZTest                                  @ 006ded58  body=61, callers=0
//   SetPFXPerlinPFXManagerAcceleration                           @ 006dee28  body=105, callers=0
//   SetPFXPerlinPFXManagerAspectRatio                            @ 006df2cc  body=62, callers=0
//   SetPFXPerlinPFXManagerBlendingMode                           @ 006def70  body=83, callers=0
//   SetPFXPerlinPFXManagerBrightness                             @ 006df51c  body=62, callers=0
//   SetPFXPerlinPFXManagerColorMode                              @ 006df368  body=92, callers=0
//   SetPFXPerlinPFXManagerFriction                               @ 006deedc  body=60, callers=0
//   SetPFXPerlinPFXManagerGamma                                  @ 006df5a8  body=62, callers=0
//   SetPFXPerlinPFXManagerMixLSDiff0                             @ 006df090  body=63, callers=0
//   SetPFXPerlinPFXManagerMixLSDiff0Factor                       @ 006df010  body=63, callers=0
//   SetPFXPerlinPFXManagerNoiseAmplitude                         @ 006df728  body=62, callers=0
//   SetPFXPerlinPFXManagerNoiseScale                             @ 006df6a8  body=62, callers=0
//   SetPFXPerlinPFXManagerNoiseSeed                              @ 006df628  body=62, callers=0
//   SetPFXPerlinPFXManagerParticleSize                           @ 006df120  body=63, callers=0
//   SetPFXPerlinPFXManagerRotation                               @ 006df240  body=62, callers=0
//   SetPFXPerlinPFXManagerShareLibMaterialName                   @ 006df1b4  body=62, callers=0
//   SetPFXPerlinPFXManagerSmoothness                             @ 006df490  body=62, callers=0
//   SetPFXPerlinPFXManagerSpritesPerTexture                      @ 006df7c4  body=92, callers=0
//   SetPFXPerlinPFXManagerTexMapSize                             @ 006df404  body=62, callers=0
//   SetPFXPerlinPFXManagerZSort                                  @ 006ded1c  body=60, callers=0
//   SetPFXPerlinPFXManagerZTest                                  @ 006ded98  body=60, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006dedd4
// name:      GetPFXPerlinPFXManagerAcceleration
// signature: DWS-native: procedure GetPFXPerlinPFXManagerAcceleration(const managername: String; var x: Float; var y: Float; var z: Float)
// body_size: 81
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPFXPerlinPFXManagerAcceleration(const managername: String; var x: Float;
   var y: Float; var z: Float) */

void __stdcall GetPFXPerlinPFXManagerAcceleration(char *managername,float *x,float *y,float *z)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      iVar2 = *(int *)(*(int *)(iVar2 + 0x10) + 0x68);
      *x = *(float *)(iVar2 + 0x1c);
      *y = *(float *)(iVar2 + 0x20);
      *z = *(float *)(iVar2 + 0x24);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df280
// name:      GetPFXPerlinPFXManagerAspectRatio
// signature: DWS-native: function GetPFXPerlinPFXManagerAspectRatio(const managername: String): Float
// body_size: 75
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerAspectRatio(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerAspectRatio(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return *(float *)(*(int *)(iVar2 + 0x10) + 0xe8);
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006def18
// name:      GetPFXPerlinPFXManagerBlendingMode
// signature: DWS-native: function GetPFXPerlinPFXManagerBlendingMode(const managername: String): String
// body_size: 88
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerBlendingMode(const managername: String): String */

char * __stdcall GetPFXPerlinPFXManagerBlendingMode(char *managername)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),
                       in_stack_00000008);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    pcVar3 = (char *)FUN_00405454(managername,
                                  *(undefined4 *)
                                   (PTR_PTR_008fc658 +
                                   (uint)*(byte *)(*(int *)(iVar2 + 0x10) + 0x34) * 4));
    return pcVar3;
  }
  pcVar3 = (char *)FUN_00405400(managername);
  return pcVar3;
}


// ====================================================================== //
// addr:      006df4d0
// name:      GetPFXPerlinPFXManagerBrightness
// signature: DWS-native: function GetPFXPerlinPFXManagerBrightness(const managername: String): Float
// body_size: 75
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerBrightness(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerBrightness(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return *(float *)(*(int *)(iVar2 + 0x10) + 0x11c);
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006df30c
// name:      GetPFXPerlinPFXManagerColorMode
// signature: DWS-native: function GetPFXPerlinPFXManagerColorMode(const managername: String): String
// body_size: 91
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerColorMode(const managername: String): String */

char * __stdcall GetPFXPerlinPFXManagerColorMode(char *managername)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),
                       in_stack_00000008);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    pcVar3 = (char *)FUN_00405454(managername,
                                  *(undefined4 *)
                                   (PTR_PTR_008fbc40 +
                                   (uint)*(byte *)(*(int *)(iVar2 + 0x10) + 0x101) * 4));
    return pcVar3;
  }
  pcVar3 = (char *)FUN_00405400(managername);
  return pcVar3;
}


// ====================================================================== //
// addr:      006dec60
// name:      GetPFXPerlinPFXManagerExisted
// signature: DWS-native: function GetPFXPerlinPFXManagerExisted(const managername: String): Boolean
// body_size: 57
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXPerlinPFXManagerExisted(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return true;
  }
  return false;
}


// ====================================================================== //
// addr:      006dee94
// name:      GetPFXPerlinPFXManagerFriction
// signature: DWS-native: function GetPFXPerlinPFXManagerFriction(const managername: String): Float
// body_size: 72
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerFriction(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerFriction(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return *(float *)(*(int *)(iVar2 + 0x10) + 0x6c);
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006df55c
// name:      GetPFXPerlinPFXManagerGamma
// signature: DWS-native: function GetPFXPerlinPFXManagerGamma(const managername: String): Float
// body_size: 75
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerGamma(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerGamma(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return *(float *)(*(int *)(iVar2 + 0x10) + 0x120);
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006df050
// name:      GetPFXPerlinPFXManagerMixLSDiff0
// signature: DWS-native: function GetPFXPerlinPFXManagerMixLSDiff0(const managername: String): Boolean
// body_size: 64
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerMixLSDiff0(const managername: String): Boolean */

bool __stdcall GetPFXPerlinPFXManagerMixLSDiff0(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return (bool)*(undefined1 *)(*(int *)(iVar2 + 0x10) + 0xa0);
  }
  return false;
}


// ====================================================================== //
// addr:      006defc4
// name:      GetPFXPerlinPFXManagerMixLSDiff0Factor
// signature: DWS-native: function GetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String): Float
// body_size: 75
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerMixLSDiff0Factor(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return *(float *)(*(int *)(iVar2 + 0x10) + 0xa4);
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006df6e8
// name:      GetPFXPerlinPFXManagerNoiseAmplitude
// signature: DWS-native: function GetPFXPerlinPFXManagerNoiseAmplitude(const managername: String): Integer
// body_size: 64
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerNoiseAmplitude(const managername: String): Integer */

int __stdcall GetPFXPerlinPFXManagerNoiseAmplitude(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return *(int *)(*(int *)(iVar2 + 0x10) + 0x114);
  }
  return 0;
}


// ====================================================================== //
// addr:      006df668
// name:      GetPFXPerlinPFXManagerNoiseScale
// signature: DWS-native: function GetPFXPerlinPFXManagerNoiseScale(const managername: String): Integer
// body_size: 64
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerNoiseScale(const managername: String): Integer */

int __stdcall GetPFXPerlinPFXManagerNoiseScale(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return *(int *)(*(int *)(iVar2 + 0x10) + 0x110);
  }
  return 0;
}


// ====================================================================== //
// addr:      006df5e8
// name:      GetPFXPerlinPFXManagerNoiseSeed
// signature: DWS-native: function GetPFXPerlinPFXManagerNoiseSeed(const managername: String): Integer
// body_size: 64
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerNoiseSeed(const managername: String): Integer */

int __stdcall GetPFXPerlinPFXManagerNoiseSeed(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return *(int *)(*(int *)(iVar2 + 0x10) + 0x10c);
  }
  return 0;
}


// ====================================================================== //
// addr:      006dec9c
// name:      GetPFXPerlinPFXManagerParticleCount
// signature: DWS-native: function GetPFXPerlinPFXManagerParticleCount(const managername: String): Integer
// body_size: 63
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerParticleCount(const managername: String): Integer */

int __stdcall GetPFXPerlinPFXManagerParticleCount(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    iVar2 = (**(code **)(**(int **)(iVar2 + 0x10) + 0x50))();
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      006df0d0
// name:      GetPFXPerlinPFXManagerParticleSize
// signature: DWS-native: function GetPFXPerlinPFXManagerParticleSize(const managername: String): Float
// body_size: 77
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerParticleSize(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerParticleSize(char *managername)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x88),managername);
  fVar2 = 0.0;
  if ((iVar1 != 0) && (fVar2 = (float)FUN_0075f3c0(iVar1), SUB41(fVar2,0) == '\x01')) {
    fVar2 = *(float *)(*(int *)(iVar1 + 0x10) + 0x9c);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      006df1f4
// name:      GetPFXPerlinPFXManagerRotation
// signature: DWS-native: function GetPFXPerlinPFXManagerRotation(const managername: String): Float
// body_size: 75
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerRotation(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerRotation(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return *(float *)(*(int *)(iVar2 + 0x10) + 0xec);
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006df160
// name:      GetPFXPerlinPFXManagerShareLibMaterialName
// signature: DWS-native: function GetPFXPerlinPFXManagerShareLibMaterialName(const managername: String): String
// body_size: 81
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerShareLibMaterialName(const managername: String):
   String */

char * __stdcall GetPFXPerlinPFXManagerShareLibMaterialName(char *managername)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),
                       in_stack_00000008);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    pcVar3 = (char *)FUN_00405454(managername,*(undefined4 *)(*(int *)(iVar2 + 0x10) + 0xf8));
    return pcVar3;
  }
  pcVar3 = (char *)FUN_00405400(managername);
  return pcVar3;
}


// ====================================================================== //
// addr:      006df444
// name:      GetPFXPerlinPFXManagerSmoothness
// signature: DWS-native: function GetPFXPerlinPFXManagerSmoothness(const managername: String): Float
// body_size: 75
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerSmoothness(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerSmoothness(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return *(float *)(*(int *)(iVar2 + 0x10) + 0x118);
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006df768
// name:      GetPFXPerlinPFXManagerSpritesPerTexture
// signature: DWS-native: function GetPFXPerlinPFXManagerSpritesPerTexture(const managername: String): String
// body_size: 91
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerSpritesPerTexture(const managername: String): String
    */

char * __stdcall GetPFXPerlinPFXManagerSpritesPerTexture(char *managername)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),
                       in_stack_00000008);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    pcVar3 = (char *)FUN_00405454(managername,
                                  *(undefined4 *)
                                   (PTR_PTR_008fc288 +
                                   (uint)*(byte *)(*(int *)(iVar2 + 0x10) + 0x100) * 4));
    return pcVar3;
  }
  pcVar3 = (char *)FUN_00405400(managername);
  return pcVar3;
}


// ====================================================================== //
// addr:      006df3c4
// name:      GetPFXPerlinPFXManagerTexMapSize
// signature: DWS-native: function GetPFXPerlinPFXManagerTexMapSize(const managername: String): Integer
// body_size: 64
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerTexMapSize(const managername: String): Integer */

int __stdcall GetPFXPerlinPFXManagerTexMapSize(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return *(int *)(*(int *)(iVar2 + 0x10) + 0x108);
  }
  return 0;
}


// ====================================================================== //
// addr:      006decdc
// name:      GetPFXPerlinPFXManagerZSort
// signature: DWS-native: function GetPFXPerlinPFXManagerZSort(const managername: String): Boolean
// body_size: 61
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerZSort(const managername: String): Boolean */

bool __stdcall GetPFXPerlinPFXManagerZSort(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return (bool)*(undefined1 *)(*(int *)(iVar2 + 0x10) + 0x5e);
  }
  return false;
}


// ====================================================================== //
// addr:      006ded58
// name:      GetPFXPerlinPFXManagerZTest
// signature: DWS-native: function GetPFXPerlinPFXManagerZTest(const managername: String): Boolean
// body_size: 61
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPFXPerlinPFXManagerZTest(const managername: String): Boolean */

bool __stdcall GetPFXPerlinPFXManagerZTest(char *managername)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if ((iVar2 != 0) && (cVar1 = FUN_0075f3c0(iVar2), cVar1 == '\x01')) {
    return (bool)*(undefined1 *)(*(int *)(iVar2 + 0x10) + 0x5c);
  }
  return false;
}


// ====================================================================== //
// addr:      006dee28
// name:      SetPFXPerlinPFXManagerAcceleration
// signature: DWS-native: procedure SetPFXPerlinPFXManagerAcceleration(const managername: String; const x, y, z: Float)
// body_size: 105
// callers (0): (none)
// callees (4): FUN_0075f3c0, FUN_0076046c, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerAcceleration(const managername: String; const x, y,
   z: Float) */

void __stdcall SetPFXPerlinPFXManagerAcceleration(char *managername,float x,float y,float z)

{
  char cVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      FUN_00890d34(*(undefined4 *)(*(int *)(iVar2 + 0x10) + 0x68),0,extraout_ECX,x);
      FUN_00890d34(*(undefined4 *)(*(int *)(iVar2 + 0x10) + 0x68),1,extraout_ECX_00,y);
      FUN_00890d34(*(undefined4 *)(*(int *)(iVar2 + 0x10) + 0x68),2,extraout_ECX_01,z);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df2cc
// name:      SetPFXPerlinPFXManagerAspectRatio
// signature: DWS-native: procedure SetPFXPerlinPFXManagerAspectRatio(const managername: String; const val: Float)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0075f3c0, FUN_0076046c, FUN_0088cf24, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerAspectRatio(const managername: String; const val:
   Float) */

void __stdcall SetPFXPerlinPFXManagerAspectRatio(char *managername,float val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      FUN_0088cf24(*(undefined4 *)(iVar2 + 0x10));
    }
  }
  return;
}


// ====================================================================== //
// addr:      006def70
// name:      SetPFXPerlinPFXManagerBlendingMode
// signature: DWS-native: procedure SetPFXPerlinPFXManagerBlendingMode(const managername: String; const val: String)
// body_size: 83
// callers (0): (none)
// callees (4): FUN_0075f3c0, FUN_0076046c, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerBlendingMode(const managername: String; const val:
   String) */

void __stdcall SetPFXPerlinPFXManagerBlendingMode(char *managername,char *val)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  
  iVar3 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      uVar2 = FUN_00895358(PTR_PTR_008fc658,5,val,*(undefined1 *)(*(int *)(iVar3 + 0x10) + 0x34));
      *(undefined1 *)(*(int *)(iVar3 + 0x10) + 0x34) = uVar2;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df51c
// name:      SetPFXPerlinPFXManagerBrightness
// signature: DWS-native: procedure SetPFXPerlinPFXManagerBrightness(const managername: String; const val: Float)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0050c1d8, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerBrightness(const managername: String; const val:
   Float) */

void __stdcall SetPFXPerlinPFXManagerBrightness(char *managername,float val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      FUN_0050c1d8(*(undefined4 *)(iVar2 + 0x10));
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df368
// name:      SetPFXPerlinPFXManagerColorMode
// signature: DWS-native: procedure SetPFXPerlinPFXManagerColorMode(const managername: String; const val: String)
// body_size: 92
// callers (0): (none)
// callees (5): FUN_0075f3c0, FUN_0076046c, FUN_0088cf08, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerColorMode(const managername: String; const val:
   String) */

void __stdcall SetPFXPerlinPFXManagerColorMode(char *managername,char *val)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      iVar2 = *(int *)(iVar2 + 0x10);
      uVar3 = FUN_00895358(PTR_PTR_008fbc40,3,val,*(undefined1 *)(iVar2 + 0x101));
      FUN_0088cf08(iVar2,uVar3);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006deedc
// name:      SetPFXPerlinPFXManagerFriction
// signature: DWS-native: procedure SetPFXPerlinPFXManagerFriction(const managername: String; const val: Float)
// body_size: 60
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerFriction(const managername: String; const val: Float)
    */

void __stdcall SetPFXPerlinPFXManagerFriction(char *managername,float val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      *(float *)(*(int *)(iVar2 + 0x10) + 0x6c) = val;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df5a8
// name:      SetPFXPerlinPFXManagerGamma
// signature: DWS-native: procedure SetPFXPerlinPFXManagerGamma(const managername: String; const val: Float)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0050c214, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerGamma(const managername: String; const val: Float) */

void __stdcall SetPFXPerlinPFXManagerGamma(char *managername,float val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      FUN_0050c214(*(undefined4 *)(iVar2 + 0x10));
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df090
// name:      SetPFXPerlinPFXManagerMixLSDiff0
// signature: DWS-native: procedure SetPFXPerlinPFXManagerMixLSDiff0(const managername: String; const val: Boolean)
// body_size: 63
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerMixLSDiff0(const managername: String; const val:
   Boolean) */

void __stdcall SetPFXPerlinPFXManagerMixLSDiff0(char *managername,bool val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      *(bool *)(*(int *)(iVar2 + 0x10) + 0xa0) = val;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df010
// name:      SetPFXPerlinPFXManagerMixLSDiff0Factor
// signature: DWS-native: procedure SetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String; const val: Float)
// body_size: 63
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String; const
   val: Float) */

void __stdcall SetPFXPerlinPFXManagerMixLSDiff0Factor(char *managername,float val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      *(float *)(*(int *)(iVar2 + 0x10) + 0xa4) = val;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df728
// name:      SetPFXPerlinPFXManagerNoiseAmplitude
// signature: DWS-native: procedure SetPFXPerlinPFXManagerNoiseAmplitude(const managername: String; const val: Integer)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0050c15c, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerNoiseAmplitude(const managername: String; const val:
   Integer) */

void __stdcall SetPFXPerlinPFXManagerNoiseAmplitude(char *managername,int val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      FUN_0050c15c(*(undefined4 *)(iVar2 + 0x10),val);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df6a8
// name:      SetPFXPerlinPFXManagerNoiseScale
// signature: DWS-native: procedure SetPFXPerlinPFXManagerNoiseScale(const managername: String; const val: Integer)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0050c140, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerNoiseScale(const managername: String; const val:
   Integer) */

void __stdcall SetPFXPerlinPFXManagerNoiseScale(char *managername,int val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      FUN_0050c140(*(undefined4 *)(iVar2 + 0x10),val);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df628
// name:      SetPFXPerlinPFXManagerNoiseSeed
// signature: DWS-native: procedure SetPFXPerlinPFXManagerNoiseSeed(const managername: String; const val: Integer)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0050c124, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerNoiseSeed(const managername: String; const val:
   Integer) */

void __stdcall SetPFXPerlinPFXManagerNoiseSeed(char *managername,int val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      FUN_0050c124(*(undefined4 *)(iVar2 + 0x10),val);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df120
// name:      SetPFXPerlinPFXManagerParticleSize
// signature: DWS-native: procedure SetPFXPerlinPFXManagerParticleSize(const managername: String; const val: Float)
// body_size: 63
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerParticleSize(const managername: String; const val:
   Float) */

void __stdcall SetPFXPerlinPFXManagerParticleSize(char *managername,float val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      *(float *)(*(int *)(iVar2 + 0x10) + 0x9c) = val;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df240
// name:      SetPFXPerlinPFXManagerRotation
// signature: DWS-native: procedure SetPFXPerlinPFXManagerRotation(const managername: String; const val: Float)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0075f3c0, FUN_0076046c, FUN_0088cf7c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerRotation(const managername: String; const val: Float)
    */

void __stdcall SetPFXPerlinPFXManagerRotation(char *managername,float val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      FUN_0088cf7c(*(undefined4 *)(iVar2 + 0x10));
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df1b4
// name:      SetPFXPerlinPFXManagerShareLibMaterialName
// signature: DWS-native: procedure SetPFXPerlinPFXManagerShareLibMaterialName(const managername: String; const val: String)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0075f3c0, FUN_0076046c, FUN_0088cfcc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerShareLibMaterialName(const managername: String; const
   val: String) */

void __stdcall SetPFXPerlinPFXManagerShareLibMaterialName(char *managername,char *val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      FUN_0088cfcc(*(undefined4 *)(iVar2 + 0x10),val);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df490
// name:      SetPFXPerlinPFXManagerSmoothness
// signature: DWS-native: procedure SetPFXPerlinPFXManagerSmoothness(const managername: String; const val: Float)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0050c19c, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerSmoothness(const managername: String; const val:
   Float) */

void __stdcall SetPFXPerlinPFXManagerSmoothness(char *managername,float val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      FUN_0050c19c(*(undefined4 *)(iVar2 + 0x10));
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df7c4
// name:      SetPFXPerlinPFXManagerSpritesPerTexture
// signature: DWS-native: procedure SetPFXPerlinPFXManagerSpritesPerTexture(const managername: String; const val: String)
// body_size: 92
// callers (0): (none)
// callees (4): FUN_0075f3c0, FUN_0076046c, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerSpritesPerTexture(const managername: String; const
   val: String) */

void __stdcall SetPFXPerlinPFXManagerSpritesPerTexture(char *managername,char *val)

{
  int *piVar1;
  char cVar2;
  int iVar3;
  undefined4 uVar4;
  
  iVar3 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar3 != 0) {
    cVar2 = FUN_0075f3c0(iVar3);
    if (cVar2 == '\x01') {
      piVar1 = *(int **)(iVar3 + 0x10);
      uVar4 = FUN_00895358(PTR_PTR_008fc288,1,val,(char)piVar1[0x40]);
      (**(code **)(*piVar1 + 0x58))(piVar1,uVar4);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006df404
// name:      SetPFXPerlinPFXManagerTexMapSize
// signature: DWS-native: procedure SetPFXPerlinPFXManagerTexMapSize(const managername: String; const val: Integer)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0050c0e4, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerTexMapSize(const managername: String; const val:
   Integer) */

void __stdcall SetPFXPerlinPFXManagerTexMapSize(char *managername,int val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      FUN_0050c0e4(*(undefined4 *)(iVar2 + 0x10),val);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006ded1c
// name:      SetPFXPerlinPFXManagerZSort
// signature: DWS-native: procedure SetPFXPerlinPFXManagerZSort(const managername: String; const val: Boolean)
// body_size: 60
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerZSort(const managername: String; const val: Boolean)
    */

void __stdcall SetPFXPerlinPFXManagerZSort(char *managername,bool val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      *(bool *)(*(int *)(iVar2 + 0x10) + 0x5e) = val;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006ded98
// name:      SetPFXPerlinPFXManagerZTest
// signature: DWS-native: procedure SetPFXPerlinPFXManagerZTest(const managername: String; const val: Boolean)
// body_size: 60
// callers (0): (none)
// callees (3): FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPFXPerlinPFXManagerZTest(const managername: String; const val: Boolean)
    */

void __stdcall SetPFXPerlinPFXManagerZTest(char *managername,bool val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername);
  if (iVar2 != 0) {
    cVar1 = FUN_0075f3c0(iVar2);
    if (cVar1 == '\x01') {
      *(bool *)(*(int *)(iVar2 + 0x10) + 0x5c) = val;
    }
  }
  return;
}


