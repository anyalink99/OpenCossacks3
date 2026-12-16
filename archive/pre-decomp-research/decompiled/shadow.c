// =============================================================== //
// Bucket: shadow
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   GetShadowEnabled                                             @ 006ac400  body=34, c=0/2
//   GetShadowMapAddHeight                                        @ 006ac4f0  body=34, c=0/2
//   GetShadowMapLightDepth                                       @ 006ac538  body=34, c=0/2
//   GetShadowMapPolygonOffset                                    @ 006ac580  body=67, c=0/2
//   GetShadowMapScaleHeight                                      @ 006ac4a8  body=34, c=0/2
//   GetShadowMapSize                                             @ 006ac44c  body=26, c=0/2
//   SetShadowEnabled                                             @ 006ac424  body=39, c=0/3
//   SetShadowMapAddHeight                                        @ 006ac514  body=35, c=0/2
//   SetShadowMapLightDepth                                       @ 006ac55c  body=35, c=0/2
//   SetShadowMapPolygonOffset                                    @ 006ac5c4  body=63, c=0/2
//   SetShadowMapScaleHeight                                      @ 006ac4cc  body=35, c=0/2
//   SetShadowMapSize                                             @ 006ac468  body=64, c=0/4
//
// =============================================================== //

// --- GetShadowEnabled  @006ac400  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetShadowEnabled(): Boolean */

bool __stdcall GetShadowEnabled(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
    return (bool)puVar2[0xd3];
  }
  return false;
}


// --- GetShadowMapAddHeight  @006ac4f0  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetShadowMapAddHeight(): Float */

float __stdcall GetShadowMapAddHeight(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return *(float *)(*(int *)(puVar2 + 0xc4) + 0x188);
}


// --- GetShadowMapLightDepth  @006ac538  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetShadowMapLightDepth(): Float */

float __stdcall GetShadowMapLightDepth(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return *(float *)(*(int *)(puVar2 + 0xc4) + 0xf0);
}


// --- GetShadowMapPolygonOffset  @006ac580  body=67  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GetShadowMapPolygonOffset(var scale, bias: Float) */

void __stdcall GetShadowMapPolygonOffset(float *scale,float bias)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *scale = *(float *)(*(int *)(puVar2 + 0xc4) + 0xcc);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(undefined4 *)bias = *(undefined4 *)(*(int *)(puVar2 + 0xc4) + 0xd0);
  return;
}


// --- GetShadowMapScaleHeight  @006ac4a8  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetShadowMapScaleHeight(): Float */

float __stdcall GetShadowMapScaleHeight(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return *(float *)(*(int *)(puVar2 + 0xc4) + 0x1a8);
}


// --- GetShadowMapSize  @006ac44c  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetShadowMapSize(): Integer */

int __stdcall GetShadowMapSize(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return *(int *)(*(int *)(puVar2 + 0xc4) + 0xb4);
}


// --- SetShadowEnabled  @006ac424  body=39  c=0/3 ---
//   callees: FUN_005dc58c, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetShadowEnabled(enabled: Boolean) */

void __stdcall SetShadowEnabled(bool enabled)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
    FUN_005dc58c(puVar2,enabled);
  }
  return;
}


// --- SetShadowMapAddHeight  @006ac514  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetShadowMapAddHeight(val: Float) */

void __stdcall SetShadowMapAddHeight(float val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(float *)(*(int *)(puVar2 + 0xc4) + 0x188) = val;
  return;
}


// --- SetShadowMapLightDepth  @006ac55c  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetShadowMapLightDepth(val: Float) */

void __stdcall SetShadowMapLightDepth(float val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(float *)(*(int *)(puVar2 + 0xc4) + 0xf0) = val;
  return;
}


// --- SetShadowMapPolygonOffset  @006ac5c4  body=63  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetShadowMapPolygonOffset(scale, bias: Float) */

void __stdcall SetShadowMapPolygonOffset(float scale,float bias)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(float *)(*(int *)(puVar2 + 0xc4) + 0xcc) = scale;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(float *)(*(int *)(puVar2 + 0xc4) + 0xd0) = bias;
  return;
}


// --- SetShadowMapScaleHeight  @006ac4cc  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetShadowMapScaleHeight(val: Float) */

void __stdcall SetShadowMapScaleHeight(float val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(float *)(*(int *)(puVar2 + 0xc4) + 0x1a8) = val;
  return;
}


// --- SetShadowMapSize  @006ac468  body=64  c=0/4 ---
//   callees: FUN_0081c438, FUN_0081c4a8, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetShadowMapSize(size: Integer) */

void __stdcall SetShadowMapSize(int size)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_0081c438(*(undefined4 *)(puVar2 + 0xc4),size);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_0081c4a8(*(undefined4 *)(puVar2 + 0xc4),size);
  return;
}


