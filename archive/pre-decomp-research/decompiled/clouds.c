// =============================================================== //
// Bucket: clouds
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   GetCloudsActive                                              @ 0060335c  body=46, c=0/2
//   GetCloudsFogDensity                                          @ 00603490  body=50, c=0/2
//   GetCloudsHeight                                              @ 00603428  body=50, c=0/2
//   GetCloudsHorizont                                            @ 006033c0  body=50, c=0/2
//   GetCloudsSpeedFactor                                         @ 0060328c  body=57, c=0/2
//   GetCloudsVisible                                             @ 006032fc  body=43, c=0/2
//   SetCloudsActive                                              @ 00603328  body=51, c=0/2
//   SetCloudsFogDensity                                          @ 0060345c  body=51, c=0/2
//   SetCloudsHeight                                              @ 006033f4  body=51, c=0/2
//   SetCloudsHorizont                                            @ 0060338c  body=51, c=0/2
//   SetCloudsSpeedFactor                                         @ 00603258  body=51, c=0/2
//   SetCloudsVisible                                             @ 006032c8  body=50, c=0/2
//
// =============================================================== //

// --- GetCloudsActive  @0060335c  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetCloudsActive(): Boolean */

bool __stdcall GetCloudsActive(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_BL = *(undefined1 *)(*(int *)(iVar1 + 0xb4) + 0xa0);
  }
  return (bool)unaff_BL;
}


// --- GetCloudsFogDensity  @00603490  body=50  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetCloudsFogDensity : Float */

float __stdcall GetCloudsFogDensity(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)GetVisualEffectManager();
  if (*(int *)((int)fVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar2 = GetVisualEffectManager();
    fVar1 = *(float *)(*(int *)(iVar2 + 0xb4) + 0xac);
  }
  return fVar1;
}


// --- GetCloudsHeight  @00603428  body=50  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetCloudsHeight : Float */

float __stdcall GetCloudsHeight(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)GetVisualEffectManager();
  if (*(int *)((int)fVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar2 = GetVisualEffectManager();
    fVar1 = *(float *)(*(int *)(iVar2 + 0xb4) + 0xa8);
  }
  return fVar1;
}


// --- GetCloudsHorizont  @006033c0  body=50  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetCloudsHorizont : Float */

float __stdcall GetCloudsHorizont(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)GetVisualEffectManager();
  if (*(int *)((int)fVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar2 = GetVisualEffectManager();
    fVar1 = *(float *)(*(int *)(iVar2 + 0xb4) + 0xa4);
  }
  return fVar1;
}


// --- GetCloudsSpeedFactor  @0060328c  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetCloudsSpeedFactor(): Float */

float __stdcall GetCloudsSpeedFactor(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb4) == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    fVar2 = *(float *)(*(int *)(iVar1 + 0xb4) + 0xb0);
  }
  return fVar2;
}


// --- GetCloudsVisible  @006032fc  body=43  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetCloudsVisible(): Boolean */

bool __stdcall GetCloudsVisible(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_BL = *(undefined1 *)(*(int *)(iVar1 + 0xb4) + 100);
  }
  return (bool)unaff_BL;
}


// --- SetCloudsActive  @00603328  body=51  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetCloudsActive(active: boolean) */

void __stdcall SetCloudsActive(bool active)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(bool *)(*(int *)(iVar1 + 0xb4) + 0xa0) = active;
  }
  return;
}


// --- SetCloudsFogDensity  @0060345c  body=51  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetCloudsFogDensity(fogdensity : Float) */

void __stdcall SetCloudsFogDensity(float fogdensity)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(float *)(*(int *)(iVar1 + 0xb4) + 0xac) = fogdensity;
  }
  return;
}


// --- SetCloudsHeight  @006033f4  body=51  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetCloudsHeight(height : Float) */

void __stdcall SetCloudsHeight(float height)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(float *)(*(int *)(iVar1 + 0xb4) + 0xa8) = height;
  }
  return;
}


// --- SetCloudsHorizont  @0060338c  body=51  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetCloudsHorizont(horizont : Float) */

void __stdcall SetCloudsHorizont(float horizont)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(float *)(*(int *)(iVar1 + 0xb4) + 0xa4) = horizont;
  }
  return;
}


// --- SetCloudsSpeedFactor  @00603258  body=51  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetCloudsSpeedFactor(f : Float) */

void __stdcall SetCloudsSpeedFactor(float f)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(float *)(*(int *)(iVar1 + 0xb4) + 0xb0) = f;
  }
  return;
}


// --- SetCloudsVisible  @006032c8  body=50  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetCloudsVisible(visible: boolean) */

void __stdcall SetCloudsVisible(bool visible)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    (**(code **)(**(int **)(iVar1 + 0xb4) + 0x38))(*(int **)(iVar1 + 0xb4),visible);
  }
  return;
}


