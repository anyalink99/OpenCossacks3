// =============================================================== //
// Bucket: map/angle
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   GetMapAngleCollisionTagByAngle                               @ 0068b418  body=41, c=0/3
//   GetMapAngleCollisionTagByIndex                               @ 0068b3ac  body=65, c=0/3
//   GetMapAngleCollisionTagExists                                @ 0068b3f0  body=37, c=0/3
//   MapAngleCollisionTagAdd                                      @ 0068b348  body=60, c=0/3
//   MapAngleCollisionTagClear                                    @ 0068b310  body=28, c=0/3
//   MapAngleCollisionTagCount                                    @ 0068b32c  body=28, c=0/3
//   MapAngleCollisionTagDelete                                   @ 0068b384  body=37, c=0/3
//   MapAngleCollisionTagLoadFromFile                             @ 0068b444  body=37, c=0/3
//   MapAngleCollisionTagSaveToFile                               @ 0068b46c  body=37, c=0/2
//
// =============================================================== //

// --- GetMapAngleCollisionTagByAngle  @0068b418  body=41  c=0/3 ---
//   callees: FUN_005dd594, FUN_00739c20, GetDMScriptRoot


/* DWS-native: function GetMapAngleCollisionTagByAngle(angle : Float) : Integer */

int __stdcall GetMapAngleCollisionTagByAngle(float angle)

{
  undefined *puVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  int unaff_EBX;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00739c20(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x5c),extraout_EDX,extraout_ECX,
                       angle);
  FUN_005dd594(*(undefined4 *)(iVar2 + 0x118),extraout_EDX_00,extraout_ECX_00,angle);
  return unaff_EBX;
}


// --- GetMapAngleCollisionTagByIndex  @0068b3ac  body=65  c=0/3 ---
//   callees: FUN_005dd52c, FUN_00739c20, GetDMScriptRoot


/* DWS-native: procedure GetMapAngleCollisionTagByIndex(index : Integer; var startangle : Float; var
   endangle : Float; var tag : Integer) */

void __stdcall GetMapAngleCollisionTagByIndex(int index,float *startangle,float *endangle,int *tag)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00739c20(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x5c));
  iVar2 = FUN_005dd52c(*(undefined4 *)(iVar2 + 0x118),index);
  if (iVar2 != 0) {
    *startangle = *(float *)(iVar2 + 0xc);
    *endangle = *(float *)(iVar2 + 0x10);
    *tag = *(int *)(iVar2 + 0x14);
  }
  return;
}


// --- GetMapAngleCollisionTagExists  @0068b3f0  body=37  c=0/3 ---
//   callees: FUN_005dd554, FUN_00739c20, GetDMScriptRoot


/* DWS-native: function GetMapAngleCollisionTagExists(tag : Integer) : Boolean */

bool __stdcall GetMapAngleCollisionTagExists(int tag)

{
  undefined1 uVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_00739c20(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x5c));
  uVar1 = FUN_005dd554(*(undefined4 *)(iVar3 + 0x118),tag);
  return (bool)uVar1;
}


// --- MapAngleCollisionTagAdd  @0068b348  body=60  c=0/3 ---
//   callees: FUN_005dd4fc, FUN_00739c20, GetDMScriptRoot


/* DWS-native: function MapAngleCollisionTagAdd(startangle, endangle : Float; tag : Integer) :
   Integer */

int __stdcall MapAngleCollisionTagAdd(float startangle,float endangle,int tag)

{
  undefined *puVar1;
  int iVar2;
  int unaff_EBX;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00739c20(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x5c));
  iVar2 = FUN_005dd4fc(*(undefined4 *)(iVar2 + 0x118));
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x14) = tag;
    *(float *)(iVar2 + 0xc) = startangle;
    *(float *)(iVar2 + 0x10) = endangle;
  }
  return unaff_EBX;
}


// --- MapAngleCollisionTagClear  @0068b310  body=28  c=0/3 ---
//   callees: FUN_00425d38, FUN_00739c20, GetDMScriptRoot


/* DWS-native: procedure MapAngleCollisionTagClear */

void __stdcall MapAngleCollisionTagClear(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00739c20(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x5c));
  FUN_00425d38(*(undefined4 *)(iVar2 + 0x118));
  return;
}


// --- MapAngleCollisionTagCount  @0068b32c  body=28  c=0/3 ---
//   callees: FUN_00425ddc, FUN_00739c20, GetDMScriptRoot


/* DWS-native: function MapAngleCollisionTagCount : Integer */

int __stdcall MapAngleCollisionTagCount(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00739c20(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x5c));
  iVar2 = FUN_00425ddc(*(undefined4 *)(iVar2 + 0x118));
  return iVar2;
}


// --- MapAngleCollisionTagDelete  @0068b384  body=37  c=0/3 ---
//   callees: FUN_005dd508, FUN_00739c20, GetDMScriptRoot


/* DWS-native: procedure MapAngleCollisionTagDelete(index : Integer) */

void __stdcall MapAngleCollisionTagDelete(int index)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00739c20(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x5c));
  FUN_005dd508(*(undefined4 *)(iVar2 + 0x118),index);
  return;
}


// --- MapAngleCollisionTagLoadFromFile  @0068b444  body=37  c=0/3 ---
//   callees: FUN_005dd5fc, FUN_00739c20, GetDMScriptRoot


/* DWS-native: procedure MapAngleCollisionTagLoadFromFile(const filename : String) */

void __stdcall MapAngleCollisionTagLoadFromFile(char *filename)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00739c20(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x5c));
  FUN_005dd5fc(*(undefined4 *)(iVar2 + 0x118),filename);
  return;
}


// --- MapAngleCollisionTagSaveToFile  @0068b46c  body=37  c=0/2 ---
//   callees: FUN_00739c20, GetDMScriptRoot


/* DWS-native: procedure MapAngleCollisionTagSaveToFile(const filename : String) */

void __stdcall MapAngleCollisionTagSaveToFile(char *filename)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00739c20(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x5c));
  func_0x005dd730(*(undefined4 *)(iVar2 + 0x118),filename);
  return;
}


