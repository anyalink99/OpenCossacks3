// =============================================================== //
// Bucket: decal
// Functions: 28
// =============================================================== //
//
// Table of contents:
//   DecalManagerClear                                            @ 006b464c  body=19, c=0/3
//   DecalManagerGetDecalCount                                    @ 006b4638  body=19, c=0/3
//   DecalManagerGetDecalHandleByIndex                            @ 006b461c  body=28, c=0/3
//   DecalManagerGetDecalHandleByName                             @ 006b455c  body=71, c=0/5
//   DecalManagerGetDecalHandleByNameExt                          @ 006b45b4  body=87, c=0/5
//   DecalManagerGetDecalIndexByHandle                            @ 006b4524  body=53, c=0/4
//   DecalManagerGetDecalMaxDist                                  @ 006b63d8  body=28, c=0/3
//   DecalManagerSetDecalMaxDist                                  @ 006b63f4  body=28, c=0/3
//   DecalSetManagerBuildConnections                              @ 006b3e48  body=168, c=0/6
//   DecalSetManagerBuildConnections64                            @ 006b3efc  body=183, c=0/7
//   DoDecalPositionChangedByHandle                               @ 006b44e0  body=35, c=0/2
//   DoDecalSeasonChangedByHandle                                 @ 006b4504  body=29, c=0/3
//   GetDecalDataByHandle                                         @ 006b406c  body=238, c=0/4
//   GetDecalMaterialNameByHandle                                 @ 006b1cd4  body=55, c=0/4
//   GetDecalNameByHandle                                         @ 006b42c4  body=55, c=0/4
//   GetDecalParentHndByHandle                                    @ 006b4468  body=31, c=0/2
//   GetDecalPositionByHandle                                     @ 006b435c  body=45, c=0/2
//   GetDecalTexFlipVerticalByHandle                              @ 006b4420  body=34, c=0/2
//   GetDecalTexRollAngleByHandle                                 @ 006b43d0  body=45, c=0/3
//   GetDecalVisibleByHandle                                      @ 006b6398  body=31, c=0/2
//   IsDecalInCircle                                              @ 006b1c48  body=63, c=0/3
//   SetDecalDataByHandle                                         @ 006b415c  body=344, c=0/13
//   SetDecalNameByHandle                                         @ 006b42fc  body=81, c=0/5
//   SetDecalParentHndByHandle                                    @ 006b4488  body=88, c=0/3
//   SetDecalPositionByHandle                                     @ 006b438c  body=65, c=0/4
//   SetDecalTexFlipVerticalByHandle                              @ 006b4444  body=33, c=0/2
//   SetDecalTexRollAngleByHandle                                 @ 006b4400  body=32, c=0/3
//   SetDecalVisibleByHandle                                      @ 006b63b8  body=32, c=0/2
//
// =============================================================== //

// --- DecalManagerClear  @006b464c  body=19  c=0/3 ---
//   callees: FUN_00710220, FUN_0080c5c4, GetDMScriptRoot


/* DWS-native: procedure DecalManagerClear */

void __stdcall DecalManagerClear(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00710220(*(undefined4 *)(puVar1 + 0x4c));
  FUN_0080c5c4();
  return;
}


// --- DecalManagerGetDecalCount  @006b4638  body=19  c=0/3 ---
//   callees: FUN_00710220, FUN_0080ca14, GetDMScriptRoot


/* DWS-native: function DecalManagerGetDecalCount: Integer */

int __stdcall DecalManagerGetDecalCount(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  FUN_00710220(*(undefined4 *)(puVar1 + 0x4c));
  iVar2 = FUN_0080ca14();
  return iVar2;
}


// --- DecalManagerGetDecalHandleByIndex  @006b461c  body=28  c=0/3 ---
//   callees: FUN_00710220, FUN_0080c858, GetDMScriptRoot


/* DWS-native: function DecalManagerGetDecalHandleByIndex(decindex: Integer): Integer */

int __stdcall DecalManagerGetDecalHandleByIndex(int decindex)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710220(*(undefined4 *)(puVar1 + 0x4c));
  iVar3 = FUN_0080c858(uVar2,decindex);
  return iVar3;
}


// --- DecalManagerGetDecalHandleByName  @006b455c  body=71  c=0/5 ---
//   callees: FUN_00710220, FUN_0080c874, GetDMScriptRoot, _System_LStrAddRef, _System_LStrClr


/* DWS-native: function DecalManagerGetDecalHandleByName(decname: String): Integer */

int __stdcall DecalManagerGetDecalHandleByName(char *decname)

{
  undefined *puVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6b4568;
  _System_LStrAddRef(decname);
  puStack_10 = &LAB_006b45a3;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710220(*(undefined4 *)(puVar1 + 0x4c));
  FUN_0080c874(uVar2,decname);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b45aa;
  puStack_10 = (undefined1 *)0x6b45a2;
  pcVar3 = _System_LStrClr(&decname);
  return (int)pcVar3;
}


// --- DecalManagerGetDecalHandleByNameExt  @006b45b4  body=87  c=0/5 ---
//   callees: FUN_00710220, FUN_0080c904, GetDMScriptRoot, _System_LStrAddRef, _System_LStrArrayClr


/* DWS-native: function DecalManagerGetDecalHandleByNameExt(decname, libmatname: String): Integer */

int __stdcall DecalManagerGetDecalHandleByNameExt(char *decname,char *libmatname)

{
  undefined *puVar1;
  undefined4 uVar2;
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6b45c0;
  _System_LStrAddRef(decname);
  puStack_c = (undefined1 *)0x6b45c8;
  _System_LStrAddRef(libmatname);
  puStack_10 = &LAB_006b460b;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710220(*(undefined4 *)(puVar1 + 0x4c));
  FUN_0080c904(uVar2,decname,libmatname);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b4612;
  array_ptr = &decname;
  puStack_10 = (undefined1 *)0x6b460a;
  _System_LStrArrayClr(array_ptr,2);
  return (int)array_ptr;
}


// --- DecalManagerGetDecalIndexByHandle  @006b4524  body=53  c=0/4 ---
//   callees: FUN_00706364, FUN_00710220, FUN_0080c9cc, GetDMScriptRoot


/* DWS-native: function DecalManagerGetDecalIndexByHandle(dechnd: Integer): Integer */

int __stdcall DecalManagerGetDecalIndexByHandle(int dechnd)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(puVar1,dechnd);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    puVar1 = GetDMScriptRoot();
    uVar3 = FUN_00710220(*(undefined4 *)(puVar1 + 0x4c));
    iVar2 = FUN_0080c9cc(uVar3,iVar2);
  }
  return iVar2;
}


// --- DecalManagerGetDecalMaxDist  @006b63d8  body=28  c=0/3 ---
//   callees: FUN_00710220, FUN_0080c370, GetDMScriptRoot


/* DWS-native: function DecalManagerGetDecalMaxDist: Float */

float __stdcall DecalManagerGetDecalMaxDist(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  FUN_00710220(*(undefined4 *)(puVar1 + 0x4c));
  fVar2 = (float)FUN_0080c370();
  return fVar2;
}


// --- DecalManagerSetDecalMaxDist  @006b63f4  body=28  c=0/3 ---
//   callees: FUN_00710220, FUN_0080c3fc, GetDMScriptRoot


/* DWS-native: procedure DecalManagerSetDecalMaxDist(maxdist: Float) */

void __stdcall DecalManagerSetDecalMaxDist(float maxdist)

{
  undefined *puVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  puVar1 = GetDMScriptRoot();
  FUN_00710220(*(undefined4 *)(puVar1 + 0x4c),extraout_EDX,extraout_ECX,maxdist);
  FUN_0080c3fc();
  return;
}


// --- DecalSetManagerBuildConnections  @006b3e48  body=168  c=0/6 ---
//   callees: FUN_00778268, FUN_00808580, GetDMScriptRoot, GetUIRootManager, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure DecalSetManagerBuildConnections(decalsetname: String; switched,
   modifypatternmap, updatehorizontexture: Boolean; randkey: Integer) */

void __stdcall
DecalSetManagerBuildConnections
          (char *decalsetname,bool switched,bool modifypatternmap,bool updatehorizontexture,
          int randkey)

{
  int iVar1;
  undefined4 uVar2;
  undefined *puVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_ffffffe0;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  undefined3 uVar5;
  
  puStack_8 = (undefined1 *)0x6b3e53;
  _System_LStrAddRef(decalsetname);
  puStack_c = &LAB_006b3ef0;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  puVar3 = GetDMScriptRoot();
  if (*(int *)(puVar3 + 0x4c) != 0) {
    if (randkey != 0) {
      puVar3 = GetDMScriptRoot();
      iVar1 = *(int *)(*(int *)(puVar3 + 0x4c) + 0x1b0);
      *(int *)(iVar1 + 0x108) = randkey;
      *(int *)(iVar1 + 0x10c) = randkey >> 0x1f;
      puVar3 = (undefined *)randkey;
    }
    uVar7 = 0;
    uVar6 = 0;
    uVar5 = (undefined3)((uint)puVar3 >> 8);
    uVar4 = CONCAT31(uVar5,switched);
    in_stack_ffffffe0 = CONCAT31(uVar5,modifypatternmap);
    puVar3 = GetDMScriptRoot();
    uVar2 = *(undefined4 *)(puVar3 + 0x58);
    puVar3 = GetDMScriptRoot();
    FUN_00808580(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x1ac),decalsetname,uVar2,
                 in_stack_ffffffe0,uVar4,uVar6,uVar7);
    if (updatehorizontexture != false) {
      puVar3 = GetDMScriptRoot();
      puVar3 = GetUIRootManager(*(undefined **)(puVar3 + 0x4c));
      FUN_00778268(*(undefined4 *)(puVar3 + 0x144));
    }
  }
  *in_FS_OFFSET = in_stack_ffffffe0;
  _System_LStrClr(&decalsetname);
  return;
}


// --- DecalSetManagerBuildConnections64  @006b3efc  body=183  c=0/7 ---
//   callees: FUN_00778268, FUN_00808580, GetDMScriptRoot, GetUIRootManager, _System_LStrAddRef, _System_LStrClr, _System_PackInt64


/* DWS-native: procedure DecalSetManagerBuildConnections64(decalsetname: String; switched,
   modifypatternmap, updatehorizontexture: Boolean; randkey0, randkey1: Integer) */

void __stdcall
DecalSetManagerBuildConnections64
          (char *decalsetname,bool switched,bool modifypatternmap,bool updatehorizontexture,
          int randkey0,int randkey1)

{
  undefined *puVar1;
  undefined4 uVar2;
  undefined3 uVar3;
  undefined4 extraout_EDX;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_ffffffe0;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6b3f07;
  _System_LStrAddRef(decalsetname);
  puStack_c = &LAB_006b3fb3;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) != 0) {
    if ((randkey0 != 0) && (randkey1 != 0)) {
      uVar2 = _System_PackInt64(randkey0,randkey1);
      uVar5 = extraout_EDX;
      puVar1 = GetDMScriptRoot();
      puVar1 = *(undefined **)(*(int *)(puVar1 + 0x4c) + 0x1b0);
      *(undefined4 *)(puVar1 + 0x108) = uVar2;
      *(undefined4 *)(puVar1 + 0x10c) = uVar5;
    }
    uVar6 = 0;
    uVar4 = 0;
    uVar3 = (undefined3)((uint)puVar1 >> 8);
    uVar2 = CONCAT31(uVar3,switched);
    in_stack_ffffffe0 = CONCAT31(uVar3,modifypatternmap);
    puVar1 = GetDMScriptRoot();
    uVar5 = *(undefined4 *)(puVar1 + 0x58);
    puVar1 = GetDMScriptRoot();
    FUN_00808580(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x1ac),decalsetname,uVar5,
                 in_stack_ffffffe0,uVar2,uVar4,uVar6);
    if (updatehorizontexture != false) {
      puVar1 = GetDMScriptRoot();
      puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
      FUN_00778268(*(undefined4 *)(puVar1 + 0x144));
    }
  }
  *in_FS_OFFSET = in_stack_ffffffe0;
  _System_LStrClr(&decalsetname);
  return;
}


// --- DoDecalPositionChangedByHandle  @006b44e0  body=35  c=0/2 ---
//   callees: FUN_00706364, GetDMScriptRoot


/* DWS-native: procedure DoDecalPositionChangedByHandle(dechnd: Integer) */

void __stdcall DoDecalPositionChangedByHandle(int dechnd)

{
  undefined *puVar1;
  int *piVar2;
  
  puVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706364(puVar1,dechnd);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0xa4))(piVar2,piVar2[0x11]);
  }
  return;
}


// --- DoDecalSeasonChangedByHandle  @006b4504  body=29  c=0/3 ---
//   callees: FUN_00706364, FUN_0080b0cc, GetDMScriptRoot


/* DWS-native: procedure DoDecalSeasonChangedByHandle(dechnd: Integer) */

void __stdcall DoDecalSeasonChangedByHandle(int dechnd)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(puVar1,dechnd);
  if (iVar2 != 0) {
    FUN_0080b0cc();
  }
  return;
}


// --- GetDecalDataByHandle  @006b406c  body=238  c=0/4 ---
//   callees: FUN_00706364, FUN_0080a2d4, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure GetDecalDataByHandle(dechnd: Integer; var w, h, x, z, texoff0, texoff1,
   scale0, scale1, texscale0, texscale1, texang, eps: Float; var texrot, texscale, texoff,
   texoffrot: Boolean; var libmat, decname: String) */

void __stdcall
GetDecalDataByHandle
          (int dechnd,float *w,float h,float x,float z,float texoff0,float texoff1,float scale0,
          float scale1,float texscale0,float texscale1,float texang,float eps,bool *texrot,
          bool texscale,bool texoff,bool texoffrot,char **libmat,char *decname)

{
  int iVar1;
  undefined *puVar2;
  int iVar3;
  float10 in_ST0;
  undefined3 in_stack_0000003d;
  undefined3 in_stack_00000041;
  undefined3 in_stack_00000045;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706364(puVar2,dechnd);
  if (iVar3 != 0) {
    *w = *(float *)(iVar3 + 0xb0);
    *(undefined4 *)h = *(undefined4 *)(iVar3 + 0xb4);
    iVar1 = *(int *)(iVar3 + 0x44);
    *(undefined4 *)x = *(undefined4 *)(iVar1 + 0x1c);
    *(undefined4 *)z = *(undefined4 *)(iVar1 + 0x24);
    *(undefined4 *)texoff0 = *(undefined4 *)(iVar3 + 0xb8);
    *(undefined4 *)texoff1 = *(undefined4 *)(iVar3 + 0xbc);
    *(undefined4 *)scale0 = *(undefined4 *)(iVar3 + 0xc4);
    *(undefined4 *)scale1 = *(undefined4 *)(iVar3 + 200);
    *(undefined4 *)texscale0 = *(undefined4 *)(iVar3 + 0xd0);
    *(undefined4 *)texscale1 = *(undefined4 *)(iVar3 + 0xd4);
    FUN_0080a2d4(iVar3);
    *(float *)texang = (float)in_ST0;
    *(undefined4 *)eps = *(undefined4 *)(iVar3 + 0x10c);
    *texrot = *(bool *)(iVar3 + 0x110);
    *_texscale = *(undefined1 *)(iVar3 + 0x111);
    *_texoff = *(undefined1 *)(iVar3 + 0x112);
    *_texoffrot = *(undefined1 *)(iVar3 + 0x113);
    _System_LStrAsg(libmat,*(char **)(*(int *)(iVar3 + 0xa0) + 0x3c));
    _System_LStrAsg((char **)decname,*(char **)(iVar3 + 0xa8));
  }
  return;
}


// --- GetDecalMaterialNameByHandle  @006b1cd4  body=55  c=0/4 ---
//   callees: FUN_00706364, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetDecalMaterialNameByHandle(const handle: Integer): String */

char * __stdcall GetDecalMaterialNameByHandle(int handle)

{
  undefined *puVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(puVar1,in_stack_00000008);
  if (iVar2 == 0) {
    handle = (int)_System_LStrClr((char **)handle);
  }
  else {
    _System_LStrAsg((char **)handle,*(char **)(iVar2 + 0x13c));
  }
  return (char *)handle;
}


// --- GetDecalNameByHandle  @006b42c4  body=55  c=0/4 ---
//   callees: FUN_00706364, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetDecalNameByHandle(dechnd: Integer): String */

char * __stdcall GetDecalNameByHandle(int dechnd)

{
  undefined *puVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(puVar1,in_stack_00000008);
  if (iVar2 == 0) {
    dechnd = (int)_System_LStrClr((char **)dechnd);
  }
  else {
    _System_LStrAsg((char **)dechnd,*(char **)(iVar2 + 0xa8));
  }
  return (char *)dechnd;
}


// --- GetDecalParentHndByHandle  @006b4468  body=31  c=0/2 ---
//   callees: FUN_00706364, GetDMScriptRoot


/* DWS-native: function GetDecalParentHndByHandle(dechnd: Integer): Integer */

int __stdcall GetDecalParentHndByHandle(int dechnd)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(puVar1,dechnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xc);
  }
  return iVar2;
}


// --- GetDecalPositionByHandle  @006b435c  body=45  c=0/2 ---
//   callees: FUN_00706364, GetDMScriptRoot


/* DWS-native: procedure GetDecalPositionByHandle(dechnd: Integer; var x, z: Float) */

void __stdcall GetDecalPositionByHandle(int dechnd,float *x,float z)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(puVar1,dechnd);
  if (iVar2 != 0) {
    iVar2 = *(int *)(iVar2 + 0x44);
    *x = *(float *)(iVar2 + 0x1c);
    *(undefined4 *)z = *(undefined4 *)(iVar2 + 0x24);
  }
  return;
}


// --- GetDecalTexFlipVerticalByHandle  @006b4420  body=34  c=0/2 ---
//   callees: FUN_00706364, GetDMScriptRoot


/* DWS-native: function GetDecalTexFlipVerticalByHandle(dechnd: Integer): Boolean */

bool __stdcall GetDecalTexFlipVerticalByHandle(int dechnd)

{
  undefined1 uVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706364(puVar2,dechnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x114);
  }
  return (bool)uVar1;
}


// --- GetDecalTexRollAngleByHandle  @006b43d0  body=45  c=0/3 ---
//   callees: FUN_00706364, FUN_0080a2d4, GetDMScriptRoot


/* DWS-native: function GetDecalTexRollAngleByHandle(dechnd: Integer): Float */

float __stdcall GetDecalTexRollAngleByHandle(int dechnd)

{
  undefined *puVar1;
  int iVar2;
  float fVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(puVar1,dechnd);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_0080a2d4();
  }
  return fVar3;
}


// --- GetDecalVisibleByHandle  @006b6398  body=31  c=0/2 ---
//   callees: FUN_00706364, GetDMScriptRoot


/* DWS-native: function GetDecalVisibleByHandle(dechnd: Integer): Boolean */

bool __stdcall GetDecalVisibleByHandle(int dechnd)

{
  undefined1 uVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706364(puVar2,dechnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 100);
  }
  return (bool)uVar1;
}


// --- IsDecalInCircle  @006b1c48  body=63  c=0/3 ---
//   callees: FUN_00824ff0, GetDMScriptRoot, GetSoundManager


/* DWS-native: function IsDecalInCircle(const centerx, centery, radius: Float; const materialname:
   String): Boolean */

bool __stdcall IsDecalInCircle(float centerx,float centery,float radius,char *materialname)

{
  undefined1 uVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  float fVar3;
  float fVar4;
  
  fVar4 = centerx + 0.5;
  fVar3 = centery + 0.5;
  puVar2 = GetDMScriptRoot();
  puVar2 = GetSoundManager(*(undefined **)(puVar2 + 0x4c));
  uVar1 = FUN_00824ff0(puVar2,materialname,extraout_ECX,radius,fVar3,fVar4);
  return (bool)uVar1;
}


// --- SetDecalDataByHandle  @006b415c  body=344  c=0/13 ---
//   callees: FUN_004a2144, FUN_004ef2c0, FUN_00706364, FUN_0080a294, FUN_0080b208, FUN_0080b234, FUN_0080b24c, FUN_0080b264, ... +5 more


/* DWS-native: procedure SetDecalDataByHandle(dechnd: Integer; w, h, x, z, texoff0, texoff1, scale0,
   scale1, texscale0, texscale1, texang, eps: Float; texrot, texscale, texoff, texoffrot: Boolean;
   libmat, decname: String) */

void __stdcall
SetDecalDataByHandle
          (int dechnd,float w,float h,float x,float z,float texoff0,float texoff1,float scale0,
          float scale1,float texscale0,float texscale1,float texang,float eps,bool texrot,
          bool texscale,bool texoff,bool texoffrot,char *libmat,char *decname)

{
  undefined *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_18 = (undefined1 *)0x6b416b;
  _System_LStrAddRef(libmat);
  puStack_18 = (undefined1 *)0x6b4173;
  _System_LStrAddRef(decname);
  puStack_1c = &LAB_006b42b4;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  puStack_18 = &stack0xfffffffc;
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(puVar1,dechnd);
  if (iVar2 != 0) {
    FUN_0080b234(iVar2);
    FUN_0080b24c(iVar2);
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x44),0);
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x44),2);
    FUN_004a2144(&local_10);
    *(undefined4 *)(iVar2 + 0xb8) = local_10;
    *(undefined4 *)(iVar2 + 0xbc) = local_c;
    *(undefined4 *)(iVar2 + 0xc0) = local_8;
    FUN_004a2144(&local_10);
    FUN_0080b208(iVar2,&local_10);
    FUN_004a2144(&local_10);
    *(undefined4 *)(iVar2 + 0xd0) = local_10;
    *(undefined4 *)(iVar2 + 0xd4) = local_c;
    *(undefined4 *)(iVar2 + 0xd8) = local_8;
    FUN_0080a294(iVar2);
    FUN_0080b264(iVar2);
    *(bool *)(iVar2 + 0x110) = texrot;
    *(bool *)(iVar2 + 0x111) = texscale;
    *(bool *)(iVar2 + 0x112) = texoff;
    *(bool *)(iVar2 + 0x113) = texoffrot;
    FUN_004ef2c0(*(undefined4 *)(iVar2 + 0xa0),libmat);
    _System_LStrAsg((char **)(iVar2 + 0xa8),decname);
  }
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_006b42bb;
  puStack_1c = (undefined1 *)0x6b42b3;
  _System_LStrArrayClr(&libmat,2);
  return;
}


// --- SetDecalNameByHandle  @006b42fc  body=81  c=0/5 ---
//   callees: FUN_00706364, GetDMScriptRoot, _System_LStrAddRef, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetDecalNameByHandle(dechnd: Integer; decname: String) */

void __stdcall SetDecalNameByHandle(int dechnd,char *decname)

{
  undefined *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6b4308;
  _System_LStrAddRef(decname);
  puStack_10 = &LAB_006b434d;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(puVar1,dechnd);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0xa8),decname);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b4354;
  puStack_10 = (undefined1 *)0x6b434c;
  _System_LStrClr(&decname);
  return;
}


// --- SetDecalParentHndByHandle  @006b4488  body=88  c=0/3 ---
//   callees: FUN_00706364, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetDecalParentHndByHandle(dechnd, parenthnd: Integer) */

void __stdcall SetDecalParentHndByHandle(int dechnd,int parenthnd)

{
  undefined *puVar1;
  int iVar2;
  TGameObject *pTVar3;
  TGameObject *pTVar4;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(puVar1,dechnd);
  if (iVar2 != 0) {
    puVar1 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle(puVar1,*(int *)(iVar2 + 0xc));
    puVar1 = GetDMScriptRoot();
    pTVar4 = ValidateGameObjectHandle(puVar1,parenthnd);
    if (pTVar3 != (TGameObject *)0x0) {
      *(undefined4 *)&pTVar3->field_0xd8 = 0;
      *(undefined4 *)(iVar2 + 0xc) = 0;
    }
    if (pTVar4 != (TGameObject *)0x0) {
      *(int *)&pTVar4->field_0xd8 = iVar2;
      *(TGameObject **)(iVar2 + 0xc) = pTVar4;
    }
  }
  return;
}


// --- SetDecalPositionByHandle  @006b438c  body=65  c=0/4 ---
//   callees: FUN_004a2144, FUN_00706364, FUN_00890d00, GetDMScriptRoot


/* DWS-native: procedure SetDecalPositionByHandle(dechnd: Integer; x, z: Float) */

void __stdcall SetDecalPositionByHandle(int dechnd,float x,float z)

{
  undefined4 uVar1;
  undefined *puVar2;
  int iVar3;
  undefined1 local_10 [12];
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706364(puVar2,dechnd);
  if (iVar3 != 0) {
    uVar1 = *(undefined4 *)(iVar3 + 0x44);
    FUN_004a2144(local_10);
    FUN_00890d00(uVar1,local_10);
  }
  return;
}


// --- SetDecalTexFlipVerticalByHandle  @006b4444  body=33  c=0/2 ---
//   callees: FUN_00706364, GetDMScriptRoot


/* DWS-native: procedure SetDecalTexFlipVerticalByHandle(dechnd: Integer; texflipvertical: Boolean)
    */

void __stdcall SetDecalTexFlipVerticalByHandle(int dechnd,bool texflipvertical)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(puVar1,dechnd);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x114) = texflipvertical;
  }
  return;
}


// --- SetDecalTexRollAngleByHandle  @006b4400  body=32  c=0/3 ---
//   callees: FUN_00706364, FUN_0080a294, GetDMScriptRoot


/* DWS-native: procedure SetDecalTexRollAngleByHandle(dechnd: Integer; texrollangle: Float) */

void __stdcall SetDecalTexRollAngleByHandle(int dechnd,float texrollangle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(puVar1,dechnd);
  if (iVar2 != 0) {
    FUN_0080a294();
  }
  return;
}


// --- SetDecalVisibleByHandle  @006b63b8  body=32  c=0/2 ---
//   callees: FUN_00706364, GetDMScriptRoot


/* DWS-native: procedure SetDecalVisibleByHandle(dechnd: Integer; visible: Boolean) */

void __stdcall SetDecalVisibleByHandle(int dechnd,bool visible)

{
  undefined *puVar1;
  int *piVar2;
  
  puVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706364(puVar1,dechnd);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0x38))(piVar2,visible);
  }
  return;
}


