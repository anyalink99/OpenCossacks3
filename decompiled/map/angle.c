// =============================================================== //
// Bucket: map/angle
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   GetMapAngleCollisionTagByAngle                               @ 0068b418  body=41, callers=0
//   GetMapAngleCollisionTagByIndex                               @ 0068b3ac  body=65, callers=0
//   GetMapAngleCollisionTagExists                                @ 0068b3f0  body=37, callers=0
//   MapAngleCollisionTagAdd                                      @ 0068b348  body=60, callers=0
//   MapAngleCollisionTagClear                                    @ 0068b310  body=28, callers=0
//   MapAngleCollisionTagCount                                    @ 0068b32c  body=28, callers=0
//   MapAngleCollisionTagDelete                                   @ 0068b384  body=37, callers=0
//   MapAngleCollisionTagLoadFromFile                             @ 0068b444  body=37, callers=0
//   MapAngleCollisionTagSaveToFile                               @ 0068b46c  body=37, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0068b418
// name:      GetMapAngleCollisionTagByAngle
// signature: DWS-native: function GetMapAngleCollisionTagByAngle(angle : Float) : Integer
// body_size: 41
// callers (0): (none)
// callees (3): FUN_005dd594, FUN_00739c20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapAngleCollisionTagByAngle(angle : Float) : Integer */

int __stdcall GetMapAngleCollisionTagByAngle(float angle)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  int unaff_EBX;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00739c20(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c),extraout_EDX,extraout_ECX,
                       angle);
  FUN_005dd594(*(undefined4 *)(iVar1 + 0x118),extraout_EDX_00,extraout_ECX_00,angle);
  return unaff_EBX;
}


// ====================================================================== //
// addr:      0068b3ac
// name:      GetMapAngleCollisionTagByIndex
// signature: DWS-native: procedure GetMapAngleCollisionTagByIndex(index : Integer; var startangle : Float; var endangle : Float; var tag : Integer)
// body_size: 65
// callers (0): (none)
// callees (3): FUN_005dd52c, FUN_00739c20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetMapAngleCollisionTagByIndex(index : Integer; var startangle : Float; var
   endangle : Float; var tag : Integer) */

void __stdcall GetMapAngleCollisionTagByIndex(int index,float *startangle,float *endangle,int *tag)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00739c20(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
  iVar1 = FUN_005dd52c(*(undefined4 *)(iVar1 + 0x118),index);
  if (iVar1 != 0) {
    *startangle = *(float *)(iVar1 + 0xc);
    *endangle = *(float *)(iVar1 + 0x10);
    *tag = *(int *)(iVar1 + 0x14);
  }
  return;
}


// ====================================================================== //
// addr:      0068b3f0
// name:      GetMapAngleCollisionTagExists
// signature: DWS-native: function GetMapAngleCollisionTagExists(tag : Integer) : Boolean
// body_size: 37
// callers (0): (none)
// callees (3): FUN_005dd554, FUN_00739c20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapAngleCollisionTagExists(tag : Integer) : Boolean */

bool __stdcall GetMapAngleCollisionTagExists(int tag)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00739c20(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x5c));
  uVar1 = FUN_005dd554(*(undefined4 *)(iVar2 + 0x118),tag);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0068b348
// name:      MapAngleCollisionTagAdd
// signature: DWS-native: function MapAngleCollisionTagAdd(startangle, endangle : Float; tag : Integer) : Integer
// body_size: 60
// callers (0): (none)
// callees (3): FUN_005dd4fc, FUN_00739c20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapAngleCollisionTagAdd(startangle, endangle : Float; tag : Integer) :
   Integer */

int __stdcall MapAngleCollisionTagAdd(float startangle,float endangle,int tag)

{
  int iVar1;
  int unaff_EBX;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00739c20(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
  iVar1 = FUN_005dd4fc(*(undefined4 *)(iVar1 + 0x118));
  if (iVar1 != 0) {
    *(int *)(iVar1 + 0x14) = tag;
    *(float *)(iVar1 + 0xc) = startangle;
    *(float *)(iVar1 + 0x10) = endangle;
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      0068b310
// name:      MapAngleCollisionTagClear
// signature: DWS-native: procedure MapAngleCollisionTagClear
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00425d38, FUN_00739c20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapAngleCollisionTagClear */

void __stdcall MapAngleCollisionTagClear(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00739c20(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
  FUN_00425d38(*(undefined4 *)(iVar1 + 0x118));
  return;
}


// ====================================================================== //
// addr:      0068b32c
// name:      MapAngleCollisionTagCount
// signature: DWS-native: function MapAngleCollisionTagCount : Integer
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00425ddc, FUN_00739c20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapAngleCollisionTagCount : Integer */

int __stdcall MapAngleCollisionTagCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00739c20(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
  iVar1 = FUN_00425ddc(*(undefined4 *)(iVar1 + 0x118));
  return iVar1;
}


// ====================================================================== //
// addr:      0068b384
// name:      MapAngleCollisionTagDelete
// signature: DWS-native: procedure MapAngleCollisionTagDelete(index : Integer)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_005dd508, FUN_00739c20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapAngleCollisionTagDelete(index : Integer) */

void __stdcall MapAngleCollisionTagDelete(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00739c20(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
  FUN_005dd508(*(undefined4 *)(iVar1 + 0x118),index);
  return;
}


// ====================================================================== //
// addr:      0068b444
// name:      MapAngleCollisionTagLoadFromFile
// signature: DWS-native: procedure MapAngleCollisionTagLoadFromFile(const filename : String)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_005dd5fc, FUN_00739c20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapAngleCollisionTagLoadFromFile(const filename : String) */

void __stdcall MapAngleCollisionTagLoadFromFile(char *filename)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00739c20(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
  FUN_005dd5fc(*(undefined4 *)(iVar1 + 0x118),filename);
  return;
}


// ====================================================================== //
// addr:      0068b46c
// name:      MapAngleCollisionTagSaveToFile
// signature: DWS-native: procedure MapAngleCollisionTagSaveToFile(const filename : String)
// body_size: 37
// callers (0): (none)
// callees (2): FUN_00739c20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapAngleCollisionTagSaveToFile(const filename : String) */

void __stdcall MapAngleCollisionTagSaveToFile(char *filename)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00739c20(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
  func_0x005dd730(*(undefined4 *)(iVar1 + 0x118),filename);
  return;
}


