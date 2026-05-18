// =============================================================== //
// Bucket: environment
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   EnvironmentGetSkyDomeMaterial                                @ 006aeed8  body=43, c=0/3
//   EnvironmentLoadLensFlareFromFile                             @ 006aee94  body=28, c=0/3
//   EnvironmentSetFogDensity                                     @ 006aef04  body=35, c=0/2
//   EnvironmentSetSkyDomeMaterial                                @ 006aeeb0  body=40, c=0/3
//   GetEnvironmentActive                                         @ 00602d78  body=35, c=0/2
//   GetEnvironmentVisible                                        @ 00602d2c  body=35, c=0/2
//   SetEnvironmentActive                                         @ 00602d50  body=40, c=0/2
//   SetEnvironmentVisible                                        @ 00602d04  body=40, c=0/2
//
// =============================================================== //

// --- EnvironmentGetSkyDomeMaterial  @006aeed8  body=43  c=0/3 ---
//   callees: FUN_00710228, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function  EnvironmentGetSkyDomeMaterial: String */

char * __stdcall EnvironmentGetSkyDomeMaterial(void)

{
  undefined *puVar1;
  int iVar2;
  char **in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00710228(*(undefined4 *)(puVar1 + 0x4c));
  _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(*(int *)(iVar2 + 0xac) + 0xa0) + 0x3c));
  return (char *)in_stack_00000004;
}


// --- EnvironmentLoadLensFlareFromFile  @006aee94  body=28  c=0/3 ---
//   callees: FUN_0059ea68, FUN_00710228, GetDMScriptRoot


/* DWS-native: procedure EnvironmentLoadLensFlareFromFile(const afile: String) */

void __stdcall EnvironmentLoadLensFlareFromFile(char *afile)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710228(*(undefined4 *)(puVar1 + 0x4c));
  FUN_0059ea68(uVar2,afile);
  return;
}


// --- EnvironmentSetFogDensity  @006aef04  body=35  c=0/2 ---
//   callees: FUN_00710228, GetDMScriptRoot


/* DWS-native: procedure EnvironmentSetFogDensity(avalue: Float) */

void __stdcall EnvironmentSetFogDensity(float avalue)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00710228(*(undefined4 *)(puVar1 + 0x4c));
  *(float *)(*(int *)(iVar2 + 0xb4) + 0xac) = avalue;
  return;
}


// --- EnvironmentSetSkyDomeMaterial  @006aeeb0  body=40  c=0/3 ---
//   callees: FUN_004ef2c0, FUN_00710228, GetDMScriptRoot


/* DWS-native: procedure EnvironmentSetSkyDomeMaterial(const amatname: String) */

void __stdcall EnvironmentSetSkyDomeMaterial(char *amatname)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00710228(*(undefined4 *)(puVar1 + 0x4c));
  FUN_004ef2c0(*(undefined4 *)(*(int *)(iVar2 + 0xac) + 0xa0),amatname);
  return;
}


// --- GetEnvironmentActive  @00602d78  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetEnvironmentActive(): Boolean */

bool __stdcall GetEnvironmentActive(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_BL = *(undefined1 *)(iVar1 + 0xa1);
  }
  return (bool)unaff_BL;
}


// --- GetEnvironmentVisible  @00602d2c  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetEnvironmentVisible(): Boolean */

bool __stdcall GetEnvironmentVisible(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_BL = *(undefined1 *)(iVar1 + 0xa0);
  }
  return (bool)unaff_BL;
}


// --- SetEnvironmentActive  @00602d50  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetEnvironmentActive(active: boolean) */

void __stdcall SetEnvironmentActive(bool active)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(bool *)(iVar1 + 0xa1) = active;
  }
  return;
}


// --- SetEnvironmentVisible  @00602d04  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetEnvironmentVisible(visible: boolean) */

void __stdcall SetEnvironmentVisible(bool visible)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(bool *)(iVar1 + 0xa0) = visible;
  }
  return;
}


