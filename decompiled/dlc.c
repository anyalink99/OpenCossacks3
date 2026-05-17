// =============================================================== //
// Bucket: dlc
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   DlcLibGetFileExist                                           @ 006b8e40  body=41, callers=0
//   DlcLibraryGetCount                                           @ 006b8ccc  body=16, callers=0
//   DlcLibraryGetCountOfFiles                                    @ 006b8ca0  body=14, callers=0
//   DlcLibraryGetDatFile                                         @ 006b8c80  body=29, callers=0
//   DlcLibraryGetData                                            @ 006b8cdc  body=340, callers=0
//   DlcLibraryGetFileExists                                      @ 006b8cb0  body=25, callers=0
//   DlcLibraryGetIniFile                                         @ 006b8c40  body=29, callers=0
//   DlcLibraryGetParser                                          @ 006b8c24  body=28, callers=0
//   DlcLibraryGetRootDir                                         @ 006b8c60  body=29, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006b8e40
// name:      DlcLibGetFileExist
// signature: DWS-native: function DlcLibGetFileExist(libind: integer; const f: string): boolean
// body_size: 41
// callers (0): (none)
// callees (2): FUN_00892a9c, FUN_008933a4
// ====================================================================== //


/* DWS-native: function DlcLibGetFileExist(libind: integer; const f: string): boolean */

bool __stdcall DlcLibGetFileExist(int libind,char *f)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = FUN_008933a4(*(undefined4 *)(*(int *)PTR_DAT_008fc160 + 0x30),libind);
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_00892a9c(iVar2,f);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006b8ccc
// name:      DlcLibraryGetCount
// signature: DWS-native: function DlcLibraryGetCount: integer
// body_size: 16
// callers (0): (none)
// callees (1): FUN_0089339c
// ====================================================================== //


/* DWS-native: function DlcLibraryGetCount: integer */

int __stdcall DlcLibraryGetCount(void)

{
  int iVar1;
  
  iVar1 = FUN_0089339c(*(undefined4 *)(*(int *)PTR_DAT_008fc160 + 0x30));
  return iVar1;
}


// ====================================================================== //
// addr:      006b8ca0
// name:      DlcLibraryGetCountOfFiles
// signature: DWS-native: function DlcLibraryGetCountOfFiles: integer
// body_size: 14
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function DlcLibraryGetCountOfFiles: integer */

int __stdcall DlcLibraryGetCountOfFiles(void)

{
  return *(int *)(*(int *)(*(int *)PTR_DAT_008fc160 + 0x30) + 0x14);
}


// ====================================================================== //
// addr:      006b8c80
// name:      DlcLibraryGetDatFile
// signature: DWS-native: function DlcLibraryGetDatFile: string
// body_size: 29
// callers (0): (none)
// callees (1): FUN_00405454
// ====================================================================== //


/* DWS-native: function DlcLibraryGetDatFile: string */

char * __stdcall DlcLibraryGetDatFile(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)PTR_DAT_008fc160 + 0x30) + 0x20));
  return pcVar1;
}


// ====================================================================== //
// addr:      006b8cdc
// name:      DlcLibraryGetData
// signature: DWS-native: procedure DlcLibraryGetData(libind: integer; var tag, dir, last, tit, ownid, desc, tags, url, note: string; var numf, vis: integer; var dis, acc, ban, root: boolean)
// body_size: 340
// callers (0): (none)
// callees (8): FUN_00405424, FUN_00405454, FUN_0040c928, FUN_004266cc, FUN_00892900, FUN_00892978, FUN_00893154, FUN_008933a4
// ====================================================================== //


/* DWS-native: procedure DlcLibraryGetData(libind: integer; var tag, dir, last, tit, ownid, desc,
   tags, url, note: string; var numf, vis: integer; var dis, acc, ban, root: boolean) */

void __stdcall
DlcLibraryGetData(int libind,char **tag,char *dir,char *last,char *tit,char *ownid,char *desc,
                 char *tags,char *url,char *note,int *numf,int vis,bool *dis,bool acc,bool ban,
                 bool root)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined3 in_stack_00000039;
  undefined3 in_stack_0000003d;
  undefined3 in_stack_00000041;
  undefined4 uStack_38;
  undefined1 *puStack_34;
  undefined1 *puStack_30;
  undefined4 local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_30 = &stack0xfffffffc;
  local_24 = 0;
  local_20 = 0;
  local_1c = 0;
  local_18 = 0;
  puStack_34 = &LAB_006b8e30;
  uStack_38 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_38;
  iVar3 = FUN_008933a4(*(undefined4 *)(*(int *)PTR_DAT_008fc160 + 0x30),libind);
  if (iVar3 != 0) {
    local_c = *(undefined4 *)(iVar3 + 8);
    local_8 = *(undefined4 *)(iVar3 + 0xc);
    FUN_0040c928(&local_18);
    FUN_00405454(tag,local_18);
    FUN_00405454(dir,*(undefined4 *)(iVar3 + 4));
    FUN_00892900(iVar3,&local_1c);
    FUN_00405454(last,local_1c);
    iVar4 = FUN_00892978(iVar3);
    *numf = iVar4;
    *dis = *(bool *)(iVar3 + 0x14);
    uVar2 = FUN_00893154(iVar3);
    *_root = uVar2;
    iVar4 = *(int *)(iVar3 + 0x10);
    if (iVar4 != 0) {
      FUN_00405454(tit,*(undefined4 *)(iVar4 + 0x38));
      local_14 = *(undefined4 *)(iVar4 + 0x20);
      local_10 = *(undefined4 *)(iVar4 + 0x24);
      FUN_0040c928(&local_20);
      FUN_00405454(ownid,local_20);
      iVar4 = *(int *)(iVar3 + 0x10);
      FUN_00405454(desc,*(undefined4 *)(iVar4 + 0x3c));
      FUN_004266cc(*(undefined4 *)(iVar4 + 0x44),&local_24);
      FUN_00405454(tags,local_24);
      iVar3 = *(int *)(iVar3 + 0x10);
      FUN_00405454(url,*(undefined4 *)(iVar3 + 0x54));
      FUN_00405454(note,*(undefined4 *)(iVar3 + 4));
      *(undefined4 *)vis = *(undefined4 *)(iVar3 + 0x30);
      *_acc = *(undefined1 *)(iVar3 + 0x5c);
      *_ban = *(undefined1 *)(iVar3 + 0x34);
    }
  }
  puVar1 = puStack_30;
  *in_FS_OFFSET = uStack_38;
  puStack_30 = &LAB_006b8e37;
  puStack_34 = (undefined1 *)0x6b8e2f;
  FUN_00405424(&local_24,4,puVar1);
  return;
}


// ====================================================================== //
// addr:      006b8cb0
// name:      DlcLibraryGetFileExists
// signature: DWS-native: function DlcLibraryGetFileExists(const f: string): boolean
// body_size: 25
// callers (0): (none)
// callees (1): FUN_008941a4
// ====================================================================== //


/* DWS-native: function DlcLibraryGetFileExists(const f: string): boolean */

bool __stdcall DlcLibraryGetFileExists(char *f)

{
  undefined1 uVar1;
  
  uVar1 = FUN_008941a4(*(undefined4 *)(*(int *)PTR_DAT_008fc160 + 0x30),f);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006b8c40
// name:      DlcLibraryGetIniFile
// signature: DWS-native: function DlcLibraryGetIniFile: string
// body_size: 29
// callers (0): (none)
// callees (1): FUN_00405454
// ====================================================================== //


/* DWS-native: function DlcLibraryGetIniFile: string */

char * __stdcall DlcLibraryGetIniFile(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)PTR_DAT_008fc160 + 0x30) + 0x18));
  return pcVar1;
}


// ====================================================================== //
// addr:      006b8c24
// name:      DlcLibraryGetParser
// signature: DWS-native: procedure DlcLibraryGetParser(const parser: integer; full: boolean)
// body_size: 28
// callers (0): (none)
// callees (1): FUN_00893aa0
// ====================================================================== //


/* DWS-native: procedure DlcLibraryGetParser(const parser: integer; full: boolean) */

void __stdcall DlcLibraryGetParser(int parser,bool full)

{
  FUN_00893aa0(*(undefined4 *)(*(int *)PTR_DAT_008fc160 + 0x30),parser,full);
  return;
}


// ====================================================================== //
// addr:      006b8c60
// name:      DlcLibraryGetRootDir
// signature: DWS-native: function DlcLibraryGetRootDir: string
// body_size: 29
// callers (0): (none)
// callees (1): FUN_00405454
// ====================================================================== //


/* DWS-native: function DlcLibraryGetRootDir: string */

char * __stdcall DlcLibraryGetRootDir(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)PTR_DAT_008fc160 + 0x30) + 0x1c));
  return pcVar1;
}


