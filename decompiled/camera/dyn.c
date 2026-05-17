// =============================================================== //
// Bucket: camera/dyn
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   GetCameraDynFogDensity                                       @ 00600b00  body=28, callers=0
//   GetCameraDynFogDepth                                         @ 00600a54  body=20, callers=0
//   GetCameraDynFogEnd                                           @ 00600ac4  body=28, callers=0
//   GetCameraDynFogOffset                                        @ 00600b78  body=28, callers=0
//   GetCameraDynFogPower                                         @ 00600b3c  body=28, callers=0
//   GetCameraDynFogStart                                         @ 00600a88  body=28, callers=0
//   SetCameraDynFogDensity                                       @ 00600b1c  body=29, callers=0
//   SetCameraDynFogDepth                                         @ 00600a68  body=29, callers=0
//   SetCameraDynFogEnd                                           @ 00600ae0  body=29, callers=0
//   SetCameraDynFogOffset                                        @ 00600b94  body=29, callers=0
//   SetCameraDynFogPower                                         @ 00600b58  body=29, callers=0
//   SetCameraDynFogStart                                         @ 00600aa4  body=29, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00600b00
// name:      GetCameraDynFogDensity
// signature: DWS-native: function GetCameraDynFogDensity() : Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraDynFogDensity() : Float */

float __stdcall GetCameraDynFogDensity(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0x3c8);
}


// ====================================================================== //
// addr:      00600a54
// name:      GetCameraDynFogDepth
// signature: DWS-native: function GetCameraDynFogDepth() : Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraDynFogDepth() : Boolean */

bool __stdcall GetCameraDynFogDepth(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(iVar1 + 0x3bc);
}


// ====================================================================== //
// addr:      00600ac4
// name:      GetCameraDynFogEnd
// signature: DWS-native: function GetCameraDynFogEnd() : Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraDynFogEnd() : Float */

float __stdcall GetCameraDynFogEnd(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0x3c4);
}


// ====================================================================== //
// addr:      00600b78
// name:      GetCameraDynFogOffset
// signature: DWS-native: function GetCameraDynFogOffset() : Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraDynFogOffset() : Float */

float __stdcall GetCameraDynFogOffset(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0x3d0);
}


// ====================================================================== //
// addr:      00600b3c
// name:      GetCameraDynFogPower
// signature: DWS-native: function GetCameraDynFogPower() : Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraDynFogPower() : Float */

float __stdcall GetCameraDynFogPower(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0x3cc);
}


// ====================================================================== //
// addr:      00600a88
// name:      GetCameraDynFogStart
// signature: DWS-native: function GetCameraDynFogStart() : Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraDynFogStart() : Float */

float __stdcall GetCameraDynFogStart(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0x3c0);
}


// ====================================================================== //
// addr:      00600b1c
// name:      SetCameraDynFogDensity
// signature: DWS-native: procedure SetCameraDynFogDensity(const val : Float)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraDynFogDensity(const val : Float) */

void __stdcall SetCameraDynFogDensity(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x3c8) = val;
  return;
}


// ====================================================================== //
// addr:      00600a68
// name:      SetCameraDynFogDepth
// signature: DWS-native: procedure SetCameraDynFogDepth(const val : Boolean)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraDynFogDepth(const val : Boolean) */

void __stdcall SetCameraDynFogDepth(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(iVar1 + 0x3bc) = val;
  return;
}


// ====================================================================== //
// addr:      00600ae0
// name:      SetCameraDynFogEnd
// signature: DWS-native: procedure SetCameraDynFogEnd(const val : Float)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraDynFogEnd(const val : Float) */

void __stdcall SetCameraDynFogEnd(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x3c4) = val;
  return;
}


// ====================================================================== //
// addr:      00600b94
// name:      SetCameraDynFogOffset
// signature: DWS-native: procedure SetCameraDynFogOffset(const val : Float)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraDynFogOffset(const val : Float) */

void __stdcall SetCameraDynFogOffset(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x3d0) = val;
  return;
}


// ====================================================================== //
// addr:      00600b58
// name:      SetCameraDynFogPower
// signature: DWS-native: procedure SetCameraDynFogPower(const val : Float)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraDynFogPower(const val : Float) */

void __stdcall SetCameraDynFogPower(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x3cc) = val;
  return;
}


// ====================================================================== //
// addr:      00600aa4
// name:      SetCameraDynFogStart
// signature: DWS-native: procedure SetCameraDynFogStart(const val : Float)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraDynFogStart(const val : Float) */

void __stdcall SetCameraDynFogStart(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x3c0) = val;
  return;
}


