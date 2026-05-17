// =============================================================== //
// Bucket: decal
// Functions: 28
// =============================================================== //
//
// Table of contents:
//   DecalManagerClear                                            @ 006b464c  body=19, callers=0
//   DecalManagerGetDecalCount                                    @ 006b4638  body=19, callers=0
//   DecalManagerGetDecalHandleByIndex                            @ 006b461c  body=28, callers=0
//   DecalManagerGetDecalHandleByName                             @ 006b455c  body=71, callers=0
//   DecalManagerGetDecalHandleByNameExt                          @ 006b45b4  body=87, callers=0
//   DecalManagerGetDecalIndexByHandle                            @ 006b4524  body=53, callers=0
//   DecalManagerGetDecalMaxDist                                  @ 006b63d8  body=28, callers=0
//   DecalManagerSetDecalMaxDist                                  @ 006b63f4  body=28, callers=0
//   DecalSetManagerBuildConnections                              @ 006b3e48  body=168, callers=0
//   DecalSetManagerBuildConnections64                            @ 006b3efc  body=183, callers=0
//   DoDecalPositionChangedByHandle                               @ 006b44e0  body=35, callers=0
//   DoDecalSeasonChangedByHandle                                 @ 006b4504  body=29, callers=0
//   GetDecalDataByHandle                                         @ 006b406c  body=238, callers=0
//   GetDecalMaterialNameByHandle                                 @ 006b1cd4  body=55, callers=0
//   GetDecalNameByHandle                                         @ 006b42c4  body=55, callers=0
//   GetDecalParentHndByHandle                                    @ 006b4468  body=31, callers=0
//   GetDecalPositionByHandle                                     @ 006b435c  body=45, callers=0
//   GetDecalTexFlipVerticalByHandle                              @ 006b4420  body=34, callers=0
//   GetDecalTexRollAngleByHandle                                 @ 006b43d0  body=45, callers=0
//   GetDecalVisibleByHandle                                      @ 006b6398  body=31, callers=0
//   IsDecalInCircle                                              @ 006b1c48  body=63, callers=0
//   SetDecalDataByHandle                                         @ 006b415c  body=344, callers=0
//   SetDecalNameByHandle                                         @ 006b42fc  body=81, callers=0
//   SetDecalParentHndByHandle                                    @ 006b4488  body=88, callers=0
//   SetDecalPositionByHandle                                     @ 006b438c  body=65, callers=0
//   SetDecalTexFlipVerticalByHandle                              @ 006b4444  body=33, callers=0
//   SetDecalTexRollAngleByHandle                                 @ 006b4400  body=32, callers=0
//   SetDecalVisibleByHandle                                      @ 006b63b8  body=32, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006b464c
// name:      DecalManagerClear
// signature: DWS-native: procedure DecalManagerClear
// body_size: 19
// callers (0): (none)
// callees (3): FUN_00710220, FUN_0080c5c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DecalManagerClear */

void __stdcall DecalManagerClear(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710220(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0080c5c4();
  return;
}


// ====================================================================== //
// addr:      006b4638
// name:      DecalManagerGetDecalCount
// signature: DWS-native: function DecalManagerGetDecalCount: Integer
// body_size: 19
// callers (0): (none)
// callees (3): FUN_00710220, FUN_0080ca14, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function DecalManagerGetDecalCount: Integer */

int __stdcall DecalManagerGetDecalCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710220(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_0080ca14();
  return iVar1;
}


// ====================================================================== //
// addr:      006b461c
// name:      DecalManagerGetDecalHandleByIndex
// signature: DWS-native: function DecalManagerGetDecalHandleByIndex(decindex: Integer): Integer
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710220, FUN_0080c858, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function DecalManagerGetDecalHandleByIndex(decindex: Integer): Integer */

int __stdcall DecalManagerGetDecalHandleByIndex(int decindex)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710220(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_0080c858(uVar2,decindex);
  return iVar1;
}


// ====================================================================== //
// addr:      006b455c
// name:      DecalManagerGetDecalHandleByName
// signature: DWS-native: function DecalManagerGetDecalHandleByName(decname: String): Integer
// body_size: 71
// callers (0): (none)
// callees (5): FUN_00405400, FUN_004058b0, FUN_00710220, FUN_0080c874, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function DecalManagerGetDecalHandleByName(decname: String): Integer */

int __stdcall DecalManagerGetDecalHandleByName(char *decname)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6b4568;
  FUN_004058b0(decname);
  puStack_10 = &LAB_006b45a3;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710220(*(undefined4 *)(iVar2 + 0x4c));
  FUN_0080c874(uVar3,decname);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b45aa;
  puStack_10 = (undefined1 *)0x6b45a2;
  iVar2 = FUN_00405400(&decname,uStack_14,puVar1);
  return iVar2;
}


// ====================================================================== //
// addr:      006b45b4
// name:      DecalManagerGetDecalHandleByNameExt
// signature: DWS-native: function DecalManagerGetDecalHandleByNameExt(decname, libmatname: String): Integer
// body_size: 87
// callers (0): (none)
// callees (5): FUN_00405424, FUN_004058b0, FUN_00710220, FUN_0080c904, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function DecalManagerGetDecalHandleByNameExt(decname, libmatname: String): Integer */

int __stdcall DecalManagerGetDecalHandleByNameExt(char *decname,char *libmatname)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6b45c0;
  FUN_004058b0(decname);
  puStack_c = (undefined1 *)0x6b45c8;
  FUN_004058b0(libmatname);
  puStack_10 = &LAB_006b460b;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710220(*(undefined4 *)(iVar2 + 0x4c));
  FUN_0080c904(uVar3,decname,libmatname);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b4612;
  puStack_10 = (undefined1 *)0x6b460a;
  iVar2 = FUN_00405424(&decname,2,puVar1);
  return iVar2;
}


// ====================================================================== //
// addr:      006b4524
// name:      DecalManagerGetDecalIndexByHandle
// signature: DWS-native: function DecalManagerGetDecalIndexByHandle(dechnd: Integer): Integer
// body_size: 53
// callers (0): (none)
// callees (4): FUN_00706364, FUN_00710220, FUN_0080c9cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function DecalManagerGetDecalIndexByHandle(dechnd: Integer): Integer */

int __stdcall DecalManagerGetDecalIndexByHandle(int dechnd)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(uVar1,dechnd);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710220(*(undefined4 *)(iVar3 + 0x4c));
    iVar2 = FUN_0080c9cc(uVar1,iVar2);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006b63d8
// name:      DecalManagerGetDecalMaxDist
// signature: DWS-native: function DecalManagerGetDecalMaxDist: Float
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710220, FUN_0080c370, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function DecalManagerGetDecalMaxDist: Float */

float __stdcall DecalManagerGetDecalMaxDist(void)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710220(*(undefined4 *)(iVar1 + 0x4c));
  fVar2 = (float)FUN_0080c370();
  return fVar2;
}


// ====================================================================== //
// addr:      006b63f4
// name:      DecalManagerSetDecalMaxDist
// signature: DWS-native: procedure DecalManagerSetDecalMaxDist(maxdist: Float)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710220, FUN_0080c3fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DecalManagerSetDecalMaxDist(maxdist: Float) */

void __stdcall DecalManagerSetDecalMaxDist(float maxdist)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710220(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,maxdist);
  FUN_0080c3fc();
  return;
}


// ====================================================================== //
// addr:      006b3e48
// name:      DecalSetManagerBuildConnections
// signature: DWS-native: procedure DecalSetManagerBuildConnections(decalsetname: String; switched, modifypatternmap, updatehorizontexture: Boolean; randkey: Integer)
// body_size: 168
// callers (0): (none)
// callees (6): FUN_00405400, FUN_004058b0, FUN_007101f0, FUN_00778268, FUN_00808580, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DecalSetManagerBuildConnections(decalsetname: String; switched,
   modifypatternmap, updatehorizontexture: Boolean; randkey: Integer) */

void __stdcall
DecalSetManagerBuildConnections
          (char *decalsetname,bool switched,bool modifypatternmap,bool updatehorizontexture,
          int randkey)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_ffffffe0;
  undefined4 in_stack_ffffffe8;
  undefined4 uVar5;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  undefined3 uVar4;
  
  puStack_8 = (undefined1 *)0x6b3e53;
  FUN_004058b0(decalsetname);
  puStack_c = &LAB_006b3ef0;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  uVar5 = 0x6b3e66;
  puStack_8 = &stack0xfffffffc;
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) != 0) {
    if (randkey != 0) {
      iVar2 = GetDMScriptRoot();
      iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1b0);
      *(int *)(iVar2 + 0x108) = randkey;
      *(int *)(iVar2 + 0x10c) = randkey >> 0x1f;
      iVar2 = randkey;
    }
    uVar5 = 0;
    in_stack_ffffffe8 = 0;
    uVar4 = (undefined3)((uint)iVar2 >> 8);
    uVar3 = CONCAT31(uVar4,switched);
    in_stack_ffffffe0 = CONCAT31(uVar4,modifypatternmap);
    iVar2 = GetDMScriptRoot();
    uVar1 = *(undefined4 *)(iVar2 + 0x58);
    iVar2 = GetDMScriptRoot();
    FUN_00808580(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x1ac),decalsetname,uVar1,
                 in_stack_ffffffe0,uVar3,in_stack_ffffffe8,uVar5);
    if (updatehorizontexture != false) {
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
      FUN_00778268(*(undefined4 *)(iVar2 + 0x144));
    }
  }
  *in_FS_OFFSET = in_stack_ffffffe0;
  FUN_00405400(&decalsetname,in_stack_ffffffe0,in_stack_ffffffe8,&LAB_006b3ef7,uVar5);
  return;
}


// ====================================================================== //
// addr:      006b3efc
// name:      DecalSetManagerBuildConnections64
// signature: DWS-native: procedure DecalSetManagerBuildConnections64(decalsetname: String; switched, modifypatternmap, updatehorizontexture: Boolean; randkey0, randkey1: Integer)
// body_size: 183
// callers (0): (none)
// callees (7): FUN_00405400, FUN_004058b0, FUN_007101f0, FUN_00778268, FUN_00808580, GetDMScriptRoot, _System_PackInt64
// ====================================================================== //


/* DWS-native: procedure DecalSetManagerBuildConnections64(decalsetname: String; switched,
   modifypatternmap, updatehorizontexture: Boolean; randkey0, randkey1: Integer) */

void __stdcall
DecalSetManagerBuildConnections64
          (char *decalsetname,bool switched,bool modifypatternmap,bool updatehorizontexture,
          int randkey0,int randkey1)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 extraout_EDX;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_ffffffe0;
  undefined4 in_stack_ffffffe8;
  undefined4 uVar5;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  undefined3 uVar4;
  
  puStack_8 = (undefined1 *)0x6b3f07;
  FUN_004058b0(decalsetname);
  puStack_c = &LAB_006b3fb3;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  uVar5 = 0x6b3f1a;
  puStack_8 = &stack0xfffffffc;
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    if ((randkey0 != 0) && (randkey1 != 0)) {
      uVar2 = _System_PackInt64(randkey0,randkey1);
      uVar5 = extraout_EDX;
      iVar1 = GetDMScriptRoot();
      iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x1b0);
      *(undefined4 *)(iVar1 + 0x108) = uVar2;
      *(undefined4 *)(iVar1 + 0x10c) = uVar5;
    }
    uVar5 = 0;
    in_stack_ffffffe8 = 0;
    uVar4 = (undefined3)((uint)iVar1 >> 8);
    uVar3 = CONCAT31(uVar4,switched);
    in_stack_ffffffe0 = CONCAT31(uVar4,modifypatternmap);
    iVar1 = GetDMScriptRoot();
    uVar2 = *(undefined4 *)(iVar1 + 0x58);
    iVar1 = GetDMScriptRoot();
    FUN_00808580(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x1ac),decalsetname,uVar2,
                 in_stack_ffffffe0,uVar3,in_stack_ffffffe8,uVar5);
    if (updatehorizontexture != false) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
      FUN_00778268(*(undefined4 *)(iVar1 + 0x144));
    }
  }
  *in_FS_OFFSET = in_stack_ffffffe0;
  FUN_00405400(&decalsetname,in_stack_ffffffe0,in_stack_ffffffe8,&LAB_006b3fba,uVar5);
  return;
}


// ====================================================================== //
// addr:      006b44e0
// name:      DoDecalPositionChangedByHandle
// signature: DWS-native: procedure DoDecalPositionChangedByHandle(dechnd: Integer)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_00706364, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DoDecalPositionChangedByHandle(dechnd: Integer) */

void __stdcall DoDecalPositionChangedByHandle(int dechnd)

{
  undefined4 uVar1;
  int *piVar2;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706364(uVar1,dechnd);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0xa4))(piVar2,piVar2[0x11]);
  }
  return;
}


// ====================================================================== //
// addr:      006b4504
// name:      DoDecalSeasonChangedByHandle
// signature: DWS-native: procedure DoDecalSeasonChangedByHandle(dechnd: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_00706364, FUN_0080b0cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DoDecalSeasonChangedByHandle(dechnd: Integer) */

void __stdcall DoDecalSeasonChangedByHandle(int dechnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(uVar1,dechnd);
  if (iVar2 != 0) {
    FUN_0080b0cc();
  }
  return;
}


// ====================================================================== //
// addr:      006b406c
// name:      GetDecalDataByHandle
// signature: DWS-native: procedure GetDecalDataByHandle(dechnd: Integer; var w, h, x, z, texoff0, texoff1, scale0, scale1, texscale0, texscale1, texang, eps: Float; var texrot, texscale, texoff, texoffrot: Boolean; var libmat, decname: String)
// body_size: 238
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00706364, FUN_0080a2d4, GetDMScriptRoot
// ====================================================================== //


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
  undefined4 uVar2;
  int iVar3;
  float10 in_ST0;
  undefined3 in_stack_0000003d;
  undefined3 in_stack_00000041;
  undefined3 in_stack_00000045;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706364(uVar2,dechnd);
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
    FUN_00405454(libmat,*(undefined4 *)(*(int *)(iVar3 + 0xa0) + 0x3c));
    FUN_00405454(decname,*(undefined4 *)(iVar3 + 0xa8));
  }
  return;
}


// ====================================================================== //
// addr:      006b1cd4
// name:      GetDecalMaterialNameByHandle
// signature: DWS-native: function GetDecalMaterialNameByHandle(const handle: Integer): String
// body_size: 55
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706364, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetDecalMaterialNameByHandle(const handle: Integer): String */

char * __stdcall GetDecalMaterialNameByHandle(int handle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(handle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(handle,*(undefined4 *)(iVar2 + 0x13c));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006b42c4
// name:      GetDecalNameByHandle
// signature: DWS-native: function GetDecalNameByHandle(dechnd: Integer): String
// body_size: 55
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706364, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetDecalNameByHandle(dechnd: Integer): String */

char * __stdcall GetDecalNameByHandle(int dechnd)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(dechnd);
  }
  else {
    pcVar3 = (char *)FUN_00405454(dechnd,*(undefined4 *)(iVar2 + 0xa8));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006b4468
// name:      GetDecalParentHndByHandle
// signature: DWS-native: function GetDecalParentHndByHandle(dechnd: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00706364, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetDecalParentHndByHandle(dechnd: Integer): Integer */

int __stdcall GetDecalParentHndByHandle(int dechnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(uVar1,dechnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xc);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006b435c
// name:      GetDecalPositionByHandle
// signature: DWS-native: procedure GetDecalPositionByHandle(dechnd: Integer; var x, z: Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706364, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetDecalPositionByHandle(dechnd: Integer; var x, z: Float) */

void __stdcall GetDecalPositionByHandle(int dechnd,float *x,float z)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(uVar1,dechnd);
  if (iVar2 != 0) {
    iVar2 = *(int *)(iVar2 + 0x44);
    *x = *(float *)(iVar2 + 0x1c);
    *(undefined4 *)z = *(undefined4 *)(iVar2 + 0x24);
  }
  return;
}


// ====================================================================== //
// addr:      006b4420
// name:      GetDecalTexFlipVerticalByHandle
// signature: DWS-native: function GetDecalTexFlipVerticalByHandle(dechnd: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706364, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetDecalTexFlipVerticalByHandle(dechnd: Integer): Boolean */

bool __stdcall GetDecalTexFlipVerticalByHandle(int dechnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706364(uVar2,dechnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x114);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006b43d0
// name:      GetDecalTexRollAngleByHandle
// signature: DWS-native: function GetDecalTexRollAngleByHandle(dechnd: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00706364, FUN_0080a2d4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetDecalTexRollAngleByHandle(dechnd: Integer): Float */

float __stdcall GetDecalTexRollAngleByHandle(int dechnd)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(uVar1,dechnd);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_0080a2d4();
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006b6398
// name:      GetDecalVisibleByHandle
// signature: DWS-native: function GetDecalVisibleByHandle(dechnd: Integer): Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00706364, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetDecalVisibleByHandle(dechnd: Integer): Boolean */

bool __stdcall GetDecalVisibleByHandle(int dechnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706364(uVar2,dechnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 100);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006b1c48
// name:      IsDecalInCircle
// signature: DWS-native: function IsDecalInCircle(const centerx, centery, radius: Float; const materialname: String): Boolean
// body_size: 63
// callers (0): (none)
// callees (3): FUN_00710238, FUN_00824ff0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsDecalInCircle(const centerx, centery, radius: Float; const materialname:
   String): Boolean */

bool __stdcall IsDecalInCircle(float centerx,float centery,float radius,char *materialname)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 extraout_ECX;
  float fVar4;
  float fVar5;
  
  fVar5 = centerx + 0.5;
  fVar4 = centery + 0.5;
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710238(*(undefined4 *)(iVar2 + 0x4c));
  uVar1 = FUN_00824ff0(uVar3,materialname,extraout_ECX,radius,fVar4,fVar5);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006b415c
// name:      SetDecalDataByHandle
// signature: DWS-native: procedure SetDecalDataByHandle(dechnd: Integer; w, h, x, z, texoff0, texoff1, scale0, scale1, texscale0, texscale1, texang, eps: Float; texrot, texscale, texoff, texoffrot: Boolean; libmat, decname: String)
// body_size: 344
// callers (0): (none)
// callees (13): FUN_00405424, FUN_00405454, FUN_004058b0, FUN_004a2144, FUN_004ef2c0, FUN_00706364, FUN_0080a294, FUN_0080b208, ... +5 more
// ====================================================================== //


/* DWS-native: procedure SetDecalDataByHandle(dechnd: Integer; w, h, x, z, texoff0, texoff1, scale0,
   scale1, texscale0, texscale1, texang, eps: Float; texrot, texscale, texoff, texoffrot: Boolean;
   libmat, decname: String) */

void __stdcall
SetDecalDataByHandle
          (int dechnd,float w,float h,float x,float z,float texoff0,float texoff1,float scale0,
          float scale1,float texscale0,float texscale1,float texang,float eps,bool texrot,
          bool texscale,bool texoff,bool texoffrot,char *libmat,char *decname)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_18 = (undefined1 *)0x6b416b;
  FUN_004058b0(libmat);
  puStack_18 = (undefined1 *)0x6b4173;
  FUN_004058b0(decname);
  puStack_1c = &LAB_006b42b4;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  puStack_18 = &stack0xfffffffc;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706364(uVar2,dechnd);
  if (iVar3 != 0) {
    FUN_0080b234(iVar3);
    FUN_0080b24c(iVar3);
    FUN_00890d34(*(undefined4 *)(iVar3 + 0x44),0);
    FUN_00890d34(*(undefined4 *)(iVar3 + 0x44),2);
    FUN_004a2144(&local_10);
    *(undefined4 *)(iVar3 + 0xb8) = local_10;
    *(undefined4 *)(iVar3 + 0xbc) = local_c;
    *(undefined4 *)(iVar3 + 0xc0) = local_8;
    FUN_004a2144(&local_10);
    FUN_0080b208(iVar3,&local_10);
    FUN_004a2144(&local_10);
    *(undefined4 *)(iVar3 + 0xd0) = local_10;
    *(undefined4 *)(iVar3 + 0xd4) = local_c;
    *(undefined4 *)(iVar3 + 0xd8) = local_8;
    FUN_0080a294(iVar3);
    FUN_0080b264(iVar3);
    *(bool *)(iVar3 + 0x110) = texrot;
    *(bool *)(iVar3 + 0x111) = texscale;
    *(bool *)(iVar3 + 0x112) = texoff;
    *(bool *)(iVar3 + 0x113) = texoffrot;
    FUN_004ef2c0(*(undefined4 *)(iVar3 + 0xa0),libmat);
    FUN_00405454(iVar3 + 0xa8,decname);
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_006b42bb;
  puStack_1c = (undefined1 *)0x6b42b3;
  FUN_00405424(&libmat,2,puVar1);
  return;
}


// ====================================================================== //
// addr:      006b42fc
// name:      SetDecalNameByHandle
// signature: DWS-native: procedure SetDecalNameByHandle(dechnd: Integer; decname: String)
// body_size: 81
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_004058b0, FUN_00706364, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetDecalNameByHandle(dechnd: Integer; decname: String) */

void __stdcall SetDecalNameByHandle(int dechnd,char *decname)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6b4308;
  FUN_004058b0(decname);
  puStack_10 = &LAB_006b434d;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706364(uVar2,dechnd);
  if (iVar3 != 0) {
    FUN_00405454(iVar3 + 0xa8,decname);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b4354;
  puStack_10 = (undefined1 *)0x6b434c;
  FUN_00405400(&decname,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      006b4488
// name:      SetDecalParentHndByHandle
// signature: DWS-native: procedure SetDecalParentHndByHandle(dechnd, parenthnd: Integer)
// body_size: 88
// callers (0): (none)
// callees (3): FUN_00706090, FUN_00706364, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetDecalParentHndByHandle(dechnd, parenthnd: Integer) */

void __stdcall SetDecalParentHndByHandle(int dechnd,int parenthnd)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(uVar1,dechnd);
  if (iVar2 != 0) {
    uVar1 = GetDMScriptRoot();
    iVar3 = FUN_00706090(uVar1,*(undefined4 *)(iVar2 + 0xc));
    uVar1 = GetDMScriptRoot();
    iVar4 = FUN_00706090(uVar1,parenthnd);
    if (iVar3 != 0) {
      *(undefined4 *)(iVar3 + 0xd8) = 0;
      *(undefined4 *)(iVar2 + 0xc) = 0;
    }
    if (iVar4 != 0) {
      *(int *)(iVar4 + 0xd8) = iVar2;
      *(int *)(iVar2 + 0xc) = iVar4;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b438c
// name:      SetDecalPositionByHandle
// signature: DWS-native: procedure SetDecalPositionByHandle(dechnd: Integer; x, z: Float)
// body_size: 65
// callers (0): (none)
// callees (4): FUN_004a2144, FUN_00706364, FUN_00890d00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetDecalPositionByHandle(dechnd: Integer; x, z: Float) */

void __stdcall SetDecalPositionByHandle(int dechnd,float x,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(uVar1,dechnd);
  if (iVar2 != 0) {
    uVar1 = *(undefined4 *)(iVar2 + 0x44);
    FUN_004a2144(local_10);
    FUN_00890d00(uVar1,local_10);
  }
  return;
}


// ====================================================================== //
// addr:      006b4444
// name:      SetDecalTexFlipVerticalByHandle
// signature: DWS-native: procedure SetDecalTexFlipVerticalByHandle(dechnd: Integer; texflipvertical: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_00706364, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetDecalTexFlipVerticalByHandle(dechnd: Integer; texflipvertical: Boolean)
    */

void __stdcall SetDecalTexFlipVerticalByHandle(int dechnd,bool texflipvertical)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(uVar1,dechnd);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x114) = texflipvertical;
  }
  return;
}


// ====================================================================== //
// addr:      006b4400
// name:      SetDecalTexRollAngleByHandle
// signature: DWS-native: procedure SetDecalTexRollAngleByHandle(dechnd: Integer; texrollangle: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706364, FUN_0080a294, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetDecalTexRollAngleByHandle(dechnd: Integer; texrollangle: Float) */

void __stdcall SetDecalTexRollAngleByHandle(int dechnd,float texrollangle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706364(uVar1,dechnd);
  if (iVar2 != 0) {
    FUN_0080a294();
  }
  return;
}


// ====================================================================== //
// addr:      006b63b8
// name:      SetDecalVisibleByHandle
// signature: DWS-native: procedure SetDecalVisibleByHandle(dechnd: Integer; visible: Boolean)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00706364, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetDecalVisibleByHandle(dechnd: Integer; visible: Boolean) */

void __stdcall SetDecalVisibleByHandle(int dechnd,bool visible)

{
  undefined4 uVar1;
  int *piVar2;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706364(uVar1,dechnd);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0x38))(piVar2,visible);
  }
  return;
}


