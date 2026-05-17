// =============================================================== //
// Bucket: environment
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   EnvironmentGetSkyDomeMaterial                                @ 006aeed8  body=43, callers=0
//   EnvironmentLoadLensFlareFromFile                             @ 006aee94  body=28, callers=0
//   EnvironmentSetFogDensity                                     @ 006aef04  body=35, callers=0
//   EnvironmentSetSkyDomeMaterial                                @ 006aeeb0  body=40, callers=0
//   GetEnvironmentActive                                         @ 00602d78  body=35, callers=0
//   GetEnvironmentVisible                                        @ 00602d2c  body=35, callers=0
//   SetEnvironmentActive                                         @ 00602d50  body=40, callers=0
//   SetEnvironmentVisible                                        @ 00602d04  body=40, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006aeed8
// name:      EnvironmentGetSkyDomeMaterial
// signature: DWS-native: function  EnvironmentGetSkyDomeMaterial: String
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710228, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function  EnvironmentGetSkyDomeMaterial: String */

char * __stdcall EnvironmentGetSkyDomeMaterial(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710228(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0xac) + 0xa0) + 0x3c));
  return pcVar2;
}


// ====================================================================== //
// addr:      006aee94
// name:      EnvironmentLoadLensFlareFromFile
// signature: DWS-native: procedure EnvironmentLoadLensFlareFromFile(const afile: String)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_0059ea68, FUN_00710228, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EnvironmentLoadLensFlareFromFile(const afile: String) */

void __stdcall EnvironmentLoadLensFlareFromFile(char *afile)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710228(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0059ea68(uVar2,afile);
  return;
}


// ====================================================================== //
// addr:      006aef04
// name:      EnvironmentSetFogDensity
// signature: DWS-native: procedure EnvironmentSetFogDensity(avalue: Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_00710228, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EnvironmentSetFogDensity(avalue: Float) */

void __stdcall EnvironmentSetFogDensity(float avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710228(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0xb4) + 0xac) = avalue;
  return;
}


// ====================================================================== //
// addr:      006aeeb0
// name:      EnvironmentSetSkyDomeMaterial
// signature: DWS-native: procedure EnvironmentSetSkyDomeMaterial(const amatname: String)
// body_size: 40
// callers (0): (none)
// callees (3): FUN_004ef2c0, FUN_00710228, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EnvironmentSetSkyDomeMaterial(const amatname: String) */

void __stdcall EnvironmentSetSkyDomeMaterial(char *amatname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710228(*(undefined4 *)(iVar1 + 0x4c));
  FUN_004ef2c0(*(undefined4 *)(*(int *)(iVar1 + 0xac) + 0xa0),amatname);
  return;
}


// ====================================================================== //
// addr:      00602d78
// name:      GetEnvironmentActive
// signature: DWS-native: function GetEnvironmentActive(): Boolean
// body_size: 35
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetEnvironmentActive(): Boolean */

bool __stdcall GetEnvironmentActive(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_BL = *(undefined1 *)(iVar1 + 0xa1);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00602d2c
// name:      GetEnvironmentVisible
// signature: DWS-native: function GetEnvironmentVisible(): Boolean
// body_size: 35
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetEnvironmentVisible(): Boolean */

bool __stdcall GetEnvironmentVisible(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_BL = *(undefined1 *)(iVar1 + 0xa0);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00602d50
// name:      SetEnvironmentActive
// signature: DWS-native: procedure SetEnvironmentActive(active: boolean)
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetEnvironmentActive(active: boolean) */

void __stdcall SetEnvironmentActive(bool active)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(bool *)(iVar1 + 0xa1) = active;
  }
  return;
}


// ====================================================================== //
// addr:      00602d04
// name:      SetEnvironmentVisible
// signature: DWS-native: procedure SetEnvironmentVisible(visible: boolean)
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetEnvironmentVisible(visible: boolean) */

void __stdcall SetEnvironmentVisible(bool visible)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(bool *)(iVar1 + 0xa0) = visible;
  }
  return;
}


