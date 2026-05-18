// =============================================================== //
// Bucket: pfx/fire
// Functions: 36
// =============================================================== //
//
// Table of contents:
//   GetPFXFireFXManagerDisabled                                  @ 006e0124  body=61, c=0/3
//   GetPFXFireFXManagerExisted                                   @ 006df980  body=32, c=0/2
//   GetPFXFireFXManagerFireBurst                                 @ 006e001c  body=72, c=0/3
//   GetPFXFireFXManagerFireCrown                                 @ 006dff1c  body=72, c=0/3
//   GetPFXFireFXManagerFireDensity                               @ 006dfe14  body=72, c=0/3
//   GetPFXFireFXManagerFireDir                                   @ 006df9e0  body=118, c=0/3
//   GetPFXFireFXManagerFireEvaporation                           @ 006dfe98  body=72, c=0/3
//   GetPFXFireFXManagerFireRadius                                @ 006e00a0  body=72, c=0/3
//   GetPFXFireFXManagerInitialDir                                @ 006dfab4  body=118, c=0/3
//   GetPFXFireFXManagerInnerColor                                @ 006dfc8c  body=118, c=0/3
//   GetPFXFireFXManagerMaxParticles                              @ 006dfb88  body=61, c=0/3
//   GetPFXFireFXManagerNoZWrite                                  @ 006e031c  body=61, c=0/3
//   GetPFXFireFXManagerOuterColor                                @ 006dfd50  body=118, c=0/3
//   GetPFXFireFXManagerParticleCount                             @ 006df9a0  body=61, c=0/3
//   GetPFXFireFXManagerParticleInterval                          @ 006e021c  body=72, c=0/3
//   GetPFXFireFXManagerParticleLife                              @ 006dffa0  body=61, c=0/3
//   GetPFXFireFXManagerParticleSize                              @ 006dfc08  body=72, c=0/3
//   GetPFXFireFXManagerPaused                                    @ 006e01a0  body=61, c=0/3
//   GetPFXFireFXManagerUseInterval                               @ 006e02a0  body=61, c=0/3
//   SetPFXFireFXManagerDisabled                                  @ 006e0164  body=60, c=0/3
//   SetPFXFireFXManagerFireBurst                                 @ 006e0064  body=60, c=0/3
//   SetPFXFireFXManagerFireCrown                                 @ 006dff64  body=60, c=0/3
//   SetPFXFireFXManagerFireDensity                               @ 006dfe5c  body=60, c=0/3
//   SetPFXFireFXManagerFireDir                                   @ 006dfa58  body=90, c=0/5
//   SetPFXFireFXManagerFireEvaporation                           @ 006dfee0  body=60, c=0/3
//   SetPFXFireFXManagerFireRadius                                @ 006e00e8  body=60, c=0/3
//   SetPFXFireFXManagerInitialDir                                @ 006dfb2c  body=90, c=0/5
//   SetPFXFireFXManagerInnerColor                                @ 006dfd04  body=74, c=0/4
//   SetPFXFireFXManagerMaxParticles                              @ 006dfbc8  body=62, c=0/4
//   SetPFXFireFXManagerNoZWrite                                  @ 006e035c  body=60, c=0/3
//   SetPFXFireFXManagerOuterColor                                @ 006dfdc8  body=74, c=0/4
//   SetPFXFireFXManagerParticleInterval                          @ 006e0264  body=60, c=0/3
//   SetPFXFireFXManagerParticleLife                              @ 006dffe0  body=60, c=0/3
//   SetPFXFireFXManagerParticleSize                              @ 006dfc50  body=60, c=0/3
//   SetPFXFireFXManagerPaused                                    @ 006e01e0  body=60, c=0/3
//   SetPFXFireFXManagerUseInterval                               @ 006e02e0  body=60, c=0/3
//
// =============================================================== //

// --- GetPFXFireFXManagerDisabled  @006e0124  body=61  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerDisabled(const managername: String): Boolean */

bool __stdcall GetPFXFireFXManagerDisabled(char *managername)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    return (bool)*(undefined1 *)(*(int *)(iVar3 + 0x10) + 0x78);
  }
  return false;
}


// --- GetPFXFireFXManagerExisted  @006df980  body=32  c=0/2 ---
//   callees: FUN_007608a4, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerExisted(const managername: String): Boolean */

bool __stdcall GetPFXFireFXManagerExisted(char *managername)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_007608a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  return (bool)uVar1;
}


// --- GetPFXFireFXManagerFireBurst  @006e001c  body=72  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerFireBurst(const managername: String): Float */

float __stdcall GetPFXFireFXManagerFireBurst(char *managername)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    return *(float *)(*(int *)(iVar3 + 0x10) + 0x70);
  }
  return 0.0;
}


// --- GetPFXFireFXManagerFireCrown  @006dff1c  body=72  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerFireCrown(const managername: String): Float */

float __stdcall GetPFXFireFXManagerFireCrown(char *managername)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    return *(float *)(*(int *)(iVar3 + 0x10) + 0x58);
  }
  return 0.0;
}


// --- GetPFXFireFXManagerFireDensity  @006dfe14  body=72  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerFireDensity(const managername: String): Float */

float __stdcall GetPFXFireFXManagerFireDensity(char *managername)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    return *(float *)(*(int *)(iVar3 + 0x10) + 0x50);
  }
  return 0.0;
}


// --- GetPFXFireFXManagerFireDir  @006df9e0  body=118  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure GetPFXFireFXManagerFireDir(const managername: String; var x: Float; var y:
   Float; var z: Float; var w: Float) */

void __stdcall GetPFXFireFXManagerFireDir(char *managername,float *x,float *y,float *z,float *w)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    iVar3 = *(int *)(*(int *)(iVar3 + 0x10) + 0x38);
    *x = *(float *)(iVar3 + 0x1c);
    *y = *(float *)(iVar3 + 0x20);
    *z = *(float *)(iVar3 + 0x24);
    *w = *(float *)(iVar3 + 0x28);
    return;
  }
  *x = 0.0;
  *y = 0.0;
  *z = 0.0;
  *w = 0.0;
  return;
}


// --- GetPFXFireFXManagerFireEvaporation  @006dfe98  body=72  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerFireEvaporation(const managername: String): Float */

float __stdcall GetPFXFireFXManagerFireEvaporation(char *managername)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    return *(float *)(*(int *)(iVar3 + 0x10) + 0x54);
  }
  return 0.0;
}


// --- GetPFXFireFXManagerFireRadius  @006e00a0  body=72  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerFireRadius(const managername: String): Float */

float __stdcall GetPFXFireFXManagerFireRadius(char *managername)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    return *(float *)(*(int *)(iVar3 + 0x10) + 0x74);
  }
  return 0.0;
}


// --- GetPFXFireFXManagerInitialDir  @006dfab4  body=118  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure GetPFXFireFXManagerInitialDir(const managername: String; var x: Float; var
   y: Float; var z: Float; var w: Float) */

void __stdcall GetPFXFireFXManagerInitialDir(char *managername,float *x,float *y,float *z,float *w)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    iVar3 = *(int *)(*(int *)(iVar3 + 0x10) + 0x3c);
    *x = *(float *)(iVar3 + 0x1c);
    *y = *(float *)(iVar3 + 0x20);
    *z = *(float *)(iVar3 + 0x24);
    *w = *(float *)(iVar3 + 0x28);
    return;
  }
  *x = 0.0;
  *y = 0.0;
  *z = 0.0;
  *w = 0.0;
  return;
}


// --- GetPFXFireFXManagerInnerColor  @006dfc8c  body=118  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure GetPFXFireFXManagerInnerColor(const managername: String; var r: Float; var
   g: Float; var b: Float; var a: Float) */

void __stdcall GetPFXFireFXManagerInnerColor(char *managername,float *r,float *g,float *b,float *a)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    iVar3 = *(int *)(*(int *)(iVar3 + 0x10) + 0x68);
    *r = *(float *)(iVar3 + 0x18);
    *g = *(float *)(iVar3 + 0x1c);
    *b = *(float *)(iVar3 + 0x20);
    *a = *(float *)(iVar3 + 0x24);
    return;
  }
  *r = 0.0;
  *g = 0.0;
  *b = 0.0;
  *a = 0.0;
  return;
}


// --- GetPFXFireFXManagerMaxParticles  @006dfb88  body=61  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerMaxParticles(const managername: String): Integer */

int __stdcall GetPFXFireFXManagerMaxParticles(char *managername)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    return *(int *)(*(int *)(iVar3 + 0x10) + 0x44);
  }
  return 0;
}


// --- GetPFXFireFXManagerNoZWrite  @006e031c  body=61  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerNoZWrite(const managername: String): Boolean */

bool __stdcall GetPFXFireFXManagerNoZWrite(char *managername)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    return (bool)*(undefined1 *)(*(int *)(iVar3 + 0x10) + 0x7b);
  }
  return false;
}


// --- GetPFXFireFXManagerOuterColor  @006dfd50  body=118  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure GetPFXFireFXManagerOuterColor(const managername: String; var r: Float; var
   g: Float; var b: Float; var a: Float) */

void __stdcall GetPFXFireFXManagerOuterColor(char *managername,float *r,float *g,float *b,float *a)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    iVar3 = *(int *)(*(int *)(iVar3 + 0x10) + 0x6c);
    *r = *(float *)(iVar3 + 0x18);
    *g = *(float *)(iVar3 + 0x1c);
    *b = *(float *)(iVar3 + 0x20);
    *a = *(float *)(iVar3 + 0x24);
    return;
  }
  *r = 0.0;
  *g = 0.0;
  *b = 0.0;
  *a = 0.0;
  return;
}


// --- GetPFXFireFXManagerParticleCount  @006df9a0  body=61  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerParticleCount(const managername: String): Integer */

int __stdcall GetPFXFireFXManagerParticleCount(char *managername)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    return *(int *)(*(int *)(iVar3 + 0x10) + 100);
  }
  return 0;
}


// --- GetPFXFireFXManagerParticleInterval  @006e021c  body=72  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerParticleInterval(const managername: String): Float */

float __stdcall GetPFXFireFXManagerParticleInterval(char *managername)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    return *(float *)(*(int *)(iVar3 + 0x10) + 0x5c);
  }
  return 0.0;
}


// --- GetPFXFireFXManagerParticleLife  @006dffa0  body=61  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerParticleLife(const managername: String): Integer */

int __stdcall GetPFXFireFXManagerParticleLife(char *managername)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    return *(int *)(*(int *)(iVar3 + 0x10) + 0x48);
  }
  return 0;
}


// --- GetPFXFireFXManagerParticleSize  @006dfc08  body=72  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerParticleSize(const managername: String): Float */

float __stdcall GetPFXFireFXManagerParticleSize(char *managername)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    return *(float *)(*(int *)(iVar3 + 0x10) + 0x4c);
  }
  return 0.0;
}


// --- GetPFXFireFXManagerPaused  @006e01a0  body=61  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerPaused(const managername: String): Boolean */

bool __stdcall GetPFXFireFXManagerPaused(char *managername)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    return (bool)*(undefined1 *)(*(int *)(iVar3 + 0x10) + 0x79);
  }
  return false;
}


// --- GetPFXFireFXManagerUseInterval  @006e02a0  body=61  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: function GetPFXFireFXManagerUseInterval(const managername: String): Boolean */

bool __stdcall GetPFXFireFXManagerUseInterval(char *managername)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if ((iVar3 != 0) && (cVar1 = FUN_0075f3c0(iVar3), cVar1 == '\x02')) {
    return (bool)*(undefined1 *)(*(int *)(iVar3 + 0x10) + 0x7a);
  }
  return false;
}


// --- SetPFXFireFXManagerDisabled  @006e0164  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerDisabled(const managername: String; const val: Boolean)
    */

void __stdcall SetPFXFireFXManagerDisabled(char *managername,bool val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      *(bool *)(*(int *)(iVar3 + 0x10) + 0x78) = val;
    }
  }
  return;
}


// --- SetPFXFireFXManagerFireBurst  @006e0064  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerFireBurst(const managername: String; const val: Float)
    */

void __stdcall SetPFXFireFXManagerFireBurst(char *managername,float val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      *(float *)(*(int *)(iVar3 + 0x10) + 0x70) = val;
    }
  }
  return;
}


// --- SetPFXFireFXManagerFireCrown  @006dff64  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerFireCrown(const managername: String; const val: Float)
    */

void __stdcall SetPFXFireFXManagerFireCrown(char *managername,float val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      *(float *)(*(int *)(iVar3 + 0x10) + 0x58) = val;
    }
  }
  return;
}


// --- SetPFXFireFXManagerFireDensity  @006dfe5c  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerFireDensity(const managername: String; const val: Float)
    */

void __stdcall SetPFXFireFXManagerFireDensity(char *managername,float val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      *(float *)(*(int *)(iVar3 + 0x10) + 0x50) = val;
    }
  }
  return;
}


// --- SetPFXFireFXManagerFireDir  @006dfa58  body=90  c=0/5 ---
//   callees: FUN_0075f3c0, FUN_0076046c, FUN_00890cd0, GetDMScriptRoot, _Vector_Init4Reversed


/* DWS-native: procedure SetPFXFireFXManagerFireDir(const managername: String; x, y, z, w: Float) */

void __stdcall SetPFXFireFXManagerFireDir(char *managername,float x,float y,float z,float w)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined1 local_14 [16];
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      _Vector_Init4Reversed(local_14);
      FUN_00890cd0(*(undefined4 *)(*(int *)(iVar3 + 0x10) + 0x38),local_14);
    }
  }
  return;
}


// --- SetPFXFireFXManagerFireEvaporation  @006dfee0  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerFireEvaporation(const managername: String; const val:
   Float) */

void __stdcall SetPFXFireFXManagerFireEvaporation(char *managername,float val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      *(float *)(*(int *)(iVar3 + 0x10) + 0x54) = val;
    }
  }
  return;
}


// --- SetPFXFireFXManagerFireRadius  @006e00e8  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerFireRadius(const managername: String; const val: Float)
    */

void __stdcall SetPFXFireFXManagerFireRadius(char *managername,float val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      *(float *)(*(int *)(iVar3 + 0x10) + 0x74) = val;
    }
  }
  return;
}


// --- SetPFXFireFXManagerInitialDir  @006dfb2c  body=90  c=0/5 ---
//   callees: FUN_0075f3c0, FUN_0076046c, FUN_00890cd0, GetDMScriptRoot, _Vector_Init4Reversed


/* DWS-native: procedure SetPFXFireFXManagerInitialDir(const managername: String; x, y, z, w: Float)
    */

void __stdcall SetPFXFireFXManagerInitialDir(char *managername,float x,float y,float z,float w)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined1 local_14 [16];
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      _Vector_Init4Reversed(local_14);
      FUN_00890cd0(*(undefined4 *)(*(int *)(iVar3 + 0x10) + 0x3c),local_14);
    }
  }
  return;
}


// --- SetPFXFireFXManagerInnerColor  @006dfd04  body=74  c=0/4 ---
//   callees: FUN_004e9bf0, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerInnerColor(const managername: String; r, g, b, a: Float)
    */

void __stdcall SetPFXFireFXManagerInnerColor(char *managername,float r,float g,float b,float a)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      FUN_004e9bf0(*(undefined4 *)(*(int *)(iVar3 + 0x10) + 0x68));
    }
  }
  return;
}


// --- SetPFXFireFXManagerMaxParticles  @006dfbc8  body=62  c=0/4 ---
//   callees: FUN_0075f3c0, FUN_0076046c, FUN_008858c0, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerMaxParticles(const managername: String; const val:
   Integer) */

void __stdcall SetPFXFireFXManagerMaxParticles(char *managername,int val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      FUN_008858c0(*(undefined4 *)(iVar3 + 0x10),val);
    }
  }
  return;
}


// --- SetPFXFireFXManagerNoZWrite  @006e035c  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerNoZWrite(const managername: String; const val: Boolean)
    */

void __stdcall SetPFXFireFXManagerNoZWrite(char *managername,bool val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      *(bool *)(*(int *)(iVar3 + 0x10) + 0x7b) = val;
    }
  }
  return;
}


// --- SetPFXFireFXManagerOuterColor  @006dfdc8  body=74  c=0/4 ---
//   callees: FUN_004e9bf0, FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerOuterColor(const managername: String; r, g, b, a: Float)
    */

void __stdcall SetPFXFireFXManagerOuterColor(char *managername,float r,float g,float b,float a)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      FUN_004e9bf0(*(undefined4 *)(*(int *)(iVar3 + 0x10) + 0x6c));
    }
  }
  return;
}


// --- SetPFXFireFXManagerParticleInterval  @006e0264  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerParticleInterval(const managername: String; const val:
   Float) */

void __stdcall SetPFXFireFXManagerParticleInterval(char *managername,float val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      *(float *)(*(int *)(iVar3 + 0x10) + 0x5c) = val;
    }
  }
  return;
}


// --- SetPFXFireFXManagerParticleLife  @006dffe0  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerParticleLife(const managername: String; const val:
   Integer) */

void __stdcall SetPFXFireFXManagerParticleLife(char *managername,int val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      *(int *)(*(int *)(iVar3 + 0x10) + 0x48) = val;
    }
  }
  return;
}


// --- SetPFXFireFXManagerParticleSize  @006dfc50  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerParticleSize(const managername: String; const val:
   Float) */

void __stdcall SetPFXFireFXManagerParticleSize(char *managername,float val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      *(float *)(*(int *)(iVar3 + 0x10) + 0x4c) = val;
    }
  }
  return;
}


// --- SetPFXFireFXManagerPaused  @006e01e0  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerPaused(const managername: String; const val: Boolean) */

void __stdcall SetPFXFireFXManagerPaused(char *managername,bool val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      *(bool *)(*(int *)(iVar3 + 0x10) + 0x79) = val;
    }
  }
  return;
}


// --- SetPFXFireFXManagerUseInterval  @006e02e0  body=60  c=0/3 ---
//   callees: FUN_0075f3c0, FUN_0076046c, GetDMScriptRoot


/* DWS-native: procedure SetPFXFireFXManagerUseInterval(const managername: String; const val:
   Boolean) */

void __stdcall SetPFXFireFXManagerUseInterval(char *managername,bool val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername);
  if (iVar3 != 0) {
    cVar1 = FUN_0075f3c0(iVar3);
    if (cVar1 == '\x02') {
      *(bool *)(*(int *)(iVar3 + 0x10) + 0x7a) = val;
    }
  }
  return;
}


