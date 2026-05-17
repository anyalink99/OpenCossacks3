// =============================================================== //
// Bucket: resource
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   GetResourceExtDDSBuffEnable                                  @ 006b86f8  body=6, callers=0
//   GetResourceExtOSMFileEnable                                  @ 006b8710  body=6, callers=0
//   GetResourceLODActorLibraryCount                              @ 006b4968  body=23, callers=0
//   GetResourceLODActorLibraryLibActorHandleByIndex              @ 006b49c0  body=43, callers=0
//   GetResourceLODActorLibraryLibActorNameByIndex                @ 006b4980  body=63, callers=0
//   GetResourceTexturesLODBias                                   @ 006b4a00  body=223, callers=0
//   ResourceLODActorLibraryDestroyImposterHandles                @ 006b4950  body=23, callers=0
//   ResourceLODActorLibraryFullReload                            @ 006b4804  body=330, callers=0
//   ResourceLODActorLibraryFullRequestPools                      @ 006b477c  body=136, callers=0
//   ResourceTexturesReload                                       @ 006b49ec  body=19, callers=0
//   SetResourceExtDDSBuffEnable                                  @ 006b8700  body=15, callers=0
//   SetResourceExtOSMFileEnable                                  @ 006b8718  body=15, callers=0
//   SetResourceTexturesLODBias                                   @ 006b4aec  body=233, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006b86f8
// name:      GetResourceExtDDSBuffEnable
// signature: DWS-native: function GetResourceExtDDSBuffEnable: Boolean
// body_size: 6
// callers (0): (none)
// callees (1): FUN_0088d8f8
// ====================================================================== //


/* DWS-native: function GetResourceExtDDSBuffEnable: Boolean */

bool __stdcall GetResourceExtDDSBuffEnable(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_0088d8f8();
  return bVar1;
}


// ====================================================================== //
// addr:      006b8710
// name:      GetResourceExtOSMFileEnable
// signature: DWS-native: function GetResourceExtOSMFileEnable: Boolean
// body_size: 6
// callers (0): (none)
// callees (1): FUN_00553a60
// ====================================================================== //


/* DWS-native: function GetResourceExtOSMFileEnable: Boolean */

bool __stdcall GetResourceExtOSMFileEnable(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_00553a60();
  return bVar1;
}


// ====================================================================== //
// addr:      006b4968
// name:      GetResourceLODActorLibraryCount
// signature: DWS-native: function GetResourceLODActorLibraryCount: Integer
// body_size: 23
// callers (0): (none)
// callees (2): FUN_00425ddc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetResourceLODActorLibraryCount: Integer */

int __stdcall GetResourceLODActorLibraryCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0xa0));
  return iVar1;
}


// ====================================================================== //
// addr:      006b49c0
// name:      GetResourceLODActorLibraryLibActorHandleByIndex
// signature: DWS-native: function GetResourceLODActorLibraryLibActorHandleByIndex(index: integer): Integer
// body_size: 43
// callers (0): (none)
// callees (2): FUN_00567e34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetResourceLODActorLibraryLibActorHandleByIndex(index: integer): Integer */

int __stdcall GetResourceLODActorLibraryLibActorHandleByIndex(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00567e34(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0xa0),index);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(iVar1 + 0xc);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006b4980
// name:      GetResourceLODActorLibraryLibActorNameByIndex
// signature: DWS-native: function GetResourceLODActorLibraryLibActorNameByIndex(index: integer): String
// body_size: 63
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00567b8c, FUN_00567e34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetResourceLODActorLibraryLibActorNameByIndex(index: integer): String */

char * __stdcall GetResourceLODActorLibraryLibActorNameByIndex(int index)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00567e34(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0xa0),
                       in_stack_00000008);
  if (iVar1 == 0) {
    pcVar2 = (char *)FUN_00405400(index);
  }
  else {
    pcVar2 = (char *)FUN_00567b8c(iVar1,index);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006b4a00
// name:      GetResourceTexturesLODBias
// signature: DWS-native: procedure GetResourceTexturesLODBias(matname, matlib: String; gohnd: Integer; var enabled: Boolean; var min, max: Float; var baselevel, maxlevel: Integer)
// body_size: 223
// callers (0): (none)
// callees (12): FUN_00405424, FUN_004058b0, FUN_004ebdd0, FUN_004ebdfc, FUN_004ebe48, FUN_004ebe94, FUN_004ebeec, FUN_004ef158, ... +4 more
// ====================================================================== //


/* DWS-native: procedure GetResourceTexturesLODBias(matname, matlib: String; gohnd: Integer; var
   enabled: Boolean; var min, max: Float; var baselevel, maxlevel: Integer) */

void __stdcall
GetResourceTexturesLODBias
          (char *matname,char *matlib,int gohnd,bool *enabled,float *min,float max,int *baselevel,
          int maxlevel)

{
  undefined1 *puVar1;
  bool bVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  undefined4 *in_FS_OFFSET;
  float10 in_ST0;
  float10 in_ST1;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  iVar4 = gohnd;
  puStack_c = (undefined1 *)0x6b4a0f;
  FUN_004058b0(matname);
  puStack_c = (undefined1 *)0x6b4a17;
  FUN_004058b0(matlib);
  puStack_10 = &LAB_006b4adf;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  if (iVar4 == 0) {
    iVar4 = 0;
    puStack_c = &stack0xfffffffc;
  }
  else {
    puStack_c = &stack0xfffffffc;
    uVar3 = GetDMScriptRoot();
    iVar4 = FUN_00706090(uVar3,iVar4);
  }
  if (iVar4 == 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_00871580(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x98),matname,
                         matlib);
  }
  else {
    iVar4 = FUN_007ccf9c();
  }
  if (iVar4 != 0) {
    FUN_004ef158(*(undefined4 *)(iVar4 + 0x18));
    bVar2 = (bool)FUN_004ebdd0();
    *enabled = bVar2;
    FUN_004ef158(*(undefined4 *)(iVar4 + 0x18));
    FUN_004ebe94();
    *min = (float)in_ST0;
    FUN_004ef158(*(undefined4 *)(iVar4 + 0x18));
    FUN_004ebeec();
    *(float *)max = (float)in_ST1;
    FUN_004ef158(*(undefined4 *)(iVar4 + 0x18));
    iVar5 = FUN_004ebdfc();
    *baselevel = iVar5;
    FUN_004ef158(*(undefined4 *)(iVar4 + 0x18));
    uVar3 = FUN_004ebe48();
    *(undefined4 *)maxlevel = uVar3;
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b4ae6;
  puStack_10 = (undefined1 *)0x6b4ade;
  FUN_00405424(&matname,2,puVar1);
  return;
}


// ====================================================================== //
// addr:      006b4950
// name:      ResourceLODActorLibraryDestroyImposterHandles
// signature: DWS-native: procedure ResourceLODActorLibraryDestroyImposterHandles
// body_size: 23
// callers (0): (none)
// callees (2): FUN_005682ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ResourceLODActorLibraryDestroyImposterHandles */

void __stdcall ResourceLODActorLibraryDestroyImposterHandles(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005682ec(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0xa0));
  return;
}


// ====================================================================== //
// addr:      006b4804
// name:      ResourceLODActorLibraryFullReload
// signature: DWS-native: procedure ResourceLODActorLibraryFullReload
// body_size: 330
// callers (0): (none)
// callees (12): FUN_00425ddc, FUN_00567ab4, FUN_00567db0, FUN_00567e0c, FUN_00567e34, FUN_0078e3e8, FUN_0078edec, FUN_0078f8e4, ... +4 more
// ====================================================================== //


/* DWS-native: procedure ResourceLODActorLibraryFullReload */

void __stdcall ResourceLODActorLibraryFullReload(void)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  int iVar7;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0078fff4(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x60));
  if (-1 < iVar2 + -1) {
    iVar7 = 0;
    do {
      iVar3 = GetDMScriptRoot();
      FUN_0078f8e4(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x60),iVar7);
      iVar3 = FUN_0078edec();
      if (-1 < iVar3 + -1) {
        iVar6 = 0;
        do {
          iVar4 = GetDMScriptRoot();
          uVar5 = FUN_0078f8e4(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x60),iVar7);
          FUN_0078e3e8(uVar5,iVar6);
          FUN_007cedb4();
          iVar6 = iVar6 + 1;
          iVar3 = iVar3 + -1;
        } while (iVar3 != 0);
      }
      iVar7 = iVar7 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0xa0));
  if (-1 < iVar2 + -1) {
    iVar7 = 0;
    do {
      iVar3 = GetDMScriptRoot();
      FUN_00567e34(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0xa0),iVar7);
      cVar1 = FUN_00567ab4();
      if (cVar1 != '\0') {
        iVar3 = GetDMScriptRoot();
        FUN_00567e34(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0xa0),iVar7);
        FUN_00567e0c();
        iVar3 = GetDMScriptRoot();
        FUN_00567e34(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0xa0),iVar7);
        FUN_00567db0();
      }
      iVar7 = iVar7 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0078fff4(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x60));
  if (-1 < iVar2 + -1) {
    iVar7 = 0;
    do {
      iVar3 = GetDMScriptRoot();
      FUN_0078f8e4(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x60),iVar7);
      iVar3 = FUN_0078edec();
      if (-1 < iVar3 + -1) {
        iVar6 = 0;
        do {
          iVar4 = GetDMScriptRoot();
          uVar5 = FUN_0078f8e4(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x60),iVar7);
          FUN_0078e3e8(uVar5,iVar6);
          FUN_007ced7c();
          iVar6 = iVar6 + 1;
          iVar3 = iVar3 + -1;
        } while (iVar3 != 0);
      }
      iVar7 = iVar7 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  return;
}


// ====================================================================== //
// addr:      006b477c
// name:      ResourceLODActorLibraryFullRequestPools
// signature: DWS-native: procedure ResourceLODActorLibraryFullRequestPools
// body_size: 136
// callers (0): (none)
// callees (7): FUN_0078e3e8, FUN_0078edec, FUN_0078f8e4, FUN_0078fff4, FUN_007ced7c, FUN_007cedb4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ResourceLODActorLibraryFullRequestPools */

void __stdcall ResourceLODActorLibraryFullRequestPools(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0078fff4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x60));
  if (-1 < iVar1 + -1) {
    iVar6 = 0;
    do {
      iVar2 = GetDMScriptRoot();
      FUN_0078f8e4(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x60),iVar6);
      iVar2 = FUN_0078edec();
      if (-1 < iVar2 + -1) {
        iVar5 = 0;
        do {
          iVar3 = GetDMScriptRoot();
          uVar4 = FUN_0078f8e4(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x60),iVar6);
          FUN_0078e3e8(uVar4,iVar5);
          FUN_007cedb4();
          iVar3 = GetDMScriptRoot();
          uVar4 = FUN_0078f8e4(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x60),iVar6);
          FUN_0078e3e8(uVar4,iVar5);
          FUN_007ced7c();
          iVar5 = iVar5 + 1;
          iVar2 = iVar2 + -1;
        } while (iVar2 != 0);
      }
      iVar6 = iVar6 + 1;
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  return;
}


// ====================================================================== //
// addr:      006b49ec
// name:      ResourceTexturesReload
// signature: DWS-native: procedure ResourceTexturesReload
// body_size: 19
// callers (0): (none)
// callees (2): FUN_00754088, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ResourceTexturesReload */

void __stdcall ResourceTexturesReload(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00754088(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x50),1);
  return;
}


// ====================================================================== //
// addr:      006b8700
// name:      SetResourceExtDDSBuffEnable
// signature: DWS-native: procedure SetResourceExtDDSBuffEnable(const val: Boolean)
// body_size: 15
// callers (0): (none)
// callees (1): FUN_0088d900
// ====================================================================== //


/* DWS-native: procedure SetResourceExtDDSBuffEnable(const val: Boolean) */

void __stdcall SetResourceExtDDSBuffEnable(bool val)

{
  FUN_0088d900(val);
  return;
}


// ====================================================================== //
// addr:      006b8718
// name:      SetResourceExtOSMFileEnable
// signature: DWS-native: procedure SetResourceExtOSMFileEnable(const val: Boolean)
// body_size: 15
// callers (0): (none)
// callees (1): FUN_00553a68
// ====================================================================== //


/* DWS-native: procedure SetResourceExtOSMFileEnable(const val: Boolean) */

void __stdcall SetResourceExtOSMFileEnable(bool val)

{
  FUN_00553a68(val);
  return;
}


// ====================================================================== //
// addr:      006b4aec
// name:      SetResourceTexturesLODBias
// signature: DWS-native: procedure SetResourceTexturesLODBias(matname, matlib: String; gohnd: Integer; enabled: Boolean; min, max: Float; baselevel, maxlevel: Integer)
// body_size: 233
// callers (0): (none)
// callees (14): FUN_00405424, FUN_004058b0, FUN_004ebd78, FUN_004ebdd8, FUN_004ebe24, FUN_004ebe70, FUN_004ebec8, FUN_004ed22c, ... +6 more
// ====================================================================== //


/* DWS-native: procedure SetResourceTexturesLODBias(matname, matlib: String; gohnd: Integer;
   enabled: Boolean; min, max: Float; baselevel, maxlevel: Integer) */

void __stdcall
SetResourceTexturesLODBias
          (char *matname,char *matlib,int gohnd,bool enabled,float min,float max,int baselevel,
          int maxlevel)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  iVar3 = gohnd;
  puStack_c = (undefined1 *)0x6b4afb;
  FUN_004058b0(matname);
  puStack_c = (undefined1 *)0x6b4b03;
  FUN_004058b0(matlib);
  puStack_10 = &LAB_006b4bd5;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  if (iVar3 == 0) {
    iVar3 = 0;
    puStack_c = &stack0xfffffffc;
  }
  else {
    puStack_c = &stack0xfffffffc;
    uVar2 = GetDMScriptRoot();
    iVar3 = FUN_00706090(uVar2,iVar3);
  }
  if (iVar3 == 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00871580(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x98),matname,
                         matlib);
  }
  else {
    iVar3 = FUN_007ccf9c();
  }
  if (iVar3 != 0) {
    uVar2 = FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
    FUN_004ebd78(uVar2,enabled);
    FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
    FUN_004ebe70();
    FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
    FUN_004ebec8();
    uVar2 = FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
    FUN_004ebdd8(uVar2,baselevel);
    uVar2 = FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
    FUN_004ebe24(uVar2,maxlevel);
    FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
    FUN_004ed22c();
    FUN_004f08f8(iVar3,0);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b4bdc;
  puStack_10 = (undefined1 *)0x6b4bd4;
  FUN_00405424(&matname,2,puVar1);
  return;
}


