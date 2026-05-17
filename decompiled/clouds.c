// =============================================================== //
// Bucket: clouds
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   GetCloudsActive                                              @ 0060335c  body=46, callers=0
//   GetCloudsFogDensity                                          @ 00603490  body=50, callers=0
//   GetCloudsHeight                                              @ 00603428  body=50, callers=0
//   GetCloudsHorizont                                            @ 006033c0  body=50, callers=0
//   GetCloudsSpeedFactor                                         @ 0060328c  body=57, callers=0
//   GetCloudsVisible                                             @ 006032fc  body=43, callers=0
//   SetCloudsActive                                              @ 00603328  body=51, callers=0
//   SetCloudsFogDensity                                          @ 0060345c  body=51, callers=0
//   SetCloudsHeight                                              @ 006033f4  body=51, callers=0
//   SetCloudsHorizont                                            @ 0060338c  body=51, callers=0
//   SetCloudsSpeedFactor                                         @ 00603258  body=51, callers=0
//   SetCloudsVisible                                             @ 006032c8  body=50, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0060335c
// name:      GetCloudsActive
// signature: DWS-native: function GetCloudsActive(): Boolean
// body_size: 46
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCloudsActive(): Boolean */

bool __stdcall GetCloudsActive(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_BL = *(undefined1 *)(*(int *)(iVar1 + 0xb4) + 0xa0);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00603490
// name:      GetCloudsFogDensity
// signature: DWS-native: function GetCloudsFogDensity : Float
// body_size: 50
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCloudsFogDensity : Float */

float __stdcall GetCloudsFogDensity(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705e08();
  if (*(int *)((int)fVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar2 = FUN_00705e08();
    fVar1 = *(float *)(*(int *)(iVar2 + 0xb4) + 0xac);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      00603428
// name:      GetCloudsHeight
// signature: DWS-native: function GetCloudsHeight : Float
// body_size: 50
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCloudsHeight : Float */

float __stdcall GetCloudsHeight(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705e08();
  if (*(int *)((int)fVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar2 = FUN_00705e08();
    fVar1 = *(float *)(*(int *)(iVar2 + 0xb4) + 0xa8);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006033c0
// name:      GetCloudsHorizont
// signature: DWS-native: function GetCloudsHorizont : Float
// body_size: 50
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCloudsHorizont : Float */

float __stdcall GetCloudsHorizont(void)

{
  float fVar1;
  int iVar2;
  
  GetDMScriptRoot();
  fVar1 = (float)FUN_00705e08();
  if (*(int *)((int)fVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar2 = FUN_00705e08();
    fVar1 = *(float *)(*(int *)(iVar2 + 0xb4) + 0xa4);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      0060328c
// name:      GetCloudsSpeedFactor
// signature: DWS-native: function GetCloudsSpeedFactor(): Float
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCloudsSpeedFactor(): Float */

float __stdcall GetCloudsSpeedFactor(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb4) == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    fVar2 = *(float *)(*(int *)(iVar1 + 0xb4) + 0xb0);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      006032fc
// name:      GetCloudsVisible
// signature: DWS-native: function GetCloudsVisible(): Boolean
// body_size: 43
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCloudsVisible(): Boolean */

bool __stdcall GetCloudsVisible(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_BL = *(undefined1 *)(*(int *)(iVar1 + 0xb4) + 100);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00603328
// name:      SetCloudsActive
// signature: DWS-native: procedure SetCloudsActive(active: boolean)
// body_size: 51
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCloudsActive(active: boolean) */

void __stdcall SetCloudsActive(bool active)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(bool *)(*(int *)(iVar1 + 0xb4) + 0xa0) = active;
  }
  return;
}


// ====================================================================== //
// addr:      0060345c
// name:      SetCloudsFogDensity
// signature: DWS-native: procedure SetCloudsFogDensity(fogdensity : Float)
// body_size: 51
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCloudsFogDensity(fogdensity : Float) */

void __stdcall SetCloudsFogDensity(float fogdensity)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(float *)(*(int *)(iVar1 + 0xb4) + 0xac) = fogdensity;
  }
  return;
}


// ====================================================================== //
// addr:      006033f4
// name:      SetCloudsHeight
// signature: DWS-native: procedure SetCloudsHeight(height : Float)
// body_size: 51
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCloudsHeight(height : Float) */

void __stdcall SetCloudsHeight(float height)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(float *)(*(int *)(iVar1 + 0xb4) + 0xa8) = height;
  }
  return;
}


// ====================================================================== //
// addr:      0060338c
// name:      SetCloudsHorizont
// signature: DWS-native: procedure SetCloudsHorizont(horizont : Float)
// body_size: 51
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCloudsHorizont(horizont : Float) */

void __stdcall SetCloudsHorizont(float horizont)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(float *)(*(int *)(iVar1 + 0xb4) + 0xa4) = horizont;
  }
  return;
}


// ====================================================================== //
// addr:      00603258
// name:      SetCloudsSpeedFactor
// signature: DWS-native: procedure SetCloudsSpeedFactor(f : Float)
// body_size: 51
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCloudsSpeedFactor(f : Float) */

void __stdcall SetCloudsSpeedFactor(float f)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(float *)(*(int *)(iVar1 + 0xb4) + 0xb0) = f;
  }
  return;
}


// ====================================================================== //
// addr:      006032c8
// name:      SetCloudsVisible
// signature: DWS-native: procedure SetCloudsVisible(visible: boolean)
// body_size: 50
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCloudsVisible(visible: boolean) */

void __stdcall SetCloudsVisible(bool visible)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb4) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    (**(code **)(**(int **)(iVar1 + 0xb4) + 0x38))(*(int **)(iVar1 + 0xb4),visible);
  }
  return;
}


