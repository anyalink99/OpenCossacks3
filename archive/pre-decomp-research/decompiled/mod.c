// =============================================================== //
// Bucket: mod
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   ModLibGetFileExist                                           @ 006b8bf8  body=41, c=0/2
//   ModLibraryGetCount                                           @ 006b8a84  body=16, c=0/1
//   ModLibraryGetCountOfFiles                                    @ 006b8a58  body=14, c=0/0
//   ModLibraryGetDatFile                                         @ 006b8a38  body=29, c=0/1
//   ModLibraryGetData                                            @ 006b8a94  body=340, c=0/8
//   ModLibraryGetFileExists                                      @ 006b8a68  body=25, c=0/1
//   ModLibraryGetIniFile                                         @ 006b89f8  body=29, c=0/1
//   ModLibraryGetParser                                          @ 006b89dc  body=28, c=0/1
//   ModLibraryGetRootDir                                         @ 006b8a18  body=29, c=0/1
//
// =============================================================== //

// --- ModLibGetFileExist  @006b8bf8  body=41  c=0/2 ---
//   callees: FUN_00892a9c, FUN_008933a4


/* DWS-native: function ModLibGetFileExist(libind: integer; const f: string): boolean */

bool __stdcall ModLibGetFileExist(int libind,char *f)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = FUN_008933a4(*(undefined4 *)(*(int *)PTR_DAT_008fc160 + 0x34),libind);
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_00892a9c(iVar2,f);
  }
  return (bool)uVar1;
}


// --- ModLibraryGetCount  @006b8a84  body=16  c=0/1 ---
//   callees: FUN_0089339c


/* DWS-native: function ModLibraryGetCount: integer */

int __stdcall ModLibraryGetCount(void)

{
  int iVar1;
  
  iVar1 = FUN_0089339c(*(undefined4 *)(*(int *)PTR_DAT_008fc160 + 0x34));
  return iVar1;
}


// --- ModLibraryGetCountOfFiles  @006b8a58  body=14  c=0/0 ---


/* DWS-native: function ModLibraryGetCountOfFiles: integer */

int __stdcall ModLibraryGetCountOfFiles(void)

{
  return *(int *)(*(int *)(*(int *)PTR_DAT_008fc160 + 0x34) + 0x14);
}


// --- ModLibraryGetDatFile  @006b8a38  body=29  c=0/1 ---
//   callees: _System_LStrAsg


/* DWS-native: function ModLibraryGetDatFile: string */

char * __stdcall ModLibraryGetDatFile(void)

{
  char **in_stack_00000004;
  
  _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(*(int *)PTR_DAT_008fc160 + 0x34) + 0x20));
  return (char *)in_stack_00000004;
}


// --- ModLibraryGetData  @006b8a94  body=340  c=0/8 ---
//   callees: FUN_0040c928, FUN_004266cc, FUN_00892900, FUN_00892978, FUN_00893154, FUN_008933a4, _System_LStrArrayClr, _System_LStrAsg


/* DWS-native: procedure ModLibraryGetData(libind: integer; var tag, dir, last, tit, ownid, desc,
   tags, url, note: string; var numf, vis: integer; var dis, acc, ban, root: boolean) */

void __stdcall
ModLibraryGetData(int libind,char **tag,char *dir,char *last,char *tit,char *ownid,char *desc,
                 char *tags,char *url,char *note,int *numf,int vis,bool *dis,bool acc,bool ban,
                 bool root)

{
  undefined1 uVar1;
  int iVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined3 in_stack_00000039;
  undefined3 in_stack_0000003d;
  undefined3 in_stack_00000041;
  undefined4 uStack_38;
  undefined1 *puStack_34;
  undefined1 *puStack_30;
  char *local_24;
  char *local_20;
  char *local_1c;
  char *local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_30 = &stack0xfffffffc;
  local_24 = (char *)0x0;
  local_20 = (char *)0x0;
  local_1c = (char *)0x0;
  local_18 = (char *)0x0;
  puStack_34 = &LAB_006b8be8;
  uStack_38 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_38;
  iVar2 = FUN_008933a4(*(undefined4 *)(*(int *)PTR_DAT_008fc160 + 0x34),libind);
  if (iVar2 != 0) {
    local_c = *(undefined4 *)(iVar2 + 8);
    local_8 = *(undefined4 *)(iVar2 + 0xc);
    FUN_0040c928(&local_18);
    _System_LStrAsg(tag,local_18);
    _System_LStrAsg((char **)dir,*(char **)(iVar2 + 4));
    FUN_00892900(iVar2,&local_1c);
    _System_LStrAsg((char **)last,local_1c);
    iVar3 = FUN_00892978(iVar2);
    *numf = iVar3;
    *dis = *(bool *)(iVar2 + 0x14);
    uVar1 = FUN_00893154(iVar2);
    *_root = uVar1;
    iVar3 = *(int *)(iVar2 + 0x10);
    if (iVar3 != 0) {
      _System_LStrAsg((char **)tit,*(char **)(iVar3 + 0x38));
      local_14 = *(undefined4 *)(iVar3 + 0x20);
      local_10 = *(undefined4 *)(iVar3 + 0x24);
      FUN_0040c928(&local_20);
      _System_LStrAsg((char **)ownid,local_20);
      iVar3 = *(int *)(iVar2 + 0x10);
      _System_LStrAsg((char **)desc,*(char **)(iVar3 + 0x3c));
      FUN_004266cc(*(undefined4 *)(iVar3 + 0x44),&local_24);
      _System_LStrAsg((char **)tags,local_24);
      iVar2 = *(int *)(iVar2 + 0x10);
      _System_LStrAsg((char **)url,*(char **)(iVar2 + 0x54));
      _System_LStrAsg((char **)note,*(char **)(iVar2 + 4));
      *(undefined4 *)vis = *(undefined4 *)(iVar2 + 0x30);
      *_acc = *(undefined1 *)(iVar2 + 0x5c);
      *_ban = *(undefined1 *)(iVar2 + 0x34);
    }
  }
  *in_FS_OFFSET = uStack_38;
  puStack_30 = &LAB_006b8bef;
  puStack_34 = (undefined1 *)0x6b8be7;
  _System_LStrArrayClr(&local_24,4);
  return;
}


// --- ModLibraryGetFileExists  @006b8a68  body=25  c=0/1 ---
//   callees: FUN_008941a4


/* DWS-native: function ModLibraryGetFileExists(const f: string): boolean */

bool __stdcall ModLibraryGetFileExists(char *f)

{
  undefined1 uVar1;
  
  uVar1 = FUN_008941a4(*(undefined4 *)(*(int *)PTR_DAT_008fc160 + 0x34),f);
  return (bool)uVar1;
}


// --- ModLibraryGetIniFile  @006b89f8  body=29  c=0/1 ---
//   callees: _System_LStrAsg


/* DWS-native: function ModLibraryGetIniFile: string */

char * __stdcall ModLibraryGetIniFile(void)

{
  char **in_stack_00000004;
  
  _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(*(int *)PTR_DAT_008fc160 + 0x34) + 0x18));
  return (char *)in_stack_00000004;
}


// --- ModLibraryGetParser  @006b89dc  body=28  c=0/1 ---
//   callees: FUN_00893aa0


/* DWS-native: procedure ModLibraryGetParser(const parser: integer; full: boolean) */

void __stdcall ModLibraryGetParser(int parser,bool full)

{
  FUN_00893aa0(*(undefined4 *)(*(int *)PTR_DAT_008fc160 + 0x34),parser,full);
  return;
}


// --- ModLibraryGetRootDir  @006b8a18  body=29  c=0/1 ---
//   callees: _System_LStrAsg


/* DWS-native: function ModLibraryGetRootDir: string */

char * __stdcall ModLibraryGetRootDir(void)

{
  char **in_stack_00000004;
  
  _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(*(int *)PTR_DAT_008fc160 + 0x34) + 0x1c));
  return (char *)in_stack_00000004;
}


