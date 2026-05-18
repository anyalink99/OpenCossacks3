// =============================================================== //
// Bucket: lib
// Functions: 43
// =============================================================== //
//
// Table of contents:
//   GetLibActorDistanceMaxByHandle                               @ 006b50b8  body=45, c=0/2
//   GetLibActorDynamicUniformsCountByHandle                      @ 006b570c  body=48, c=0/3
//   GetLibActorDynamicUniformsDataByHandleByIndex                @ 006b573c  body=226, c=0/4
//   GetLibActorHandleByLibActorName                              @ 006b4c08  body=84, c=0/4
//   GetLibActorImpCoronasAddByHandleByIndex                      @ 006b5efc  body=104, c=0/6
//   GetLibActorImpCoronasCountByHandleByIndex                    @ 006b5f64  body=88, c=0/5
//   GetLibActorImpCoronasDataByHandleByIndex                     @ 006b5fbc  body=137, c=0/6
//   GetLibActorImpDataByHndByInd                                 @ 006b5a70  body=315, c=0/4
//   GetLibActorLODActorCollectionCountByHandle                   @ 006b58e4  body=33, c=0/3
//   GetLibActorLODActorCollectionCountLODByHandleByIndex         @ 006b61f8  body=66, c=0/5
//   GetLibActorLODActorCollectionDistanceMaxByHandleByIndex      @ 006b62b0  body=113, c=0/6
//   GetLibActorLODActorCollectionDistanceMinByHandleByIndex      @ 006b623c  body=113, c=0/6
//   GetLibActorLODActorCollectionImposterSamplesPerAxisByHandleB @ 006b6198  body=94, c=0/4
//   GetLibActorLODActorCollectionImposterTextureFillRatioByHandl @ 006b60d4  body=100, c=0/5
//   GetLibActorLODActorCollectionImposterTextureSizeByHandleByIn @ 006b6138  body=94, c=0/4
//   GetLibActorLODActorCollectionImpostoredByHandleByIndex       @ 006b5908  body=64, c=0/4
//   GetLibActorMeshPoolDataByHandle                              @ 006b5108  body=81, c=0/2
//   GetLibActorShaderLODDataByHandleByIndex                      @ 006b5468  body=137, c=0/4
//   GetLibActorShaderLODListCountByHandle                        @ 006b5440  body=39, c=0/3
//   GetLibActorShaderLODListDataByHandle                         @ 006b5290  body=58, c=0/2
//   GetLibMaterialShaderTexExCount                               @ 006577d4  body=48, c=0/3
//   GetLibMaterialTextureFormat                                  @ 00657804  body=44, c=0/3
//   LibActorDestroyImposterHandlesByHandle                       @ 006b5074  body=29, c=0/3
//   LibActorDynamicUniformsAddByHandle                           @ 006b56c8  body=65, c=0/4
//   LibActorDynamicUniformsClearByHandle                         @ 006b569c  body=44, c=0/3
//   LibActorGetMeshPoolDistIMByHandle                            @ 006b5034  body=29, c=0/3
//   LibActorLoadByHandle                                         @ 006b4e80  body=330, c=0/13
//   LibActorPrepareDistanceMaxByHandle                           @ 006b5054  body=29, c=0/3
//   LibActorReloadByHandle                                       @ 006b4c6c  body=278, c=0/10
//   LibActorRequestPoolsByHandle                                 @ 006b4d84  body=250, c=0/8
//   LibActorSaveByHandle                                         @ 006b4fdc  body=75, c=0/4
//   LibActorShaderLODListAddByHandle                             @ 006b5408  body=56, c=0/4
//   LibActorShaderLODListCalcMinMaxByHandle                      @ 006b5094  body=35, c=0/3
//   LibActorShaderLODListClearByHandle                           @ 006b53e4  body=35, c=0/3
//   SetLibActorDistanceMaxByHandle                               @ 006b50e8  body=32, c=0/3
//   SetLibActorDynamicUniformsDataByHandleByIndex                @ 006b5820  body=194, c=0/5
//   SetLibActorImpCoronasDataByHandleByIndex                     @ 006b6048  body=137, c=0/8
//   SetLibActorImpDataByHndByInd                                 @ 006b5bac  body=829, c=0/18
//   SetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex   @ 006b6324  body=113, c=0/8
//   SetLibActorLODActorCollectionImpostoredByHandleByIndex       @ 006b5948  body=296, c=0/11
//   SetLibActorMeshPoolDataByHandle                              @ 006b515c  body=307, c=0/11
//   SetLibActorShaderLODDataByHandleByIndex                      @ 006b54f4  body=424, c=0/16
//   SetLibActorShaderLODListDataByHandle                         @ 006b52cc  body=279, c=0/9
//
// =============================================================== //

// --- GetLibActorDistanceMaxByHandle  @006b50b8  body=45  c=0/2 ---
//   callees: FUN_007063f4, GetDMScriptRoot


/* DWS-native: function GetLibActorDistanceMaxByHandle(libactorhandle: Integer): Float */

float __stdcall GetLibActorDistanceMaxByHandle(int libactorhandle)

{
  undefined *puVar1;
  int iVar2;
  float fVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0x168);
  }
  return fVar3;
}


// --- GetLibActorDynamicUniformsCountByHandle  @006b570c  body=48  c=0/3 ---
//   callees: FUN_007063f4, FUN_00859110, GetDMScriptRoot


/* DWS-native: function GetLibActorDynamicUniformsCountByHandle(libactorhandle: Integer): Integer */

int __stdcall GetLibActorDynamicUniformsCountByHandle(int libactorhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x1b4) == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00859110(*(undefined4 *)(iVar2 + 0x1b4));
  }
  return iVar2;
}


// --- GetLibActorDynamicUniformsDataByHandleByIndex  @006b573c  body=226  c=0/4 ---
//   callees: FUN_007063f4, FUN_008590e0, FUN_00859110, GetDMScriptRoot


/* DWS-native: procedure GetLibActorDynamicUniformsDataByHandleByIndex(libactorhandle, dynuniind:
   Integer; var ui: Integer; var uv0x, uv0y, uv0z, uv0w, uv1x, uv1y, uv1z, uv1w, uv2x, uv2y, uv2z,
   uv2w, uv3x, uv3y, uv3z, uv3w: Float) */

void __stdcall
GetLibActorDynamicUniformsDataByHandleByIndex
          (int libactorhandle,int dynuniind,int *ui,float *uv0x,float uv0y,float uv0z,float uv0w,
          float uv1x,float uv1y,float uv1z,float uv1w,float uv2x,float uv2y,float uv2z,float uv2w,
          float uv3x,float uv3y,float uv3z,float uv3w)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (((iVar2 != 0) && (*(int *)(iVar2 + 0x1b4) != 0)) && (-1 < dynuniind)) {
    iVar3 = FUN_00859110(*(undefined4 *)(iVar2 + 0x1b4));
    if (dynuniind < iVar3) {
      iVar2 = FUN_008590e0(*(undefined4 *)(iVar2 + 0x1b4),dynuniind);
      *ui = *(int *)(iVar2 + 4);
      *uv0x = *(float *)(iVar2 + 8);
      *(undefined4 *)uv0y = *(undefined4 *)(iVar2 + 0xc);
      *(undefined4 *)uv0z = *(undefined4 *)(iVar2 + 0x10);
      *(undefined4 *)uv0w = *(undefined4 *)(iVar2 + 0x14);
      *(undefined4 *)uv1x = *(undefined4 *)(iVar2 + 0x18);
      *(undefined4 *)uv1y = *(undefined4 *)(iVar2 + 0x1c);
      *(undefined4 *)uv1z = *(undefined4 *)(iVar2 + 0x20);
      *(undefined4 *)uv1w = *(undefined4 *)(iVar2 + 0x24);
      *(undefined4 *)uv2x = *(undefined4 *)(iVar2 + 0x28);
      *(undefined4 *)uv2y = *(undefined4 *)(iVar2 + 0x2c);
      *(undefined4 *)uv2z = *(undefined4 *)(iVar2 + 0x30);
      *(undefined4 *)uv2w = *(undefined4 *)(iVar2 + 0x34);
      *(undefined4 *)uv3x = *(undefined4 *)(iVar2 + 0x38);
      *(undefined4 *)uv3y = *(undefined4 *)(iVar2 + 0x3c);
      *(undefined4 *)uv3z = *(undefined4 *)(iVar2 + 0x40);
      *(undefined4 *)uv3w = *(undefined4 *)(iVar2 + 0x44);
    }
  }
  return;
}


// --- GetLibActorHandleByLibActorName  @006b4c08  body=84  c=0/4 ---
//   callees: FUN_00567e5c, GetDMScriptRoot, _System_LStrAddRef, _System_LStrClr


/* DWS-native: function GetLibActorHandleByLibActorName(libactorname: String): Integer */

int __stdcall GetLibActorHandleByLibActorName(char *libactorname)

{
  undefined *puVar1;
  char *pcVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6b4c14;
  _System_LStrAddRef(libactorname);
  puStack_10 = &LAB_006b4c5c;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  puVar1 = GetDMScriptRoot();
  FUN_00567e5c(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0xa0),libactorname);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b4c63;
  puStack_10 = (undefined1 *)0x6b4c5b;
  pcVar2 = _System_LStrClr(&libactorname);
  return (int)pcVar2;
}


// --- GetLibActorImpCoronasAddByHandleByIndex  @006b5efc  body=104  c=0/6 ---
//   callees: FUN_00425ddc, FUN_0055e65c, FUN_0056554c, FUN_005658f4, FUN_007063f4, GetDMScriptRoot


/* DWS-native: function GetLibActorImpCoronasAddByHandleByIndex(libactorhandle,
   lodactorcollectionindex: Integer): Integer */

int __stdcall
GetLibActorImpCoronasAddByHandleByIndex(int libactorhandle,int lodactorcollectionindex)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (((iVar2 != 0) && (-1 < lodactorcollectionindex)) &&
     (iVar3 = FUN_0056554c(iVar2), lodactorcollectionindex < iVar3)) {
    iVar2 = FUN_005658f4(iVar2,lodactorcollectionindex);
    if ((*(char *)(iVar2 + 0x20) != '\0') && (*(int *)(iVar2 + 0x1c) != 0)) {
      FUN_0055e65c(*(undefined4 *)(*(int *)(iVar2 + 0x1c) + 0x78));
      iVar2 = FUN_00425ddc(*(undefined4 *)(*(int *)(iVar2 + 0x1c) + 0x78));
      return iVar2 + -1;
    }
    return -1;
  }
  return -1;
}


// --- GetLibActorImpCoronasCountByHandleByIndex  @006b5f64  body=88  c=0/5 ---
//   callees: FUN_00425ddc, FUN_0056554c, FUN_005658f4, FUN_007063f4, GetDMScriptRoot


/* DWS-native: function GetLibActorImpCoronasCountByHandleByIndex(libactorhandle,
   lodactorcollectionindex: Integer): Integer */

int __stdcall
GetLibActorImpCoronasCountByHandleByIndex(int libactorhandle,int lodactorcollectionindex)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (((iVar2 != 0) && (-1 < lodactorcollectionindex)) &&
     (iVar3 = FUN_0056554c(iVar2), lodactorcollectionindex < iVar3)) {
    iVar2 = FUN_005658f4(iVar2,lodactorcollectionindex);
    if ((*(char *)(iVar2 + 0x20) != '\0') && (*(int *)(iVar2 + 0x1c) != 0)) {
      iVar2 = FUN_00425ddc(*(undefined4 *)(*(int *)(iVar2 + 0x1c) + 0x78));
      return iVar2;
    }
    return 0;
  }
  return 0;
}


// --- GetLibActorImpCoronasDataByHandleByIndex  @006b5fbc  body=137  c=0/6 ---
//   callees: FUN_00425ddc, FUN_0055e6ac, FUN_0056554c, FUN_005658f4, FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure GetLibActorImpCoronasDataByHandleByIndex(libactorhandle,
   lodactorcollectionindex, coronasindex: Integer; var elevation: Float; var samples: Integer) */

void __stdcall
GetLibActorImpCoronasDataByHandleByIndex
          (int libactorhandle,int lodactorcollectionindex,int coronasindex,float *elevation,
          int *samples)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if ((iVar2 != 0) && (-1 < lodactorcollectionindex)) {
    iVar3 = FUN_0056554c(iVar2);
    if (lodactorcollectionindex < iVar3) {
      iVar2 = FUN_005658f4(iVar2,lodactorcollectionindex);
      if (((*(char *)(iVar2 + 0x20) != '\0') && (*(int *)(iVar2 + 0x1c) != 0)) &&
         (-1 < coronasindex)) {
        iVar3 = FUN_00425ddc(*(undefined4 *)(*(int *)(iVar2 + 0x1c) + 0x78));
        if (coronasindex < iVar3) {
          iVar3 = FUN_0055e6ac(*(undefined4 *)(*(int *)(iVar2 + 0x1c) + 0x78),coronasindex);
          *elevation = *(float *)(iVar3 + 0x10);
          iVar2 = FUN_0055e6ac(*(undefined4 *)(*(int *)(iVar2 + 0x1c) + 0x78),coronasindex);
          *samples = *(int *)(iVar2 + 0xc);
        }
      }
    }
  }
  return;
}


// --- GetLibActorImpDataByHndByInd  @006b5a70  body=315  c=0/4 ---
//   callees: FUN_0056554c, FUN_005658f4, FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure GetLibActorImpDataByHndByInd(hnd,ind: Integer; var
   fr,smpsz,light,ref,comp,magf,minf: Integer; var imblend,imalpha,impers,imrot: Boolean; var
   smpratbias,smpalpscale, bckr,bckg,bckb,bcka, boffx,boffy,boffz, alptresh, mindist: Float) */

void __stdcall
GetLibActorImpDataByHndByInd
          (int hnd,int ind,int *fr,int smpsz,int light,int ref,int comp,int magf,int minf,
          bool *imblend,bool imalpha,bool impers,bool imrot,float *smpratbias,float smpalpscale,
          float bckr,float bckg,float bckb,float bcka,float boffx,float boffy,float boffz,
          float alptresh,float mindist)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined3 in_stack_0000002d;
  undefined3 in_stack_00000031;
  undefined3 in_stack_00000035;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,hnd);
  if ((iVar2 != 0) && (-1 < ind)) {
    iVar3 = FUN_0056554c(iVar2);
    if (ind < iVar3) {
      iVar2 = FUN_005658f4(iVar2,ind);
      if ((*(char *)(iVar2 + 0x20) != '\0') && (*(int *)(iVar2 + 0x1c) != 0)) {
        *fr = *(int *)(iVar2 + 0x24);
        iVar3 = *(int *)(iVar2 + 0x1c);
        *(undefined4 *)smpsz = *(undefined4 *)(iVar3 + 0x7c);
        *(uint *)light = (uint)*(byte *)(iVar3 + 0x70);
        *(uint *)ref = (uint)*(byte *)(iVar3 + 0x48);
        *(uint *)comp = (uint)*(byte *)(iVar3 + 0x67);
        *(uint *)magf = (uint)*(byte *)(iVar3 + 0x65);
        *(uint *)minf = (uint)*(byte *)(iVar3 + 0x66);
        *imblend = (*(byte *)(iVar3 + 0x40) & 1) != 0;
        *(bool *)_imalpha = (*(byte *)(*(int *)(iVar2 + 0x1c) + 0x40) & 2) != 0;
        *(bool *)_impers = (*(byte *)(*(int *)(iVar2 + 0x1c) + 0x40) & 4) != 0;
        *(bool *)_imrot = (*(byte *)(*(int *)(iVar2 + 0x1c) + 0x40) & 8) != 0;
        *smpratbias = *(float *)(iVar3 + 0x98);
        *(undefined4 *)smpalpscale = *(undefined4 *)(iVar3 + 0xa0);
        iVar2 = *(int *)(iVar3 + 0x30);
        *(undefined4 *)bckr = *(undefined4 *)(iVar2 + 0x18);
        *(undefined4 *)bckg = *(undefined4 *)(iVar2 + 0x1c);
        *(undefined4 *)bckb = *(undefined4 *)(iVar2 + 0x20);
        *(undefined4 *)bcka = *(undefined4 *)(iVar2 + 0x24);
        iVar2 = *(int *)(iVar3 + 0x34);
        *(undefined4 *)boffx = *(undefined4 *)(iVar2 + 0x1c);
        *(undefined4 *)boffy = *(undefined4 *)(iVar2 + 0x20);
        *(undefined4 *)boffz = *(undefined4 *)(iVar2 + 0x24);
        *(undefined4 *)alptresh = *(undefined4 *)(iVar3 + 0x44);
        *(undefined4 *)mindist = *(undefined4 *)(iVar3 + 0x68);
      }
    }
  }
  return;
}


// --- GetLibActorLODActorCollectionCountByHandle  @006b58e4  body=33  c=0/3 ---
//   callees: FUN_0056554c, FUN_007063f4, GetDMScriptRoot


/* DWS-native: function GetLibActorLODActorCollectionCountByHandle(libactorhandle: Integer): Integer
    */

int __stdcall GetLibActorLODActorCollectionCountByHandle(int libactorhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0056554c();
  }
  return iVar2;
}


// --- GetLibActorLODActorCollectionCountLODByHandleByIndex  @006b61f8  body=66  c=0/5 ---
//   callees: FUN_00562434, FUN_0056554c, FUN_005658f4, FUN_007063f4, GetDMScriptRoot


/* DWS-native: function GetLibActorLODActorCollectionCountLODByHandleByIndex(libactorhandle,
   lodactorcollectionindex: Integer): Integer */

int __stdcall
GetLibActorLODActorCollectionCountLODByHandleByIndex(int libactorhandle,int lodactorcollectionindex)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (((iVar2 != 0) && (-1 < lodactorcollectionindex)) &&
     (iVar3 = FUN_0056554c(iVar2), lodactorcollectionindex < iVar3)) {
    FUN_005658f4(iVar2,lodactorcollectionindex);
    iVar2 = FUN_00562434();
    return iVar2;
  }
  return 0;
}


// --- GetLibActorLODActorCollectionDistanceMaxByHandleByIndex  @006b62b0  body=113  c=0/6 ---
//   callees: FUN_0056233c, FUN_00562434, FUN_0056554c, FUN_005658f4, FUN_007063f4, GetDMScriptRoot


/* DWS-native: function GetLibActorLODActorCollectionDistanceMaxByHandleByIndex(libactorhandle,
   lodactorcollectionindex, lodindex: Integer): Float */

float __stdcall
GetLibActorLODActorCollectionDistanceMaxByHandleByIndex
          (int libactorhandle,int lodactorcollectionindex,int lodindex)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (((iVar2 != 0) && (-1 < lodactorcollectionindex)) &&
     (iVar3 = FUN_0056554c(iVar2), lodactorcollectionindex < iVar3)) {
    uVar4 = FUN_005658f4(iVar2,lodactorcollectionindex);
    if ((-1 < lodindex) && (iVar2 = FUN_00562434(uVar4), lodindex < iVar2)) {
      iVar2 = FUN_0056233c(uVar4,lodindex);
      return *(float *)(iVar2 + 0x58);
    }
    return 0.0;
  }
  return 0.0;
}


// --- GetLibActorLODActorCollectionDistanceMinByHandleByIndex  @006b623c  body=113  c=0/6 ---
//   callees: FUN_0056233c, FUN_00562434, FUN_0056554c, FUN_005658f4, FUN_007063f4, GetDMScriptRoot


/* DWS-native: function GetLibActorLODActorCollectionDistanceMinByHandleByIndex(libactorhandle,
   lodactorcollectionindex, lodindex: Integer): Float */

float __stdcall
GetLibActorLODActorCollectionDistanceMinByHandleByIndex
          (int libactorhandle,int lodactorcollectionindex,int lodindex)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (((iVar2 != 0) && (-1 < lodactorcollectionindex)) &&
     (iVar3 = FUN_0056554c(iVar2), lodactorcollectionindex < iVar3)) {
    uVar4 = FUN_005658f4(iVar2,lodactorcollectionindex);
    if ((-1 < lodindex) && (iVar2 = FUN_00562434(uVar4), lodindex < iVar2)) {
      iVar2 = FUN_0056233c(uVar4,lodindex);
      return *(float *)(iVar2 + 0x50);
    }
    return 0.0;
  }
  return 0.0;
}


// --- GetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex  @006b6198  body=94  c=0/4 ---
//   callees: FUN_0056554c, FUN_005658f4, FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure
   GetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex(libactorhandle,
   lodactorcollectionindex: Integer; var x: Integer; var y: Integer) */

void __stdcall
GetLibActorLODActorCollectionImposterSamplesPerAxisByHandleByIndex
          (int libactorhandle,int lodactorcollectionindex,int *x,int *y)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if ((iVar2 != 0) && (-1 < lodactorcollectionindex)) {
    iVar3 = FUN_0056554c(iVar2);
    if (lodactorcollectionindex < iVar3) {
      iVar2 = FUN_005658f4(iVar2,lodactorcollectionindex);
      if ((*(char *)(iVar2 + 0x20) != '\0') && (*(int *)(iVar2 + 0x1c) != 0)) {
        iVar2 = *(int *)(iVar2 + 0x1c);
        *x = *(int *)(iVar2 + 0x88);
        *y = *(int *)(iVar2 + 0x8c);
      }
    }
  }
  return;
}


// --- GetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex  @006b60d4  body=100  c=0/5 ---
//   callees: FUN_0055ff18, FUN_0056554c, FUN_005658f4, FUN_007063f4, GetDMScriptRoot


/* DWS-native: function
   GetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex(libactorhandle,
   lodactorcollectionindex: Integer): Float */

float __stdcall
GetLibActorLODActorCollectionImposterTextureFillRatioByHandleByIndex
          (int libactorhandle,int lodactorcollectionindex)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  float fVar4;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (((iVar2 != 0) && (-1 < lodactorcollectionindex)) &&
     (iVar3 = FUN_0056554c(iVar2), lodactorcollectionindex < iVar3)) {
    iVar2 = FUN_005658f4(iVar2,lodactorcollectionindex);
    if ((*(char *)(iVar2 + 0x20) != '\0') && (*(int *)(iVar2 + 0x1c) != 0)) {
      fVar4 = (float)FUN_0055ff18(*(undefined4 *)(iVar2 + 0x1c));
      return fVar4;
    }
    return 0.0;
  }
  return 0.0;
}


// --- GetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex  @006b6138  body=94  c=0/4 ---
//   callees: FUN_0056554c, FUN_005658f4, FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure
   GetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex(libactorhandle,
   lodactorcollectionindex: Integer; var x: Integer; var y: Integer) */

void __stdcall
GetLibActorLODActorCollectionImposterTextureSizeByHandleByIndex
          (int libactorhandle,int lodactorcollectionindex,int *x,int *y)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if ((iVar2 != 0) && (-1 < lodactorcollectionindex)) {
    iVar3 = FUN_0056554c(iVar2);
    if (lodactorcollectionindex < iVar3) {
      iVar2 = FUN_005658f4(iVar2,lodactorcollectionindex);
      if ((*(char *)(iVar2 + 0x20) != '\0') && (*(int *)(iVar2 + 0x1c) != 0)) {
        iVar2 = *(int *)(iVar2 + 0x1c);
        *x = *(int *)(iVar2 + 0x80);
        *y = *(int *)(iVar2 + 0x84);
      }
    }
  }
  return;
}


// --- GetLibActorLODActorCollectionImpostoredByHandleByIndex  @006b5908  body=64  c=0/4 ---
//   callees: FUN_0056554c, FUN_005658f4, FUN_007063f4, GetDMScriptRoot


/* DWS-native: function GetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle,
   lodactorcollectionindex: Integer): Boolean */

bool __stdcall
GetLibActorLODActorCollectionImpostoredByHandleByIndex
          (int libactorhandle,int lodactorcollectionindex)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (((iVar2 != 0) && (-1 < lodactorcollectionindex)) &&
     (iVar3 = FUN_0056554c(iVar2), lodactorcollectionindex < iVar3)) {
    iVar2 = FUN_005658f4(iVar2,lodactorcollectionindex);
    return (bool)*(undefined1 *)(iVar2 + 0x20);
  }
  return false;
}


// --- GetLibActorMeshPoolDataByHandle  @006b5108  body=81  c=0/2 ---
//   callees: FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure GetLibActorMeshPoolDataByHandle(libactorhandle: Integer; var pooled:
   Boolean; var childpooled: Integer; var poolmindist: Float; var poolmaxdist: Float; var
   childpoolmaxdist: Float) */

void __stdcall
GetLibActorMeshPoolDataByHandle
          (int libactorhandle,bool *pooled,int *childpooled,float *poolmindist,float *poolmaxdist,
          float *childpoolmaxdist)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 != 0) {
    *pooled = *(bool *)(iVar2 + 0x188);
    *childpooled = (uint)*(byte *)(iVar2 + 0x189);
    *poolmindist = *(float *)(iVar2 + 0x18c);
    *poolmaxdist = *(float *)(iVar2 + 0x194);
    *childpoolmaxdist = *(float *)(iVar2 + 0x1a4);
  }
  return;
}


// --- GetLibActorShaderLODDataByHandleByIndex  @006b5468  body=137  c=0/4 ---
//   callees: FUN_00546b1c, FUN_00546b4c, FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure GetLibActorShaderLODDataByHandleByIndex(libactorhnd, shaderlodlistind:
   Integer; var shaderid, shaderidnobones, shaderidim: Integer; var matdisableinimmode,
   norenderinimmode: Boolean; var mindist, maxdist, mindistim, maxdistim: Float) */

void __stdcall
GetLibActorShaderLODDataByHandleByIndex
          (int libactorhnd,int shaderlodlistind,int *shaderid,int shaderidnobones,int shaderidim,
          bool *matdisableinimmode,bool norenderinimmode,float *mindist,float maxdist,
          float mindistim,float maxdistim)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined3 in_stack_0000001d;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhnd);
  if ((iVar2 != 0) && (-1 < shaderlodlistind)) {
    iVar3 = FUN_00546b4c(*(undefined4 *)(iVar2 + 0x1ac));
    if (shaderlodlistind < iVar3) {
      iVar2 = FUN_00546b1c(*(undefined4 *)(iVar2 + 0x1ac),shaderlodlistind);
      *shaderid = *(int *)(iVar2 + 4);
      *(undefined4 *)shaderidnobones = *(undefined4 *)(iVar2 + 8);
      *(undefined4 *)shaderidim = *(undefined4 *)(iVar2 + 0xc);
      *matdisableinimmode = *(bool *)(iVar2 + 0x10);
      *_norenderinimmode = *(undefined1 *)(iVar2 + 0x11);
      *mindist = *(float *)(iVar2 + 0x14);
      *(undefined4 *)maxdist = *(undefined4 *)(iVar2 + 0x1c);
      *(undefined4 *)mindistim = *(undefined4 *)(iVar2 + 0x24);
      *(undefined4 *)maxdistim = *(undefined4 *)(iVar2 + 0x2c);
    }
  }
  return;
}


// --- GetLibActorShaderLODListCountByHandle  @006b5440  body=39  c=0/3 ---
//   callees: FUN_00546b4c, FUN_007063f4, GetDMScriptRoot


/* DWS-native: function GetLibActorShaderLODListCountByHandle(libactorhandle: Integer): Integer */

int __stdcall GetLibActorShaderLODListCountByHandle(int libactorhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00546b4c(*(undefined4 *)(iVar2 + 0x1ac));
  }
  return iVar2;
}


// --- GetLibActorShaderLODListDataByHandle  @006b5290  body=58  c=0/2 ---
//   callees: FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure GetLibActorShaderLODListDataByHandle(libactorhandle: Integer; var enabled:
   Boolean; var childpooled: Integer; var childpoolmax: Float) */

void __stdcall
GetLibActorShaderLODListDataByHandle
          (int libactorhandle,bool *enabled,int *childpooled,float *childpoolmax)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 != 0) {
    iVar2 = *(int *)(iVar2 + 0x1ac);
    *enabled = *(bool *)(iVar2 + 0x28);
    *childpooled = (uint)*(byte *)(iVar2 + 0x29);
    *childpoolmax = *(float *)(iVar2 + 0x2c);
  }
  return;
}


// --- GetLibMaterialShaderTexExCount  @006577d4  body=48  c=0/3 ---
//   callees: FUN_004eec64, FUN_00706484, GetDMScriptRoot


/* DWS-native: function GetLibMaterialShaderTexExCount(const mathnd: Integer): Integer */

int __stdcall GetLibMaterialShaderTexExCount(int mathnd)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706484(puVar1,mathnd);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x80) == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_004eec64(*(undefined4 *)(iVar2 + 0x80));
  }
  return iVar2;
}


// --- GetLibMaterialTextureFormat  @00657804  body=44  c=0/3 ---
//   callees: FUN_004ef158, FUN_00706484, GetDMScriptRoot


/* DWS-native: function GetLibMaterialTextureFormat(const mathnd: Integer): Integer */

int __stdcall GetLibMaterialTextureFormat(int mathnd)

{
  undefined *puVar1;
  int iVar2;
  uint uVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706484(puVar1,mathnd);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    iVar2 = FUN_004ef158(*(undefined4 *)(iVar2 + 0x18));
    uVar3 = (uint)*(byte *)(iVar2 + 0x1f);
  }
  return uVar3;
}


// --- LibActorDestroyImposterHandlesByHandle  @006b5074  body=29  c=0/3 ---
//   callees: FUN_005673d0, FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure LibActorDestroyImposterHandlesByHandle(libactorhandle: Integer) */

void __stdcall LibActorDestroyImposterHandlesByHandle(int libactorhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 != 0) {
    FUN_005673d0();
  }
  return;
}


// --- LibActorDynamicUniformsAddByHandle  @006b56c8  body=65  c=0/4 ---
//   callees: FUN_007063f4, FUN_008590ec, FUN_00859110, GetDMScriptRoot


/* DWS-native: function LibActorDynamicUniformsAddByHandle(libactorhandle: Integer): Integer */

int __stdcall LibActorDynamicUniformsAddByHandle(int libactorhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x1b4) == 0)) {
    iVar2 = -1;
  }
  else {
    FUN_008590ec(*(undefined4 *)(iVar2 + 0x1b4));
    iVar2 = FUN_00859110(*(undefined4 *)(iVar2 + 0x1b4));
    iVar2 = iVar2 + -1;
  }
  return iVar2;
}


// --- LibActorDynamicUniformsClearByHandle  @006b569c  body=44  c=0/3 ---
//   callees: FUN_007063f4, FUN_008590d4, GetDMScriptRoot


/* DWS-native: procedure LibActorDynamicUniformsClearByHandle(libactorhandle: Integer) */

void __stdcall LibActorDynamicUniformsClearByHandle(int libactorhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if ((iVar2 != 0) && (*(int *)(iVar2 + 0x1b4) != 0)) {
    FUN_008590d4(*(undefined4 *)(iVar2 + 0x1b4));
  }
  return;
}


// --- LibActorGetMeshPoolDistIMByHandle  @006b5034  body=29  c=0/3 ---
//   callees: FUN_00567064, FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure LibActorGetMeshPoolDistIMByHandle(libactorhandle: Integer) */

void __stdcall LibActorGetMeshPoolDistIMByHandle(int libactorhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 != 0) {
    FUN_00567064();
  }
  return;
}


// --- LibActorLoadByHandle  @006b4e80  body=330  c=0/13 ---
//   callees: FUN_00567ac4, FUN_00567db0, FUN_00567e0c, FUN_007063f4, FUN_0078e3e8, FUN_0078edec, FUN_0078f8e4, FUN_007cedec, ... +5 more


/* DWS-native: procedure LibActorLoadByHandle(libactorhandle: Integer; filename: String) */

void __stdcall LibActorLoadByHandle(int libactorhandle,char *filename)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  int local_c;
  
  puStack_1c = (undefined1 *)0x6b4e91;
  _System_LStrAddRef(filename);
  puStack_20 = &LAB_006b4fca;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  puStack_1c = &stack0xfffffffc;
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 != 0) {
    puVar1 = GetDMScriptRoot();
    local_c = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
    if (-1 < local_c + -1) {
      iVar6 = 0;
      do {
        puVar1 = GetDMScriptRoot();
        FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
        iVar3 = FUN_0078edec();
        if (-1 < iVar3 + -1) {
          iVar5 = 0;
          do {
            puVar1 = GetDMScriptRoot();
            uVar4 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
            uVar4 = FUN_0078e3e8(uVar4,iVar5);
            FUN_007cee34(uVar4,iVar2);
            iVar5 = iVar5 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        iVar6 = iVar6 + 1;
        local_c = local_c + -1;
      } while (local_c != 0);
    }
    FUN_00567e0c(*(undefined4 *)(iVar2 + 0x1c0));
    FUN_00567ac4(*(undefined4 *)(iVar2 + 0x1c0),filename);
    FUN_00567db0(*(undefined4 *)(iVar2 + 0x1c0));
    puVar1 = GetDMScriptRoot();
    local_c = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
    if (-1 < local_c + -1) {
      iVar6 = 0;
      do {
        puVar1 = GetDMScriptRoot();
        FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
        iVar3 = FUN_0078edec();
        if (-1 < iVar3 + -1) {
          iVar5 = 0;
          do {
            puVar1 = GetDMScriptRoot();
            uVar4 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
            uVar4 = FUN_0078e3e8(uVar4,iVar5);
            FUN_007cedec(uVar4,iVar2);
            iVar5 = iVar5 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        iVar6 = iVar6 + 1;
        local_c = local_c + -1;
      } while (local_c != 0);
    }
  }
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_006b4fd1;
  puStack_20 = (undefined1 *)0x6b4fc9;
  _System_LStrClr(&filename);
  return;
}


// --- LibActorPrepareDistanceMaxByHandle  @006b5054  body=29  c=0/3 ---
//   callees: FUN_00567430, FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure LibActorPrepareDistanceMaxByHandle(libactorhandle: Integer) */

void __stdcall LibActorPrepareDistanceMaxByHandle(int libactorhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 != 0) {
    FUN_00567430();
  }
  return;
}


// --- LibActorReloadByHandle  @006b4c6c  body=278  c=0/10 ---
//   callees: FUN_00567db0, FUN_00567e0c, FUN_007063f4, FUN_0078e3e8, FUN_0078edec, FUN_0078f8e4, FUN_007cedec, FUN_007cee34, ... +2 more


/* DWS-native: procedure LibActorReloadByHandle(libactorhandle: Integer) */

void __stdcall LibActorReloadByHandle(int libactorhandle)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int local_c;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 != 0) {
    puVar1 = GetDMScriptRoot();
    local_c = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
    if (-1 < local_c + -1) {
      iVar6 = 0;
      do {
        puVar1 = GetDMScriptRoot();
        FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
        iVar3 = FUN_0078edec();
        if (-1 < iVar3 + -1) {
          iVar5 = 0;
          do {
            puVar1 = GetDMScriptRoot();
            uVar4 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
            uVar4 = FUN_0078e3e8(uVar4,iVar5);
            FUN_007cee34(uVar4,iVar2);
            iVar5 = iVar5 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        iVar6 = iVar6 + 1;
        local_c = local_c + -1;
      } while (local_c != 0);
    }
    FUN_00567e0c(*(undefined4 *)(iVar2 + 0x1c0));
    FUN_00567db0(*(undefined4 *)(iVar2 + 0x1c0));
    puVar1 = GetDMScriptRoot();
    local_c = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
    if (-1 < local_c + -1) {
      iVar6 = 0;
      do {
        puVar1 = GetDMScriptRoot();
        FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
        iVar3 = FUN_0078edec();
        if (-1 < iVar3 + -1) {
          iVar5 = 0;
          do {
            puVar1 = GetDMScriptRoot();
            uVar4 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
            uVar4 = FUN_0078e3e8(uVar4,iVar5);
            FUN_007cedec(uVar4,iVar2);
            iVar5 = iVar5 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        iVar6 = iVar6 + 1;
        local_c = local_c + -1;
      } while (local_c != 0);
    }
  }
  return;
}


// --- LibActorRequestPoolsByHandle  @006b4d84  body=250  c=0/8 ---
//   callees: FUN_007063f4, FUN_0078e3e8, FUN_0078edec, FUN_0078f8e4, FUN_007cedec, FUN_007cee34, GetDMScriptRoot, _PlayersCollection_Count


/* DWS-native: procedure LibActorRequestPoolsByHandle(libactorhandle: Integer) */

void __stdcall LibActorRequestPoolsByHandle(int libactorhandle)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int local_c;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 != 0) {
    puVar1 = GetDMScriptRoot();
    local_c = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
    if (-1 < local_c + -1) {
      iVar6 = 0;
      do {
        puVar1 = GetDMScriptRoot();
        FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
        iVar3 = FUN_0078edec();
        if (-1 < iVar3 + -1) {
          iVar5 = 0;
          do {
            puVar1 = GetDMScriptRoot();
            uVar4 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
            uVar4 = FUN_0078e3e8(uVar4,iVar5);
            FUN_007cee34(uVar4,iVar2);
            iVar5 = iVar5 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        iVar6 = iVar6 + 1;
        local_c = local_c + -1;
      } while (local_c != 0);
    }
    puVar1 = GetDMScriptRoot();
    local_c = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
    if (-1 < local_c + -1) {
      iVar6 = 0;
      do {
        puVar1 = GetDMScriptRoot();
        FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
        iVar3 = FUN_0078edec();
        if (-1 < iVar3 + -1) {
          iVar5 = 0;
          do {
            puVar1 = GetDMScriptRoot();
            uVar4 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
            uVar4 = FUN_0078e3e8(uVar4,iVar5);
            FUN_007cedec(uVar4,iVar2);
            iVar5 = iVar5 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        iVar6 = iVar6 + 1;
        local_c = local_c + -1;
      } while (local_c != 0);
    }
  }
  return;
}


// --- LibActorSaveByHandle  @006b4fdc  body=75  c=0/4 ---
//   callees: FUN_007063f4, GetDMScriptRoot, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure LibActorSaveByHandle(libactorhandle: Integer; filename: String) */

void __stdcall LibActorSaveByHandle(int libactorhandle,char *filename)

{
  undefined *puVar1;
  int *piVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6b4fe7;
  _System_LStrAddRef(filename);
  puStack_c = &LAB_006b5027;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  puVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_007063f4(puVar1,libactorhandle);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0xd4))(piVar2,filename);
  }
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_006b502e;
  puStack_c = (undefined1 *)0x6b5026;
  _System_LStrClr(&filename);
  return;
}


// --- LibActorShaderLODListAddByHandle  @006b5408  body=56  c=0/4 ---
//   callees: FUN_00546b28, FUN_00546b4c, FUN_007063f4, GetDMScriptRoot


/* DWS-native: function LibActorShaderLODListAddByHandle(libactorhandle: Integer): Integer */

int __stdcall LibActorShaderLODListAddByHandle(int libactorhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    FUN_00546b28(*(undefined4 *)(iVar2 + 0x1ac));
    iVar2 = FUN_00546b4c(*(undefined4 *)(iVar2 + 0x1ac));
    iVar2 = iVar2 + -1;
  }
  return iVar2;
}


// --- LibActorShaderLODListCalcMinMaxByHandle  @006b5094  body=35  c=0/3 ---
//   callees: FUN_00546c34, FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure LibActorShaderLODListCalcMinMaxByHandle(libactorhandle: Integer; var min,
   max, minim, maxim: Float) */

void __stdcall
LibActorShaderLODListCalcMinMaxByHandle
          (int libactorhandle,float *min,float max,float minim,float maxim)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 != 0) {
    FUN_00546c34(*(undefined4 *)(iVar2 + 0x1ac));
  }
  return;
}


// --- LibActorShaderLODListClearByHandle  @006b53e4  body=35  c=0/3 ---
//   callees: FUN_00546b10, FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure LibActorShaderLODListClearByHandle(libactorhandle: Integer) */

void __stdcall LibActorShaderLODListClearByHandle(int libactorhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 != 0) {
    FUN_00546b10(*(undefined4 *)(iVar2 + 0x1ac));
  }
  return;
}


// --- SetLibActorDistanceMaxByHandle  @006b50e8  body=32  c=0/3 ---
//   callees: FUN_00565834, FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure SetLibActorDistanceMaxByHandle(libactorhandle: Integer; distmax: Float) */

void __stdcall SetLibActorDistanceMaxByHandle(int libactorhandle,float distmax)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 != 0) {
    FUN_00565834();
  }
  return;
}


// --- SetLibActorDynamicUniformsDataByHandleByIndex  @006b5820  body=194  c=0/5 ---
//   callees: FUN_004a225c, FUN_007063f4, FUN_008590e0, FUN_00859110, GetDMScriptRoot


/* DWS-native: procedure SetLibActorDynamicUniformsDataByHandleByIndex(libactorhandle, dynuniind:
   Integer; ui: Integer; uv0x, uv0y, uv0z, uv0w, uv1x, uv1y, uv1z, uv1w, uv2x, uv2y, uv2z, uv2w,
   uv3x, uv3y, uv3z, uv3w: Float) */

void __stdcall
SetLibActorDynamicUniformsDataByHandleByIndex
          (int libactorhandle,int dynuniind,int ui,float uv0x,float uv0y,float uv0z,float uv0w,
          float uv1x,float uv1y,float uv1z,float uv1w,float uv2x,float uv2y,float uv2z,float uv2w,
          float uv3x,float uv3y,float uv3z,float uv3w)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 local_44 [4];
  undefined1 local_34 [16];
  undefined1 local_24 [16];
  undefined1 local_14 [16];
  
  bVar6 = 0;
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (((iVar2 != 0) && (*(int *)(iVar2 + 0x1b4) != 0)) && (-1 < dynuniind)) {
    iVar3 = FUN_00859110(*(undefined4 *)(iVar2 + 0x1b4));
    if (dynuniind < iVar3) {
      iVar2 = FUN_008590e0(*(undefined4 *)(iVar2 + 0x1b4),dynuniind);
      *(int *)(iVar2 + 4) = ui;
      FUN_004a225c(local_44);
      FUN_004a225c(local_34);
      FUN_004a225c(local_24);
      FUN_004a225c(local_14);
      puVar4 = local_44;
      puVar5 = (undefined4 *)(iVar2 + 8);
      for (iVar3 = 0x10; iVar3 != 0; iVar3 = iVar3 + -1) {
        *puVar5 = *puVar4;
        puVar4 = puVar4 + (uint)bVar6 * -2 + 1;
        puVar5 = puVar5 + (uint)bVar6 * -2 + 1;
      }
    }
  }
  return;
}


// --- SetLibActorImpCoronasDataByHandleByIndex  @006b6048  body=137  c=0/8 ---
//   callees: FUN_00425ddc, FUN_0055e5b4, FUN_0055e5e0, FUN_0055e6ac, FUN_0056554c, FUN_005658f4, FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure SetLibActorImpCoronasDataByHandleByIndex(libactorhandle,
   lodactorcollectionindex, coronasindex: Integer; elevation: Float; samples: Integer) */

void __stdcall
SetLibActorImpCoronasDataByHandleByIndex
          (int libactorhandle,int lodactorcollectionindex,int coronasindex,float elevation,
          int samples)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 extraout_ECX;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if ((iVar2 != 0) && (-1 < lodactorcollectionindex)) {
    iVar3 = FUN_0056554c(iVar2);
    if (lodactorcollectionindex < iVar3) {
      iVar2 = FUN_005658f4(iVar2,lodactorcollectionindex);
      if (((*(char *)(iVar2 + 0x20) != '\0') && (*(int *)(iVar2 + 0x1c) != 0)) &&
         (-1 < coronasindex)) {
        iVar3 = FUN_00425ddc(*(undefined4 *)(*(int *)(iVar2 + 0x1c) + 0x78));
        if (coronasindex < iVar3) {
          FUN_0055e6ac(*(undefined4 *)(*(int *)(iVar2 + 0x1c) + 0x78),coronasindex,extraout_ECX,
                       elevation);
          FUN_0055e5e0();
          uVar4 = FUN_0055e6ac(*(undefined4 *)(*(int *)(iVar2 + 0x1c) + 0x78),coronasindex);
          FUN_0055e5b4(uVar4,samples);
        }
      }
    }
  }
  return;
}


// --- SetLibActorImpDataByHndByInd  @006b5bac  body=829  c=0/18 ---
//   callees: FUN_004e9a9c, FUN_0055e198, FUN_0055e218, FUN_0055e228, FUN_0055f2b0, FUN_0055f2e8, FUN_0055f35c, FUN_0056554c, ... +10 more


/* DWS-native: procedure SetLibActorImpDataByHndByInd(hnd,ind: Integer;
   fr,smpsz,light,ref,comp,magf,minf: Integer; imblend,imalpha,impers,imrot: Boolean;
   smpratbias,smpalpscale, bckr,bckg,bckb,bcka, boffx,boffy,boffz, alptresh, mindist: Float) */

void __stdcall
SetLibActorImpDataByHndByInd
          (int hnd,int ind,int fr,int smpsz,int light,int ref,int comp,int magf,int minf,
          bool imblend,bool imalpha,bool impers,bool imrot,float smpratbias,float smpalpscale,
          float bckr,float bckg,float bckb,float bcka,float boffx,float boffy,float boffz,
          float alptresh,float mindist)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  int iVar7;
  int local_10;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,hnd);
  if ((iVar2 != 0) && (-1 < ind)) {
    iVar3 = FUN_0056554c(iVar2);
    if (ind < iVar3) {
      iVar3 = FUN_005658f4(iVar2,ind);
      if ((*(char *)(iVar3 + 0x20) != '\0') && (*(int *)(iVar3 + 0x1c) != 0)) {
        puVar1 = GetDMScriptRoot();
        local_10 = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
        if (-1 < local_10 + -1) {
          iVar7 = 0;
          do {
            puVar1 = GetDMScriptRoot();
            FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar7);
            iVar4 = FUN_0078edec();
            if (-1 < iVar4 + -1) {
              iVar6 = 0;
              do {
                puVar1 = GetDMScriptRoot();
                uVar5 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar7);
                uVar5 = FUN_0078e3e8(uVar5,iVar6);
                FUN_007cee34(uVar5,iVar2);
                iVar6 = iVar6 + 1;
                iVar4 = iVar4 + -1;
              } while (iVar4 != 0);
            }
            iVar7 = iVar7 + 1;
            local_10 = local_10 + -1;
          } while (local_10 != 0);
        }
        *(int *)(iVar3 + 0x24) = fr;
        FUN_0055f2b0(*(undefined4 *)(iVar3 + 0x1c),smpsz);
        FUN_0055e198(*(undefined4 *)(iVar3 + 0x1c),light & 0xff);
        FUN_0055e218(*(undefined4 *)(iVar3 + 0x1c),ref & 0xff);
        iVar7 = *(int *)(iVar3 + 0x1c);
        *(undefined1 *)(iVar7 + 0x67) = (undefined1)comp;
        *(undefined1 *)(iVar7 + 0x65) = (undefined1)magf;
        *(undefined1 *)(iVar7 + 0x66) = (undefined1)minf;
        if ((imblend) && ((*(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) & 1) == 0)) {
          *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) = *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) | 1;
        }
        else {
          *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) = *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) & 0xfe
          ;
        }
        if ((imalpha) && ((*(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) & 2) == 0)) {
          *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) = *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) | 2;
        }
        else {
          *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) = *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) & 0xfd
          ;
        }
        if ((impers) && ((*(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) & 4) == 0)) {
          *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) = *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) | 4;
        }
        else {
          *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) = *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) & 0xfb
          ;
        }
        if ((imrot) && ((*(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) & 8) == 0)) {
          *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) = *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) | 8;
        }
        else {
          *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) = *(byte *)(*(int *)(iVar3 + 0x1c) + 0x40) & 0xf7
          ;
        }
        FUN_0055f2e8(*(undefined4 *)(iVar3 + 0x1c));
        FUN_0055f35c(*(undefined4 *)(iVar3 + 0x1c));
        FUN_004e9a9c(*(undefined4 *)(*(int *)(iVar3 + 0x1c) + 0x30),0);
        FUN_004e9a9c(*(undefined4 *)(*(int *)(iVar3 + 0x1c) + 0x30),1);
        FUN_004e9a9c(*(undefined4 *)(*(int *)(iVar3 + 0x1c) + 0x30),2);
        FUN_004e9a9c(*(undefined4 *)(*(int *)(iVar3 + 0x1c) + 0x30),3);
        FUN_00890d34(*(undefined4 *)(*(int *)(iVar3 + 0x1c) + 0x34),0);
        FUN_00890d34(*(undefined4 *)(*(int *)(iVar3 + 0x1c) + 0x34),1);
        FUN_00890d34(*(undefined4 *)(*(int *)(iVar3 + 0x1c) + 0x34),2);
        *(float *)(*(int *)(iVar3 + 0x1c) + 0x44) = alptresh;
        FUN_0055e228();
        (**(code **)(**(int **)(iVar3 + 0x1c) + 0x34))(*(int **)(iVar3 + 0x1c),iVar2);
        puVar1 = GetDMScriptRoot();
        local_10 = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
        if (-1 < local_10 + -1) {
          iVar3 = 0;
          do {
            puVar1 = GetDMScriptRoot();
            FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar3);
            iVar7 = FUN_0078edec();
            if (-1 < iVar7 + -1) {
              iVar4 = 0;
              do {
                puVar1 = GetDMScriptRoot();
                uVar5 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar3);
                uVar5 = FUN_0078e3e8(uVar5,iVar4);
                FUN_007cedec(uVar5,iVar2);
                iVar4 = iVar4 + 1;
                iVar7 = iVar7 + -1;
              } while (iVar7 != 0);
            }
            iVar3 = iVar3 + 1;
            local_10 = local_10 + -1;
          } while (local_10 != 0);
        }
      }
    }
  }
  return;
}


// --- SetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex  @006b6324  body=113  c=0/8 ---
//   callees: FUN_00560bd8, FUN_00560c00, FUN_0056233c, FUN_00562434, FUN_0056554c, FUN_005658f4, FUN_007063f4, GetDMScriptRoot


/* DWS-native: procedure SetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex(libactorhandle,
   lodactorcollectionindex, lodindex: Integer; min, max: Float) */

void __stdcall
SetLibActorLODActorCollectionDistanceMinMaxByHandleByIndex
          (int libactorhandle,int lodactorcollectionindex,int lodindex,float min,float max)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if ((iVar2 != 0) && (-1 < lodactorcollectionindex)) {
    iVar3 = FUN_0056554c(iVar2);
    if (lodactorcollectionindex < iVar3) {
      uVar4 = FUN_005658f4(iVar2,lodactorcollectionindex);
      if (-1 < lodindex) {
        iVar2 = FUN_00562434(uVar4);
        if (lodindex < iVar2) {
          FUN_0056233c(uVar4,lodindex,extraout_ECX,min);
          FUN_00560bd8();
          FUN_0056233c(uVar4,lodindex,extraout_ECX_00,max);
          FUN_00560c00();
        }
      }
    }
  }
  return;
}


// --- SetLibActorLODActorCollectionImpostoredByHandleByIndex  @006b5948  body=296  c=0/11 ---
//   callees: FUN_00562988, FUN_0056554c, FUN_005658f4, FUN_007063f4, FUN_0078e3e8, FUN_0078edec, FUN_0078f8e4, FUN_007cedec, ... +3 more


/* DWS-native: procedure SetLibActorLODActorCollectionImpostoredByHandleByIndex(libactorhandle,
   lodactorcollectionindex: Integer; impostored: Boolean) */

void __stdcall
SetLibActorLODActorCollectionImpostoredByHandleByIndex
          (int libactorhandle,int lodactorcollectionindex,bool impostored)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  int local_c;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if ((iVar2 != 0) && (-1 < lodactorcollectionindex)) {
    iVar3 = FUN_0056554c(iVar2);
    if (lodactorcollectionindex < iVar3) {
      puVar1 = GetDMScriptRoot();
      local_c = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
      if (-1 < local_c + -1) {
        iVar3 = 0;
        do {
          puVar1 = GetDMScriptRoot();
          FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar3);
          iVar4 = FUN_0078edec();
          if (-1 < iVar4 + -1) {
            iVar6 = 0;
            do {
              puVar1 = GetDMScriptRoot();
              uVar5 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar3);
              uVar5 = FUN_0078e3e8(uVar5,iVar6);
              FUN_007cee34(uVar5,iVar2);
              iVar6 = iVar6 + 1;
              iVar4 = iVar4 + -1;
            } while (iVar4 != 0);
          }
          iVar3 = iVar3 + 1;
          local_c = local_c + -1;
        } while (local_c != 0);
      }
      uVar5 = FUN_005658f4(iVar2,lodactorcollectionindex);
      FUN_00562988(uVar5,impostored);
      puVar1 = GetDMScriptRoot();
      local_c = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
      if (-1 < local_c + -1) {
        iVar3 = 0;
        do {
          puVar1 = GetDMScriptRoot();
          FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar3);
          iVar4 = FUN_0078edec();
          if (-1 < iVar4 + -1) {
            iVar6 = 0;
            do {
              puVar1 = GetDMScriptRoot();
              uVar5 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar3);
              uVar5 = FUN_0078e3e8(uVar5,iVar6);
              FUN_007cedec(uVar5,iVar2);
              iVar6 = iVar6 + 1;
              iVar4 = iVar4 + -1;
            } while (iVar4 != 0);
          }
          iVar3 = iVar3 + 1;
          local_c = local_c + -1;
        } while (local_c != 0);
      }
    }
  }
  return;
}


// --- SetLibActorMeshPoolDataByHandle  @006b515c  body=307  c=0/11 ---
//   callees: FUN_00565864, FUN_00565894, FUN_005658c4, FUN_007063f4, FUN_0078e3e8, FUN_0078edec, FUN_0078f8e4, FUN_007cedec, ... +3 more


/* DWS-native: procedure SetLibActorMeshPoolDataByHandle(libactorhandle: Integer; pooled: Boolean;
   childpooled: Integer; poolmindist, poolmaxdist, childpoolmaxdist: Float) */

void __stdcall
SetLibActorMeshPoolDataByHandle
          (int libactorhandle,bool pooled,int childpooled,float poolmindist,float poolmaxdist,
          float childpoolmaxdist)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int local_c;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 != 0) {
    puVar1 = GetDMScriptRoot();
    local_c = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
    if (-1 < local_c + -1) {
      iVar6 = 0;
      do {
        puVar1 = GetDMScriptRoot();
        FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
        iVar3 = FUN_0078edec();
        if (-1 < iVar3 + -1) {
          iVar5 = 0;
          do {
            puVar1 = GetDMScriptRoot();
            uVar4 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
            uVar4 = FUN_0078e3e8(uVar4,iVar5);
            FUN_007cee34(uVar4,iVar2);
            iVar5 = iVar5 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        iVar6 = iVar6 + 1;
        local_c = local_c + -1;
      } while (local_c != 0);
    }
    *(bool *)(iVar2 + 0x188) = pooled;
    *(undefined1 *)(iVar2 + 0x189) = (undefined1)childpooled;
    FUN_00565864(iVar2);
    FUN_00565894(iVar2);
    FUN_005658c4(iVar2);
    puVar1 = GetDMScriptRoot();
    local_c = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
    if (-1 < local_c + -1) {
      iVar6 = 0;
      do {
        puVar1 = GetDMScriptRoot();
        FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
        iVar3 = FUN_0078edec();
        if (-1 < iVar3 + -1) {
          iVar5 = 0;
          do {
            puVar1 = GetDMScriptRoot();
            uVar4 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
            uVar4 = FUN_0078e3e8(uVar4,iVar5);
            FUN_007cedec(uVar4,iVar2);
            iVar5 = iVar5 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        iVar6 = iVar6 + 1;
        local_c = local_c + -1;
      } while (local_c != 0);
    }
  }
  return;
}


// --- SetLibActorShaderLODDataByHandleByIndex  @006b54f4  body=424  c=0/16 ---
//   callees: FUN_00546540, FUN_00546568, FUN_00546590, FUN_005465b8, FUN_00546b1c, FUN_00546b4c, FUN_00546c34, FUN_00565834, ... +8 more


/* DWS-native: procedure SetLibActorShaderLODDataByHandleByIndex(libactorhnd, shaderlodlistind:
   Integer; var shaderid, shaderidnobones, shaderidim: Integer; var matdisableinimmode,
   norenderinimmode: Boolean; var mindist, maxdist, mindistim, maxdistim: Float) */

void __stdcall
SetLibActorShaderLODDataByHandleByIndex
          (int libactorhnd,int shaderlodlistind,int *shaderid,int shaderidnobones,int shaderidim,
          bool *matdisableinimmode,bool norenderinimmode,float *mindist,float maxdist,
          float mindistim,float maxdistim)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  undefined3 in_stack_0000001d;
  int local_c;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhnd);
  if ((iVar2 != 0) && (-1 < shaderlodlistind)) {
    iVar3 = FUN_00546b4c(*(undefined4 *)(iVar2 + 0x1ac));
    if (shaderlodlistind < iVar3) {
      puVar1 = GetDMScriptRoot();
      local_c = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
      if (-1 < local_c + -1) {
        iVar3 = 0;
        do {
          puVar1 = GetDMScriptRoot();
          FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar3);
          iVar4 = FUN_0078edec();
          if (-1 < iVar4 + -1) {
            iVar6 = 0;
            do {
              puVar1 = GetDMScriptRoot();
              uVar5 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar3);
              uVar5 = FUN_0078e3e8(uVar5,iVar6);
              FUN_007cee34(uVar5,iVar2);
              iVar6 = iVar6 + 1;
              iVar4 = iVar4 + -1;
            } while (iVar4 != 0);
          }
          iVar3 = iVar3 + 1;
          local_c = local_c + -1;
        } while (local_c != 0);
      }
      iVar3 = FUN_00546b1c(*(undefined4 *)(iVar2 + 0x1ac),shaderlodlistind);
      *(int *)(iVar3 + 4) = *shaderid;
      *(undefined4 *)(iVar3 + 8) = *(undefined4 *)shaderidnobones;
      *(undefined4 *)(iVar3 + 0xc) = *(undefined4 *)shaderidim;
      *(bool *)(iVar3 + 0x10) = *matdisableinimmode;
      *(undefined1 *)(iVar3 + 0x11) = *_norenderinimmode;
      FUN_00546540(iVar3);
      FUN_00546568(iVar3);
      FUN_00546590(iVar3);
      FUN_005465b8(iVar3);
      FUN_00546c34(*(undefined4 *)(iVar2 + 0x1ac));
      FUN_00565834(iVar2);
      puVar1 = GetDMScriptRoot();
      local_c = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
      if (-1 < local_c + -1) {
        iVar3 = 0;
        do {
          puVar1 = GetDMScriptRoot();
          FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar3);
          iVar4 = FUN_0078edec();
          if (-1 < iVar4 + -1) {
            iVar6 = 0;
            do {
              puVar1 = GetDMScriptRoot();
              uVar5 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar3);
              uVar5 = FUN_0078e3e8(uVar5,iVar6);
              FUN_007cedec(uVar5,iVar2);
              iVar6 = iVar6 + 1;
              iVar4 = iVar4 + -1;
            } while (iVar4 != 0);
          }
          iVar3 = iVar3 + 1;
          local_c = local_c + -1;
        } while (local_c != 0);
      }
    }
  }
  return;
}


// --- SetLibActorShaderLODListDataByHandle  @006b52cc  body=279  c=0/9 ---
//   callees: FUN_005469b4, FUN_007063f4, FUN_0078e3e8, FUN_0078edec, FUN_0078f8e4, FUN_007cedec, FUN_007cee34, GetDMScriptRoot, ... +1 more


/* DWS-native: procedure SetLibActorShaderLODListDataByHandle(libactorhandle: Integer; enabled:
   Boolean; childpooled: Integer; childpoolmax: Float) */

void __stdcall
SetLibActorShaderLODListDataByHandle
          (int libactorhandle,bool enabled,int childpooled,float childpoolmax)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int local_c;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063f4(puVar1,libactorhandle);
  if (iVar2 != 0) {
    puVar1 = GetDMScriptRoot();
    local_c = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
    if (-1 < local_c + -1) {
      iVar6 = 0;
      do {
        puVar1 = GetDMScriptRoot();
        FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
        iVar3 = FUN_0078edec();
        if (-1 < iVar3 + -1) {
          iVar5 = 0;
          do {
            puVar1 = GetDMScriptRoot();
            uVar4 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
            uVar4 = FUN_0078e3e8(uVar4,iVar5);
            FUN_007cee34(uVar4,iVar2);
            iVar5 = iVar5 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        iVar6 = iVar6 + 1;
        local_c = local_c + -1;
      } while (local_c != 0);
    }
    iVar6 = *(int *)(iVar2 + 0x1ac);
    *(bool *)(iVar6 + 0x28) = enabled;
    *(undefined1 *)(iVar6 + 0x29) = (undefined1)childpooled;
    FUN_005469b4();
    puVar1 = GetDMScriptRoot();
    local_c = _PlayersCollection_Count(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
    if (-1 < local_c + -1) {
      iVar6 = 0;
      do {
        puVar1 = GetDMScriptRoot();
        FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
        iVar3 = FUN_0078edec();
        if (-1 < iVar3 + -1) {
          iVar5 = 0;
          do {
            puVar1 = GetDMScriptRoot();
            uVar4 = FUN_0078f8e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),iVar6);
            uVar4 = FUN_0078e3e8(uVar4,iVar5);
            FUN_007cedec(uVar4,iVar2);
            iVar5 = iVar5 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        iVar6 = iVar6 + 1;
        local_c = local_c + -1;
      } while (local_c != 0);
    }
  }
  return;
}


