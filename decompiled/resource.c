// =============================================================== //
// Bucket: resource
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   GetResourceExtDDSBuffEnable                                  @ 006b86f8  body=6, c=0/1
//   GetResourceExtOSMFileEnable                                  @ 006b8710  body=6, c=0/1
//   GetResourceLODActorLibraryCount                              @ 006b4968  body=23, c=0/2
//   GetResourceLODActorLibraryLibActorHandleByIndex              @ 006b49c0  body=43, c=0/2
//   GetResourceLODActorLibraryLibActorNameByIndex                @ 006b4980  body=63, c=0/4
//   GetResourceTexturesLODBias                                   @ 006b4a00  body=223, c=0/12
//   ResourceLODActorLibraryDestroyImposterHandles                @ 006b4950  body=23, c=0/2
//   ResourceLODActorLibraryFullReload                            @ 006b4804  body=330, c=0/12
//   ResourceLODActorLibraryFullRequestPools                      @ 006b477c  body=136, c=0/7
//   ResourceTexturesReload                                       @ 006b49ec  body=19, c=0/2
//   SetResourceExtDDSBuffEnable                                  @ 006b8700  body=15, c=0/1
//   SetResourceExtOSMFileEnable                                  @ 006b8718  body=15, c=0/1
//   SetResourceTexturesLODBias                                   @ 006b4aec  body=233, c=0/14
//
// =============================================================== //

// --- GetResourceExtDDSBuffEnable  @006b86f8  body=6  c=0/1 ---
//   callees: FUN_0088d8f8


/* DWS-native: function GetResourceExtDDSBuffEnable: Boolean */

bool __stdcall GetResourceExtDDSBuffEnable(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_0088d8f8();
  return bVar1;
}


// --- GetResourceExtOSMFileEnable  @006b8710  body=6  c=0/1 ---
//   callees: FUN_00553a60


/* DWS-native: function GetResourceExtOSMFileEnable: Boolean */

bool __stdcall GetResourceExtOSMFileEnable(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_00553a60();
  return bVar1;
}


// --- GetResourceLODActorLibraryCount  @006b4968  body=23  c=0/2 ---
//   callees: GetDMScriptRoot, _Collection_Count


/* DWS-native: function GetResourceLODActorLibraryCount: Integer */

int __stdcall GetResourceLODActorLibraryCount(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = _Collection_Count(*(TCollection_Internal **)
                             (*(int *)&pDVar1->submanager->field_0x50 + 0xa0));
  return iVar2;
}


// --- GetResourceLODActorLibraryLibActorHandleByIndex  @006b49c0  body=43  c=0/2 ---
//   callees: FUN_00567e34, GetDMScriptRoot


/* DWS-native: function GetResourceLODActorLibraryLibActorHandleByIndex(index: integer): Integer */

int __stdcall GetResourceLODActorLibraryLibActorHandleByIndex(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00567e34(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0xa0),index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xc);
  }
  return iVar2;
}


// --- GetResourceLODActorLibraryLibActorNameByIndex  @006b4980  body=63  c=0/4 ---
//   callees: FUN_00567b8c, FUN_00567e34, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetResourceLODActorLibraryLibActorNameByIndex(index: integer): String */

char * __stdcall GetResourceLODActorLibraryLibActorNameByIndex(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00567e34(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0xa0),
                       in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = _System_LStrClr((char **)index);
  }
  else {
    pcVar3 = (char *)FUN_00567b8c(iVar2,index);
  }
  return pcVar3;
}


// --- GetResourceTexturesLODBias  @006b4a00  body=223  c=0/12 ---
//   callees: FUN_004ebdd0, FUN_004ebdfc, FUN_004ebe48, FUN_004ebe94, FUN_004ebeec, FUN_004ef158, FUN_007ccf9c, FUN_00871580, ... +4 more


/* DWS-native: procedure GetResourceTexturesLODBias(matname, matlib: String; gohnd: Integer; var
   enabled: Boolean; var min, max: Float; var baselevel, maxlevel: Integer) */

void __stdcall
GetResourceTexturesLODBias
          (char *matname,char *matlib,int gohnd,bool *enabled,float *min,float max,int *baselevel,
          int maxlevel)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  undefined4 *in_FS_OFFSET;
  float10 in_ST0;
  float10 in_ST1;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  iVar4 = gohnd;
  puStack_c = (undefined1 *)0x6b4a0f;
  _System_LStrAddRef(matname);
  puStack_c = (undefined1 *)0x6b4a17;
  _System_LStrAddRef(matlib);
  puStack_10 = &LAB_006b4adf;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  if (iVar4 == 0) {
    pTVar3 = (TGameObject *)0x0;
    puStack_c = &stack0xfffffffc;
  }
  else {
    puStack_c = &stack0xfffffffc;
    pDVar2 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,iVar4);
  }
  if (pTVar3 == (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    iVar4 = FUN_00871580(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x98),matname,
                         matlib);
  }
  else {
    iVar4 = FUN_007ccf9c();
  }
  if (iVar4 != 0) {
    FUN_004ef158(*(undefined4 *)(iVar4 + 0x18));
    bVar1 = (bool)FUN_004ebdd0();
    *enabled = bVar1;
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
    uVar6 = FUN_004ebe48();
    *(undefined4 *)maxlevel = uVar6;
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b4ae6;
  puStack_10 = (undefined1 *)0x6b4ade;
  _System_LStrArrayClr(&matname,2);
  return;
}


// --- ResourceLODActorLibraryDestroyImposterHandles  @006b4950  body=23  c=0/2 ---
//   callees: FUN_005682ec, GetDMScriptRoot


/* DWS-native: procedure ResourceLODActorLibraryDestroyImposterHandles */

void __stdcall ResourceLODActorLibraryDestroyImposterHandles(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005682ec(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0xa0));
  return;
}


// --- ResourceLODActorLibraryFullReload  @006b4804  body=330  c=0/12 ---
//   callees: FUN_00567ab4, FUN_00567db0, FUN_00567e0c, FUN_00567e34, FUN_0078e3e8, FUN_0078edec, FUN_0078f8e4, FUN_007ced7c, ... +4 more


/* DWS-native: procedure ResourceLODActorLibraryFullReload */

void __stdcall ResourceLODActorLibraryFullReload(void)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  int iVar7;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = _PlayersCollection_Count(pDVar2->submanager->players_collection);
  if (-1 < iVar3 + -1) {
    iVar7 = 0;
    do {
      pDVar2 = GetDMScriptRoot();
      FUN_0078f8e4(pDVar2->submanager->players_collection,iVar7);
      iVar4 = FUN_0078edec();
      if (-1 < iVar4 + -1) {
        iVar6 = 0;
        do {
          pDVar2 = GetDMScriptRoot();
          uVar5 = FUN_0078f8e4(pDVar2->submanager->players_collection,iVar7);
          FUN_0078e3e8(uVar5,iVar6);
          FUN_007cedb4();
          iVar6 = iVar6 + 1;
          iVar4 = iVar4 + -1;
        } while (iVar4 != 0);
      }
      iVar7 = iVar7 + 1;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
  }
  pDVar2 = GetDMScriptRoot();
  iVar3 = _Collection_Count(*(TCollection_Internal **)
                             (*(int *)&pDVar2->submanager->field_0x50 + 0xa0));
  if (-1 < iVar3 + -1) {
    iVar7 = 0;
    do {
      pDVar2 = GetDMScriptRoot();
      FUN_00567e34(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0xa0),iVar7);
      cVar1 = FUN_00567ab4();
      if (cVar1 != '\0') {
        pDVar2 = GetDMScriptRoot();
        FUN_00567e34(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0xa0),iVar7);
        FUN_00567e0c();
        pDVar2 = GetDMScriptRoot();
        FUN_00567e34(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0xa0),iVar7);
        FUN_00567db0();
      }
      iVar7 = iVar7 + 1;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
  }
  pDVar2 = GetDMScriptRoot();
  iVar3 = _PlayersCollection_Count(pDVar2->submanager->players_collection);
  if (-1 < iVar3 + -1) {
    iVar7 = 0;
    do {
      pDVar2 = GetDMScriptRoot();
      FUN_0078f8e4(pDVar2->submanager->players_collection,iVar7);
      iVar4 = FUN_0078edec();
      if (-1 < iVar4 + -1) {
        iVar6 = 0;
        do {
          pDVar2 = GetDMScriptRoot();
          uVar5 = FUN_0078f8e4(pDVar2->submanager->players_collection,iVar7);
          FUN_0078e3e8(uVar5,iVar6);
          FUN_007ced7c();
          iVar6 = iVar6 + 1;
          iVar4 = iVar4 + -1;
        } while (iVar4 != 0);
      }
      iVar7 = iVar7 + 1;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
  }
  return;
}


// --- ResourceLODActorLibraryFullRequestPools  @006b477c  body=136  c=0/7 ---
//   callees: FUN_0078e3e8, FUN_0078edec, FUN_0078f8e4, FUN_007ced7c, FUN_007cedb4, GetDMScriptRoot, _PlayersCollection_Count


/* DWS-native: procedure ResourceLODActorLibraryFullRequestPools */

void __stdcall ResourceLODActorLibraryFullRequestPools(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = _PlayersCollection_Count(pDVar1->submanager->players_collection);
  if (-1 < iVar2 + -1) {
    iVar6 = 0;
    do {
      pDVar1 = GetDMScriptRoot();
      FUN_0078f8e4(pDVar1->submanager->players_collection,iVar6);
      iVar3 = FUN_0078edec();
      if (-1 < iVar3 + -1) {
        iVar5 = 0;
        do {
          pDVar1 = GetDMScriptRoot();
          uVar4 = FUN_0078f8e4(pDVar1->submanager->players_collection,iVar6);
          FUN_0078e3e8(uVar4,iVar5);
          FUN_007cedb4();
          pDVar1 = GetDMScriptRoot();
          uVar4 = FUN_0078f8e4(pDVar1->submanager->players_collection,iVar6);
          FUN_0078e3e8(uVar4,iVar5);
          FUN_007ced7c();
          iVar5 = iVar5 + 1;
          iVar3 = iVar3 + -1;
        } while (iVar3 != 0);
      }
      iVar6 = iVar6 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  return;
}


// --- ResourceTexturesReload  @006b49ec  body=19  c=0/2 ---
//   callees: FUN_00754088, GetDMScriptRoot


/* DWS-native: procedure ResourceTexturesReload */

void __stdcall ResourceTexturesReload(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00754088(*(undefined4 *)&pDVar1->submanager->field_0x50,1);
  return;
}


// --- SetResourceExtDDSBuffEnable  @006b8700  body=15  c=0/1 ---
//   callees: FUN_0088d900


/* DWS-native: procedure SetResourceExtDDSBuffEnable(const val: Boolean) */

void __stdcall SetResourceExtDDSBuffEnable(bool val)

{
  FUN_0088d900(val);
  return;
}


// --- SetResourceExtOSMFileEnable  @006b8718  body=15  c=0/1 ---
//   callees: FUN_00553a68


/* DWS-native: procedure SetResourceExtOSMFileEnable(const val: Boolean) */

void __stdcall SetResourceExtOSMFileEnable(bool val)

{
  FUN_00553a68(val);
  return;
}


// --- SetResourceTexturesLODBias  @006b4aec  body=233  c=0/14 ---
//   callees: FUN_004ebd78, FUN_004ebdd8, FUN_004ebe24, FUN_004ebe70, FUN_004ebec8, FUN_004ed22c, FUN_004ef158, FUN_004f08f8, ... +6 more


/* DWS-native: procedure SetResourceTexturesLODBias(matname, matlib: String; gohnd: Integer;
   enabled: Boolean; min, max: Float; baselevel, maxlevel: Integer) */

void __stdcall
SetResourceTexturesLODBias
          (char *matname,char *matlib,int gohnd,bool enabled,float min,float max,int baselevel,
          int maxlevel)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  iVar3 = gohnd;
  puStack_c = (undefined1 *)0x6b4afb;
  _System_LStrAddRef(matname);
  puStack_c = (undefined1 *)0x6b4b03;
  _System_LStrAddRef(matlib);
  puStack_10 = &LAB_006b4bd5;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  if (iVar3 == 0) {
    pTVar2 = (TGameObject *)0x0;
    puStack_c = &stack0xfffffffc;
  }
  else {
    puStack_c = &stack0xfffffffc;
    pDVar1 = GetDMScriptRoot();
    pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,iVar3);
  }
  if (pTVar2 == (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    iVar3 = FUN_00871580(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x98),matname,
                         matlib);
  }
  else {
    iVar3 = FUN_007ccf9c();
  }
  if (iVar3 != 0) {
    uVar4 = FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
    FUN_004ebd78(uVar4,enabled);
    FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
    FUN_004ebe70();
    FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
    FUN_004ebec8();
    uVar4 = FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
    FUN_004ebdd8(uVar4,baselevel);
    uVar4 = FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
    FUN_004ebe24(uVar4,maxlevel);
    FUN_004ef158(*(undefined4 *)(iVar3 + 0x18));
    FUN_004ed22c();
    FUN_004f08f8(iVar3,0);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b4bdc;
  puStack_10 = (undefined1 *)0x6b4bd4;
  _System_LStrArrayClr(&matname,2);
  return;
}


