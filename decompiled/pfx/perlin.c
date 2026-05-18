// =============================================================== //
// Bucket: pfx/perlin
// Functions: 42
// =============================================================== //
//
// Table of contents:
//   GetPFXPerlinPFXManagerAcceleration                           @ 006dedd4  body=81, c=0/3
//   GetPFXPerlinPFXManagerAspectRatio                            @ 006df280  body=75, c=0/3
//   GetPFXPerlinPFXManagerBlendingMode                           @ 006def18  body=88, c=0/5
//   GetPFXPerlinPFXManagerBrightness                             @ 006df4d0  body=75, c=0/3
//   GetPFXPerlinPFXManagerColorMode                              @ 006df30c  body=91, c=0/5
//   GetPFXPerlinPFXManagerExisted                                @ 006dec60  body=57, c=0/3
//   GetPFXPerlinPFXManagerFriction                               @ 006dee94  body=72, c=0/3
//   GetPFXPerlinPFXManagerGamma                                  @ 006df55c  body=75, c=0/3
//   GetPFXPerlinPFXManagerMixLSDiff0                             @ 006df050  body=64, c=0/3
//   GetPFXPerlinPFXManagerMixLSDiff0Factor                       @ 006defc4  body=75, c=0/3
//   GetPFXPerlinPFXManagerNoiseAmplitude                         @ 006df6e8  body=64, c=0/3
//   GetPFXPerlinPFXManagerNoiseScale                             @ 006df668  body=64, c=0/3
//   GetPFXPerlinPFXManagerNoiseSeed                              @ 006df5e8  body=64, c=0/3
//   GetPFXPerlinPFXManagerParticleCount                          @ 006dec9c  body=63, c=0/3
//   GetPFXPerlinPFXManagerParticleSize                           @ 006df0d0  body=77, c=0/3
//   GetPFXPerlinPFXManagerRotation                               @ 006df1f4  body=75, c=0/3
//   GetPFXPerlinPFXManagerShareLibMaterialName                   @ 006df160  body=81, c=0/5
//   GetPFXPerlinPFXManagerSmoothness                             @ 006df444  body=75, c=0/3
//   GetPFXPerlinPFXManagerSpritesPerTexture                      @ 006df768  body=91, c=0/5
//   GetPFXPerlinPFXManagerTexMapSize                             @ 006df3c4  body=64, c=0/3
//   GetPFXPerlinPFXManagerZSort                                  @ 006decdc  body=61, c=0/3
//   GetPFXPerlinPFXManagerZTest                                  @ 006ded58  body=61, c=0/3
//   SetPFXPerlinPFXManagerAcceleration                           @ 006dee28  body=105, c=0/4
//   SetPFXPerlinPFXManagerAspectRatio                            @ 006df2cc  body=62, c=0/4
//   SetPFXPerlinPFXManagerBlendingMode                           @ 006def70  body=83, c=0/4
//   SetPFXPerlinPFXManagerBrightness                             @ 006df51c  body=62, c=0/4
//   SetPFXPerlinPFXManagerColorMode                              @ 006df368  body=92, c=0/5
//   SetPFXPerlinPFXManagerFriction                               @ 006deedc  body=60, c=0/3
//   SetPFXPerlinPFXManagerGamma                                  @ 006df5a8  body=62, c=0/4
//   SetPFXPerlinPFXManagerMixLSDiff0                             @ 006df090  body=63, c=0/3
//   SetPFXPerlinPFXManagerMixLSDiff0Factor                       @ 006df010  body=63, c=0/3
//   SetPFXPerlinPFXManagerNoiseAmplitude                         @ 006df728  body=62, c=0/4
//   SetPFXPerlinPFXManagerNoiseScale                             @ 006df6a8  body=62, c=0/4
//   SetPFXPerlinPFXManagerNoiseSeed                              @ 006df628  body=62, c=0/4
//   SetPFXPerlinPFXManagerParticleSize                           @ 006df120  body=63, c=0/3
//   SetPFXPerlinPFXManagerRotation                               @ 006df240  body=62, c=0/4
//   SetPFXPerlinPFXManagerShareLibMaterialName                   @ 006df1b4  body=62, c=0/4
//   SetPFXPerlinPFXManagerSmoothness                             @ 006df490  body=62, c=0/4
//   SetPFXPerlinPFXManagerSpritesPerTexture                      @ 006df7c4  body=92, c=0/4
//   SetPFXPerlinPFXManagerTexMapSize                             @ 006df404  body=62, c=0/4
//   SetPFXPerlinPFXManagerZSort                                  @ 006ded1c  body=60, c=0/3
//   SetPFXPerlinPFXManagerZTest                                  @ 006ded98  body=60, c=0/3
//
// =============================================================== //

// --- GetPFXPerlinPFXManagerAcceleration  @006dedd4  body=81  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure GetPFXPerlinPFXManagerAcceleration(const managername: String; var x: Float;
   var y: Float; var z: Float) */

void __stdcall GetPFXPerlinPFXManagerAcceleration(char *managername,float *x,float *y,float *z)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      iVar3 = *(int *)(*(int *)(iVar3 + 0x10) + 0x68);
      *x = *(float *)(iVar3 + 0x1c);
      *y = *(float *)(iVar3 + 0x20);
      *z = *(float *)(iVar3 + 0x24);
    }
  }
  return;
}


// --- GetPFXPerlinPFXManagerAspectRatio  @006df280  body=75  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerAspectRatio(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerAspectRatio(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return *(float *)(*(int *)(iVar3 + 0x10) + 0xe8);
  }
  return 0.0;
}


// --- GetPFXPerlinPFXManagerBlendingMode  @006def18  body=88  c=0/5 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPFXPerlinPFXManagerBlendingMode(const managername: String): String */

char * __stdcall GetPFXPerlinPFXManagerBlendingMode(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),
                       in_stack_00000008);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    _System_LStrAsg((char **)managername,
                    *(char **)(PTR_PTR_008fc658 + (uint)*(byte *)(*(int *)(iVar3 + 0x10) + 0x34) * 4
                              ));
    return managername;
  }
  pcVar4 = _System_LStrClr((char **)managername);
  return pcVar4;
}


// --- GetPFXPerlinPFXManagerBrightness  @006df4d0  body=75  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerBrightness(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerBrightness(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return *(float *)(*(int *)(iVar3 + 0x10) + 0x11c);
  }
  return 0.0;
}


// --- GetPFXPerlinPFXManagerColorMode  @006df30c  body=91  c=0/5 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPFXPerlinPFXManagerColorMode(const managername: String): String */

char * __stdcall GetPFXPerlinPFXManagerColorMode(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),
                       in_stack_00000008);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    _System_LStrAsg((char **)managername,
                    *(char **)(PTR_PTR_008fbc40 +
                              (uint)*(byte *)(*(int *)(iVar3 + 0x10) + 0x101) * 4));
    return managername;
  }
  pcVar4 = _System_LStrClr((char **)managername);
  return pcVar4;
}


// --- GetPFXPerlinPFXManagerExisted  @006dec60  body=57  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXPerlinPFXManagerExisted(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return true;
  }
  return false;
}


// --- GetPFXPerlinPFXManagerFriction  @006dee94  body=72  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerFriction(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerFriction(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return *(float *)(*(int *)(iVar3 + 0x10) + 0x6c);
  }
  return 0.0;
}


// --- GetPFXPerlinPFXManagerGamma  @006df55c  body=75  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerGamma(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerGamma(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return *(float *)(*(int *)(iVar3 + 0x10) + 0x120);
  }
  return 0.0;
}


// --- GetPFXPerlinPFXManagerMixLSDiff0  @006df050  body=64  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerMixLSDiff0(const managername: String): Boolean */

bool __stdcall GetPFXPerlinPFXManagerMixLSDiff0(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return (bool)*(undefined1 *)(*(int *)(iVar3 + 0x10) + 0xa0);
  }
  return false;
}


// --- GetPFXPerlinPFXManagerMixLSDiff0Factor  @006defc4  body=75  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerMixLSDiff0Factor(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return *(float *)(*(int *)(iVar3 + 0x10) + 0xa4);
  }
  return 0.0;
}


// --- GetPFXPerlinPFXManagerNoiseAmplitude  @006df6e8  body=64  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerNoiseAmplitude(const managername: String): Integer */

int __stdcall GetPFXPerlinPFXManagerNoiseAmplitude(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return *(int *)(*(int *)(iVar3 + 0x10) + 0x114);
  }
  return 0;
}


// --- GetPFXPerlinPFXManagerNoiseScale  @006df668  body=64  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerNoiseScale(const managername: String): Integer */

int __stdcall GetPFXPerlinPFXManagerNoiseScale(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return *(int *)(*(int *)(iVar3 + 0x10) + 0x110);
  }
  return 0;
}


// --- GetPFXPerlinPFXManagerNoiseSeed  @006df5e8  body=64  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerNoiseSeed(const managername: String): Integer */

int __stdcall GetPFXPerlinPFXManagerNoiseSeed(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return *(int *)(*(int *)(iVar3 + 0x10) + 0x10c);
  }
  return 0;
}


// --- GetPFXPerlinPFXManagerParticleCount  @006dec9c  body=63  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerParticleCount(const managername: String): Integer */

int __stdcall GetPFXPerlinPFXManagerParticleCount(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    iVar3 = (**(code **)(**(int **)(iVar3 + 0x10) + 0x50))();
    return iVar3;
  }
  return 0;
}


// --- GetPFXPerlinPFXManagerParticleSize  @006df0d0  body=77  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerParticleSize(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerParticleSize(char *managername)

{
  undefined *puVar1;
  int iVar2;
  float fVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0x88),managername)
  ;
  fVar3 = 0.0;
  if ((iVar2 != 0) && (fVar3 = (float)FUN_0075f3c0(iVar2), SUB41(fVar3,0) == '\x01')) {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x10) + 0x9c);
  }
  return fVar3;
}


// --- GetPFXPerlinPFXManagerRotation  @006df1f4  body=75  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerRotation(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerRotation(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return *(float *)(*(int *)(iVar3 + 0x10) + 0xec);
  }
  return 0.0;
}


// --- GetPFXPerlinPFXManagerShareLibMaterialName  @006df160  body=81  c=0/5 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPFXPerlinPFXManagerShareLibMaterialName(const managername: String):
   String */

char * __stdcall GetPFXPerlinPFXManagerShareLibMaterialName(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),
                       in_stack_00000008);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    _System_LStrAsg((char **)managername,*(char **)(*(int *)(iVar3 + 0x10) + 0xf8));
    return managername;
  }
  pcVar4 = _System_LStrClr((char **)managername);
  return pcVar4;
}


// --- GetPFXPerlinPFXManagerSmoothness  @006df444  body=75  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerSmoothness(const managername: String): Float */

float __stdcall GetPFXPerlinPFXManagerSmoothness(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return *(float *)(*(int *)(iVar3 + 0x10) + 0x118);
  }
  return 0.0;
}


// --- GetPFXPerlinPFXManagerSpritesPerTexture  @006df768  body=91  c=0/5 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPFXPerlinPFXManagerSpritesPerTexture(const managername: String): String
    */

char * __stdcall GetPFXPerlinPFXManagerSpritesPerTexture(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),
                       in_stack_00000008);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    _System_LStrAsg((char **)managername,
                    *(char **)(PTR_PTR_008fc288 +
                              (uint)*(byte *)(*(int *)(iVar3 + 0x10) + 0x100) * 4));
    return managername;
  }
  pcVar4 = _System_LStrClr((char **)managername);
  return pcVar4;
}


// --- GetPFXPerlinPFXManagerTexMapSize  @006df3c4  body=64  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerTexMapSize(const managername: String): Integer */

int __stdcall GetPFXPerlinPFXManagerTexMapSize(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return *(int *)(*(int *)(iVar3 + 0x10) + 0x108);
  }
  return 0;
}


// --- GetPFXPerlinPFXManagerZSort  @006decdc  body=61  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerZSort(const managername: String): Boolean */

bool __stdcall GetPFXPerlinPFXManagerZSort(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return (bool)*(undefined1 *)(*(int *)(iVar3 + 0x10) + 0x5e);
  }
  return false;
}


// --- GetPFXPerlinPFXManagerZTest  @006ded58  body=61  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXPerlinPFXManagerZTest(const managername: String): Boolean */

bool __stdcall GetPFXPerlinPFXManagerZTest(char *managername)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x01')) {
    return (bool)*(undefined1 *)(*(int *)(iVar3 + 0x10) + 0x5c);
  }
  return false;
}


// --- SetPFXPerlinPFXManagerAcceleration  @006dee28  body=105  c=0/4 ---
//   callees: FUN_0075f3c0, FUN_0076046c, FUN_00890d34, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerAcceleration(const managername: String; const x, y,
   z: Float) */

void __stdcall SetPFXPerlinPFXManagerAcceleration(char *managername,float x,float y,float z)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      FUN_00890d34(*(undefined4 *)(*(int *)(iVar3 + 0x10) + 0x68),0,extraout_ECX,x);
      FUN_00890d34(*(undefined4 *)(*(int *)(iVar3 + 0x10) + 0x68),1,extraout_ECX_00,y);
      FUN_00890d34(*(undefined4 *)(*(int *)(iVar3 + 0x10) + 0x68),2,extraout_ECX_01,z);
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerAspectRatio  @006df2cc  body=62  c=0/4 ---
//   callees: FUN_0075f3c0, FUN_0076046c, FUN_0088cf24, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerAspectRatio(const managername: String; const val:
   Float) */

void __stdcall SetPFXPerlinPFXManagerAspectRatio(char *managername,float val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      FUN_0088cf24(*(undefined4 *)(iVar3 + 0x10));
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerBlendingMode  @006def70  body=83  c=0/4 ---
//   callees: FUN_0075f3c0, FUN_0076046c, FUN_00895358, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerBlendingMode(const managername: String; const val:
   String) */

void __stdcall SetPFXPerlinPFXManagerBlendingMode(char *managername,char *val)

{
  char cVar1;
  undefined1 uVar2;
  undefined *puVar3;
  int iVar4;
  
  puVar3 = GetDMScriptRoot();
  iVar4 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar4 != 0) {
    cVar1 = FUN_0075f3c0(iVar4);
    if (cVar1 == '\x01') {
      uVar2 = FUN_00895358(PTR_PTR_008fc658,5,val,*(undefined1 *)(*(int *)(iVar4 + 0x10) + 0x34));
      *(undefined1 *)(*(int *)(iVar4 + 0x10) + 0x34) = uVar2;
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerBrightness  @006df51c  body=62  c=0/4 ---
//   callees: FUN_0050c1d8, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerBrightness(const managername: String; const val:
   Float) */

void __stdcall SetPFXPerlinPFXManagerBrightness(char *managername,float val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      FUN_0050c1d8(*(undefined4 *)(iVar3 + 0x10));
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerColorMode  @006df368  body=92  c=0/5 ---
//   callees: FUN_0075f3c0, FUN_0076046c, FUN_0088cf08, FUN_00895358, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerColorMode(const managername: String; const val:
   String) */

void __stdcall SetPFXPerlinPFXManagerColorMode(char *managername,char *val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      iVar3 = *(int *)(iVar3 + 0x10);
      uVar4 = FUN_00895358(PTR_PTR_008fbc40,3,val,*(undefined1 *)(iVar3 + 0x101));
      FUN_0088cf08(iVar3,uVar4);
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerFriction  @006deedc  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerFriction(const managername: String; const val: Float)
    */

void __stdcall SetPFXPerlinPFXManagerFriction(char *managername,float val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      *(float *)(*(int *)(iVar3 + 0x10) + 0x6c) = val;
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerGamma  @006df5a8  body=62  c=0/4 ---
//   callees: FUN_0050c214, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerGamma(const managername: String; const val: Float) */

void __stdcall SetPFXPerlinPFXManagerGamma(char *managername,float val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      FUN_0050c214(*(undefined4 *)(iVar3 + 0x10));
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerMixLSDiff0  @006df090  body=63  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerMixLSDiff0(const managername: String; const val:
   Boolean) */

void __stdcall SetPFXPerlinPFXManagerMixLSDiff0(char *managername,bool val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      *(bool *)(*(int *)(iVar3 + 0x10) + 0xa0) = val;
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerMixLSDiff0Factor  @006df010  body=63  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String; const
   val: Float) */

void __stdcall SetPFXPerlinPFXManagerMixLSDiff0Factor(char *managername,float val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      *(float *)(*(int *)(iVar3 + 0x10) + 0xa4) = val;
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerNoiseAmplitude  @006df728  body=62  c=0/4 ---
//   callees: FUN_0050c15c, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerNoiseAmplitude(const managername: String; const val:
   Integer) */

void __stdcall SetPFXPerlinPFXManagerNoiseAmplitude(char *managername,int val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      FUN_0050c15c(*(undefined4 *)(iVar3 + 0x10),val);
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerNoiseScale  @006df6a8  body=62  c=0/4 ---
//   callees: FUN_0050c140, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerNoiseScale(const managername: String; const val:
   Integer) */

void __stdcall SetPFXPerlinPFXManagerNoiseScale(char *managername,int val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      FUN_0050c140(*(undefined4 *)(iVar3 + 0x10),val);
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerNoiseSeed  @006df628  body=62  c=0/4 ---
//   callees: FUN_0050c124, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerNoiseSeed(const managername: String; const val:
   Integer) */

void __stdcall SetPFXPerlinPFXManagerNoiseSeed(char *managername,int val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      FUN_0050c124(*(undefined4 *)(iVar3 + 0x10),val);
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerParticleSize  @006df120  body=63  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerParticleSize(const managername: String; const val:
   Float) */

void __stdcall SetPFXPerlinPFXManagerParticleSize(char *managername,float val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      *(float *)(*(int *)(iVar3 + 0x10) + 0x9c) = val;
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerRotation  @006df240  body=62  c=0/4 ---
//   callees: FUN_0075f3c0, FUN_0076046c, FUN_0088cf7c, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerRotation(const managername: String; const val: Float)
    */

void __stdcall SetPFXPerlinPFXManagerRotation(char *managername,float val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      FUN_0088cf7c(*(undefined4 *)(iVar3 + 0x10));
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerShareLibMaterialName  @006df1b4  body=62  c=0/4 ---
//   callees: FUN_0075f3c0, FUN_0076046c, FUN_0088cfcc, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerShareLibMaterialName(const managername: String; const
   val: String) */

void __stdcall SetPFXPerlinPFXManagerShareLibMaterialName(char *managername,char *val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      FUN_0088cfcc(*(undefined4 *)(iVar3 + 0x10),val);
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerSmoothness  @006df490  body=62  c=0/4 ---
//   callees: FUN_0050c19c, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerSmoothness(const managername: String; const val:
   Float) */

void __stdcall SetPFXPerlinPFXManagerSmoothness(char *managername,float val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      FUN_0050c19c(*(undefined4 *)(iVar3 + 0x10));
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerSpritesPerTexture  @006df7c4  body=92  c=0/4 ---
//   callees: FUN_0075f3c0, FUN_0076046c, FUN_00895358, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerSpritesPerTexture(const managername: String; const
   val: String) */

void __stdcall SetPFXPerlinPFXManagerSpritesPerTexture(char *managername,char *val)

{
  int *piVar1;
  char cVar2;
  undefined *puVar3;
  int iVar4;
  undefined4 uVar5;
  
  puVar3 = GetDMScriptRoot();
  iVar4 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar4 != 0) {
    cVar2 = FUN_0075f3c0(iVar4);
    if (cVar2 == '\x01') {
      piVar1 = *(int **)(iVar4 + 0x10);
      uVar5 = FUN_00895358(PTR_PTR_008fc288,1,val,(char)piVar1[0x40]);
      (**(code **)(*piVar1 + 0x58))(piVar1,uVar5);
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerTexMapSize  @006df404  body=62  c=0/4 ---
//   callees: FUN_0050c0e4, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerTexMapSize(const managername: String; const val:
   Integer) */

void __stdcall SetPFXPerlinPFXManagerTexMapSize(char *managername,int val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      FUN_0050c0e4(*(undefined4 *)(iVar3 + 0x10),val);
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerZSort  @006ded1c  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerZSort(const managername: String; const val: Boolean)
    */

void __stdcall SetPFXPerlinPFXManagerZSort(char *managername,bool val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      *(bool *)(*(int *)(iVar3 + 0x10) + 0x5e) = val;
    }
  }
  return;
}


// --- SetPFXPerlinPFXManagerZTest  @006ded98  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXPerlinPFXManagerZTest(const managername: String; const val: Boolean)
    */

void __stdcall SetPFXPerlinPFXManagerZTest(char *managername,bool val)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x88),managername)
  ;
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x01') {
      *(bool *)(*(int *)(iVar3 + 0x10) + 0x5c) = val;
    }
  }
  return;
}


