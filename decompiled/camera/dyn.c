// =============================================================== //
// Bucket: camera/dyn
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   GetCameraDynFogDensity                                       @ 00600b00  body=28, c=0/2
//   GetCameraDynFogDepth                                         @ 00600a54  body=20, c=0/2
//   GetCameraDynFogEnd                                           @ 00600ac4  body=28, c=0/2
//   GetCameraDynFogOffset                                        @ 00600b78  body=28, c=0/2
//   GetCameraDynFogPower                                         @ 00600b3c  body=28, c=0/2
//   GetCameraDynFogStart                                         @ 00600a88  body=28, c=0/2
//   SetCameraDynFogDensity                                       @ 00600b1c  body=29, c=0/2
//   SetCameraDynFogDepth                                         @ 00600a68  body=29, c=0/2
//   SetCameraDynFogEnd                                           @ 00600ae0  body=29, c=0/2
//   SetCameraDynFogOffset                                        @ 00600b94  body=29, c=0/2
//   SetCameraDynFogPower                                         @ 00600b58  body=29, c=0/2
//   SetCameraDynFogStart                                         @ 00600aa4  body=29, c=0/2
//
// =============================================================== //

// --- GetCameraDynFogDensity  @00600b00  body=28  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraDynFogDensity() : Float */

float __stdcall GetCameraDynFogDensity(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return *(float *)(puVar2 + 0x3c8);
}


// --- GetCameraDynFogDepth  @00600a54  body=20  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraDynFogDepth() : Boolean */

bool __stdcall GetCameraDynFogDepth(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return (bool)puVar2[0x3bc];
}


// --- GetCameraDynFogEnd  @00600ac4  body=28  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraDynFogEnd() : Float */

float __stdcall GetCameraDynFogEnd(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return *(float *)(puVar2 + 0x3c4);
}


// --- GetCameraDynFogOffset  @00600b78  body=28  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraDynFogOffset() : Float */

float __stdcall GetCameraDynFogOffset(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return *(float *)(puVar2 + 0x3d0);
}


// --- GetCameraDynFogPower  @00600b3c  body=28  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraDynFogPower() : Float */

float __stdcall GetCameraDynFogPower(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return *(float *)(puVar2 + 0x3cc);
}


// --- GetCameraDynFogStart  @00600a88  body=28  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraDynFogStart() : Float */

float __stdcall GetCameraDynFogStart(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return *(float *)(puVar2 + 0x3c0);
}


// --- SetCameraDynFogDensity  @00600b1c  body=29  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraDynFogDensity(const val : Float) */

void __stdcall SetCameraDynFogDensity(float val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x3c8) = val;
  return;
}


// --- SetCameraDynFogDepth  @00600a68  body=29  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraDynFogDepth(const val : Boolean) */

void __stdcall SetCameraDynFogDepth(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  puVar2[0x3bc] = val;
  return;
}


// --- SetCameraDynFogEnd  @00600ae0  body=29  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraDynFogEnd(const val : Float) */

void __stdcall SetCameraDynFogEnd(float val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x3c4) = val;
  return;
}


// --- SetCameraDynFogOffset  @00600b94  body=29  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraDynFogOffset(const val : Float) */

void __stdcall SetCameraDynFogOffset(float val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x3d0) = val;
  return;
}


// --- SetCameraDynFogPower  @00600b58  body=29  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraDynFogPower(const val : Float) */

void __stdcall SetCameraDynFogPower(float val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x3cc) = val;
  return;
}


// --- SetCameraDynFogStart  @00600aa4  body=29  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraDynFogStart(const val : Float) */

void __stdcall SetCameraDynFogStart(float val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x3c0) = val;
  return;
}


