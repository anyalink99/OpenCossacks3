// =============================================================== //
// Bucket: shadow
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   GetShadowEnabled                                             @ 006ac400  body=34, callers=0
//   GetShadowMapAddHeight                                        @ 006ac4f0  body=34, callers=0
//   GetShadowMapLightDepth                                       @ 006ac538  body=34, callers=0
//   GetShadowMapPolygonOffset                                    @ 006ac580  body=67, callers=0
//   GetShadowMapScaleHeight                                      @ 006ac4a8  body=34, callers=0
//   GetShadowMapSize                                             @ 006ac44c  body=26, callers=0
//   SetShadowEnabled                                             @ 006ac424  body=39, callers=0
//   SetShadowMapAddHeight                                        @ 006ac514  body=35, callers=0
//   SetShadowMapLightDepth                                       @ 006ac55c  body=35, callers=0
//   SetShadowMapPolygonOffset                                    @ 006ac5c4  body=63, callers=0
//   SetShadowMapScaleHeight                                      @ 006ac4cc  body=35, callers=0
//   SetShadowMapSize                                             @ 006ac468  body=64, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006ac400
// name:      GetShadowEnabled
// signature: DWS-native: function GetShadowEnabled(): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetShadowEnabled(): Boolean */

bool __stdcall GetShadowEnabled(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    return (bool)*(undefined1 *)(iVar1 + 0xd3);
  }
  return false;
}


// ====================================================================== //
// addr:      006ac4f0
// name:      GetShadowMapAddHeight
// signature: DWS-native: function GetShadowMapAddHeight(): Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetShadowMapAddHeight(): Float */

float __stdcall GetShadowMapAddHeight(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(*(int *)(iVar1 + 0xc4) + 0x188);
}


// ====================================================================== //
// addr:      006ac538
// name:      GetShadowMapLightDepth
// signature: DWS-native: function GetShadowMapLightDepth(): Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetShadowMapLightDepth(): Float */

float __stdcall GetShadowMapLightDepth(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(*(int *)(iVar1 + 0xc4) + 0xf0);
}


// ====================================================================== //
// addr:      006ac580
// name:      GetShadowMapPolygonOffset
// signature: DWS-native: procedure GetShadowMapPolygonOffset(var scale, bias: Float)
// body_size: 67
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetShadowMapPolygonOffset(var scale, bias: Float) */

void __stdcall GetShadowMapPolygonOffset(float *scale,float bias)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *scale = *(float *)(*(int *)(iVar1 + 0xc4) + 0xcc);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)bias = *(undefined4 *)(*(int *)(iVar1 + 0xc4) + 0xd0);
  return;
}


// ====================================================================== //
// addr:      006ac4a8
// name:      GetShadowMapScaleHeight
// signature: DWS-native: function GetShadowMapScaleHeight(): Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetShadowMapScaleHeight(): Float */

float __stdcall GetShadowMapScaleHeight(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(*(int *)(iVar1 + 0xc4) + 0x1a8);
}


// ====================================================================== //
// addr:      006ac44c
// name:      GetShadowMapSize
// signature: DWS-native: function GetShadowMapSize(): Integer
// body_size: 26
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetShadowMapSize(): Integer */

int __stdcall GetShadowMapSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(*(int *)(iVar1 + 0xc4) + 0xb4);
}


// ====================================================================== //
// addr:      006ac424
// name:      SetShadowEnabled
// signature: DWS-native: procedure SetShadowEnabled(enabled: Boolean)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_005dc58c, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetShadowEnabled(enabled: Boolean) */

void __stdcall SetShadowEnabled(bool enabled)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    FUN_005dc58c(uVar2,enabled);
  }
  return;
}


// ====================================================================== //
// addr:      006ac514
// name:      SetShadowMapAddHeight
// signature: DWS-native: procedure SetShadowMapAddHeight(val: Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetShadowMapAddHeight(val: Float) */

void __stdcall SetShadowMapAddHeight(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0xc4) + 0x188) = val;
  return;
}


// ====================================================================== //
// addr:      006ac55c
// name:      SetShadowMapLightDepth
// signature: DWS-native: procedure SetShadowMapLightDepth(val: Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetShadowMapLightDepth(val: Float) */

void __stdcall SetShadowMapLightDepth(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0xc4) + 0xf0) = val;
  return;
}


// ====================================================================== //
// addr:      006ac5c4
// name:      SetShadowMapPolygonOffset
// signature: DWS-native: procedure SetShadowMapPolygonOffset(scale, bias: Float)
// body_size: 63
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetShadowMapPolygonOffset(scale, bias: Float) */

void __stdcall SetShadowMapPolygonOffset(float scale,float bias)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0xc4) + 0xcc) = scale;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0xc4) + 0xd0) = bias;
  return;
}


// ====================================================================== //
// addr:      006ac4cc
// name:      SetShadowMapScaleHeight
// signature: DWS-native: procedure SetShadowMapScaleHeight(val: Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetShadowMapScaleHeight(val: Float) */

void __stdcall SetShadowMapScaleHeight(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0xc4) + 0x1a8) = val;
  return;
}


// ====================================================================== //
// addr:      006ac468
// name:      SetShadowMapSize
// signature: DWS-native: procedure SetShadowMapSize(size: Integer)
// body_size: 64
// callers (0): (none)
// callees (4): FUN_007101f0, FUN_0081c438, FUN_0081c4a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetShadowMapSize(size: Integer) */

void __stdcall SetShadowMapSize(int size)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0081c438(*(undefined4 *)(iVar1 + 0xc4),size);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0081c4a8(*(undefined4 *)(iVar1 + 0xc4),size);
  return;
}


