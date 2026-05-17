// =============================================================== //
// Bucket: wide
// Functions: 16
// =============================================================== //
//
// Table of contents:
//   WideStringAdd                                                @ 0060f0a4  body=96, callers=0
//   WideStringAssign                                             @ 0060f060  body=68, callers=0
//   WideStringAssignString                                       @ 0060eef0  body=43, callers=0
//   WideStringAssignStringCoded                                  @ 0060ef44  body=284, callers=0
//   WideStringEmpty                                              @ 0060f104  body=48, callers=0
//   WideStringLength                                             @ 0060f1f8  body=34, callers=0
//   WideStringLoadStringLocaleTableItem                          @ 0060ebc0  body=104, callers=0
//   WideStringLoadStringLocaleTableListItemByID                  @ 0060edac  body=110, callers=0
//   WideStringLoadStringLocaleTableListItemByIndex               @ 0060ecb4  body=110, callers=0
//   WideStringLoadToString                                       @ 0060ee28  body=43, callers=0
//   WideStringLoadToStringCoded                                  @ 0060ee54  body=140, callers=0
//   WideStringLoadWideLocaleTableItem                            @ 0060eb48  body=104, callers=0
//   WideStringLoadWideLocaleTableListItemByID                    @ 0060ed30  body=108, callers=0
//   WideStringLoadWideLocaleTableListItemByIndex                 @ 0060ec38  body=108, callers=0
//   WideStringReplace                                            @ 0060f134  body=175, callers=0
//   WideStringToString                                           @ 0060f21c  body=46, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0060f0a4
// name:      WideStringAdd
// signature: DWS-native: procedure WideStringAdd(argres: Integer; arg1: Integer; arg2: Integer)
// body_size: 96
// callers (0): (none)
// callees (2): FUN_00405df0, FUN_004a6e54
// ====================================================================== //


/* DWS-native: procedure WideStringAdd(argres: Integer; arg1: Integer; arg2: Integer) */

void __stdcall WideStringAdd(int argres,int arg1,int arg2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  
  iVar1 = FUN_004a6e54(argres,0,0xff);
  iVar2 = FUN_004a6e54(arg1,0,0xff);
  iVar3 = FUN_004a6e54(arg2,0,0xff);
  FUN_00405df0(&DAT_009044d0 + iVar1 * 4,*(undefined4 *)(&DAT_009044d0 + iVar2 * 4),
               *(undefined4 *)(&DAT_009044d0 + iVar3 * 4));
  return;
}


// ====================================================================== //
// addr:      0060f060
// name:      WideStringAssign
// signature: DWS-native: procedure WideStringAssign(argres: Integer; arg1: Integer)
// body_size: 68
// callers (0): (none)
// callees (2): FUN_00405b84, FUN_004a6e54
// ====================================================================== //


/* DWS-native: procedure WideStringAssign(argres: Integer; arg1: Integer) */

void __stdcall WideStringAssign(int argres,int arg1)

{
  int iVar1;
  int iVar2;
  
  iVar1 = FUN_004a6e54(argres,0,0xff);
  iVar2 = FUN_004a6e54(arg1,0,0xff);
  FUN_00405b84(&DAT_009044d0 + iVar1 * 4,*(undefined4 *)(&DAT_009044d0 + iVar2 * 4));
  return;
}


// ====================================================================== //
// addr:      0060eef0
// name:      WideStringAssignString
// signature: DWS-native: procedure WideStringAssignString(argres: Integer; const str: String)
// body_size: 43
// callers (0): (none)
// callees (2): FUN_00405cf8, FUN_004a6e54
// ====================================================================== //


/* DWS-native: procedure WideStringAssignString(argres: Integer; const str: String) */

void __stdcall WideStringAssignString(int argres,char *str)

{
  int iVar1;
  
  iVar1 = FUN_004a6e54(argres,0,0xff);
  FUN_00405cf8(&DAT_009044d0 + iVar1 * 4,str);
  return;
}


// ====================================================================== //
// addr:      0060ef44
// name:      WideStringAssignStringCoded
// signature: DWS-native: procedure WideStringAssignStringCoded(argres: Integer; const str: String)
// body_size: 284
// callers (0): (none)
// callees (6): FUN_004056c0, FUN_00405cf8, FUN_00405d84, FUN_004060ec, FUN_004a6e54, FUN_0060ef1c
// ====================================================================== //


/* DWS-native: procedure WideStringAssignStringCoded(argres: Integer; const str: String) */

void __stdcall WideStringAssignStringCoded(int argres,char *str)

{
  byte bVar1;
  ushort uVar2;
  ushort uVar3;
  ushort uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int local_14;
  
  iVar5 = FUN_004a6e54(argres,0,0xff);
  iVar6 = FUN_004056c0(str);
  if (iVar6 < 0) {
    iVar6 = iVar6 + 3;
  }
  FUN_004060ec(&DAT_009044d0 + iVar5 * 4,iVar6 >> 2);
  local_14 = FUN_00405d84(*(undefined4 *)(&DAT_009044d0 + iVar5 * 4));
  if (0 < local_14) {
    iVar6 = 1;
    do {
      iVar7 = (iVar6 + -1) * 4;
      uVar2 = FUN_0060ef1c(CONCAT31((int3)((uint)(iVar6 + -1) >> 8),str[iVar7]));
      bVar1 = FUN_0060ef1c(str[iVar7 + 1]);
      uVar3 = FUN_0060ef1c(str[iVar7 + 2]);
      uVar4 = FUN_0060ef1c(str[iVar7 + 3]);
      if (((((uVar2 & 0xff) == 0xff) || (bVar1 == 0xff)) || ((uVar3 & 0xff) == 0xff)) ||
         ((uVar4 & 0xff) == 0xff)) {
        FUN_00405cf8(&DAT_009044d0 + iVar5 * 4,str);
        return;
      }
      *(ushort *)(*(int *)(&DAT_009044d0 + iVar5 * 4) + -2 + iVar6 * 2) =
           (uVar3 & 0xff) << 4 | uVar4 & 0xff | (ushort)bVar1 << 8 | uVar2 << 0xc;
      iVar6 = iVar6 + 1;
      local_14 = local_14 + -1;
    } while (local_14 != 0);
  }
  return;
}


// ====================================================================== //
// addr:      0060f104
// name:      WideStringEmpty
// signature: DWS-native: procedure WideStringEmpty(argres: Integer)
// body_size: 48
// callers (0): (none)
// callees (2): FUN_00405b84, FUN_004a6e54
// ====================================================================== //


/* DWS-native: procedure WideStringEmpty(argres: Integer) */

void __stdcall WideStringEmpty(int argres)

{
  int iVar1;
  
  iVar1 = FUN_004a6e54(argres,0,0xff);
  FUN_00405b84(&DAT_009044d0 + iVar1 * 4,*(undefined4 *)PTR_DAT_008fbee4);
  return;
}


// ====================================================================== //
// addr:      0060f1f8
// name:      WideStringLength
// signature: DWS-native: function WideStringLength(arg: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00405d84, FUN_004a6e54
// ====================================================================== //


/* DWS-native: function WideStringLength(arg: Integer): Integer */

int __stdcall WideStringLength(int arg)

{
  int iVar1;
  
  iVar1 = FUN_004a6e54(arg,0,0xff);
  iVar1 = FUN_00405d84(*(undefined4 *)(&DAT_009044d0 + iVar1 * 4));
  return iVar1;
}


// ====================================================================== //
// addr:      0060ebc0
// name:      WideStringLoadStringLocaleTableItem
// signature: DWS-native: procedure WideStringLoadStringLocaleTableItem(argres: Integer; const skey: String)
// body_size: 104
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405cf8, FUN_004a6e54, FUN_005ddbe8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure WideStringLoadStringLocaleTableItem(argres: Integer; const skey: String) */

void __stdcall WideStringLoadStringLocaleTableItem(int argres,char *skey)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_0060ec28;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  iVar2 = FUN_004a6e54(argres,0,0xff);
  iVar3 = GetDMScriptRoot();
  FUN_005ddbe8(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x138),skey,&local_8);
  FUN_00405cf8(&DAT_009044d0 + iVar2 * 4,local_8);
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0060ec2f;
  puStack_14 = (undefined1 *)0x60ec27;
  FUN_00405400(&local_8,uStack_18,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060edac
// name:      WideStringLoadStringLocaleTableListItemByID
// signature: DWS-native: procedure WideStringLoadStringLocaleTableListItemByID(argres: Integer; const sid, skey: String)
// body_size: 110
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405cf8, FUN_004a6e54, FUN_005de22c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure WideStringLoadStringLocaleTableListItemByID(argres: Integer; const sid,
   skey: String) */

void __stdcall WideStringLoadStringLocaleTableListItemByID(int argres,char *sid,char *skey)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  int *in_FS_OFFSET;
  undefined4 *puVar4;
  undefined4 uVar5;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_0060ee1a;
  puStack_18 = (undefined1 *)*in_FS_OFFSET;
  *in_FS_OFFSET = (int)&puStack_18;
  iVar2 = FUN_004a6e54(argres,0,0xff);
  uVar5 = 0;
  puVar4 = &local_8;
  iVar3 = GetDMScriptRoot();
  FUN_005de22c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x13c),sid,skey,puVar4,
               uVar5);
  FUN_00405cf8(&DAT_009044d0 + iVar2 * 4,local_8);
  puVar1 = puStack_18;
  *in_FS_OFFSET = (int)puVar4;
  puStack_18 = &LAB_0060ee21;
  FUN_00405400(&local_8,puVar4,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060ecb4
// name:      WideStringLoadStringLocaleTableListItemByIndex
// signature: DWS-native: procedure WideStringLoadStringLocaleTableListItemByIndex(argres, ind: Integer; const skey: String)
// body_size: 110
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405cf8, FUN_004a6e54, FUN_005de18c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure WideStringLoadStringLocaleTableListItemByIndex(argres, ind: Integer; const
   skey: String) */

void __stdcall WideStringLoadStringLocaleTableListItemByIndex(int argres,int ind,char *skey)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  int *in_FS_OFFSET;
  undefined4 *puVar4;
  undefined4 uVar5;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_0060ed22;
  puStack_18 = (undefined1 *)*in_FS_OFFSET;
  *in_FS_OFFSET = (int)&puStack_18;
  iVar2 = FUN_004a6e54(argres,0,0xff);
  uVar5 = 0;
  puVar4 = &local_8;
  iVar3 = GetDMScriptRoot();
  FUN_005de18c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x13c),ind,skey,puVar4,
               uVar5);
  FUN_00405cf8(&DAT_009044d0 + iVar2 * 4,local_8);
  puVar1 = puStack_18;
  *in_FS_OFFSET = (int)puVar4;
  puStack_18 = &LAB_0060ed29;
  FUN_00405400(&local_8,puVar4,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060ee28
// name:      WideStringLoadToString
// signature: DWS-native: procedure WideStringLoadToString(var str: String; argres: Integer)
// body_size: 43
// callers (0): (none)
// callees (2): FUN_00405688, FUN_004a6e54
// ====================================================================== //


/* DWS-native: procedure WideStringLoadToString(var str: String; argres: Integer) */

void __stdcall WideStringLoadToString(char **str,int argres)

{
  int iVar1;
  
  iVar1 = FUN_004a6e54(argres,0,0xff);
  FUN_00405688(str,*(undefined4 *)(&DAT_009044d0 + iVar1 * 4));
  return;
}


// ====================================================================== //
// addr:      0060ee54
// name:      WideStringLoadToStringCoded
// signature: DWS-native: procedure WideStringLoadToStringCoded(var str: String; argres: Integer)
// body_size: 140
// callers (0): (none)
// callees (5): FUN_00405400, FUN_004056c8, FUN_00405d84, FUN_0040c950, FUN_004a6e54
// ====================================================================== //


/* DWS-native: procedure WideStringLoadToStringCoded(var str: String; argres: Integer) */

void __stdcall WideStringLoadToStringCoded(char **str,int argres)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  puStack_1c = &LAB_0060eee0;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  iVar2 = FUN_004a6e54(argres,0,0xff);
  FUN_00405400(str);
  iVar3 = FUN_00405d84(*(undefined4 *)(&DAT_009044d0 + iVar2 * 4));
  if (0 < iVar3) {
    iVar4 = 1;
    do {
      FUN_0040c950(*(undefined2 *)(*(int *)(&DAT_009044d0 + iVar2 * 4) + -2 + iVar4 * 2),4,&local_8)
      ;
      FUN_004056c8(str,local_8);
      iVar4 = iVar4 + 1;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_0060eee7;
  puStack_1c = (undefined1 *)0x60eedf;
  FUN_00405400(&local_8,uStack_20,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060eb48
// name:      WideStringLoadWideLocaleTableItem
// signature: DWS-native: procedure WideStringLoadWideLocaleTableItem(argres: Integer; const skey: String)
// body_size: 104
// callers (0): (none)
// callees (5): FUN_00405b48, FUN_00405b84, FUN_004a6e54, FUN_005ded98, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure WideStringLoadWideLocaleTableItem(argres: Integer; const skey: String) */

void __stdcall WideStringLoadWideLocaleTableItem(int argres,char *skey)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_0060ebb0;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  iVar2 = FUN_004a6e54(argres,0,0xff);
  iVar3 = GetDMScriptRoot();
  FUN_005ded98(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x140),skey,&local_8);
  FUN_00405b84(&DAT_009044d0 + iVar2 * 4,local_8);
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0060ebb7;
  puStack_14 = (undefined1 *)0x60ebaf;
  FUN_00405b48(&local_8,uStack_18,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060ed30
// name:      WideStringLoadWideLocaleTableListItemByID
// signature: DWS-native: procedure WideStringLoadWideLocaleTableListItemByID(argres: Integer; const sid, skey: String)
// body_size: 108
// callers (0): (none)
// callees (5): FUN_00405b48, FUN_00405b84, FUN_004a6e54, FUN_005df00c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure WideStringLoadWideLocaleTableListItemByID(argres: Integer; const sid, skey:
   String) */

void __stdcall WideStringLoadWideLocaleTableListItemByID(int argres,char *sid,char *skey)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 *puVar4;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_0060ed9c;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  iVar2 = FUN_004a6e54(argres,0,0xff);
  puVar4 = &local_8;
  iVar3 = GetDMScriptRoot();
  FUN_005df00c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x144),sid,skey,puVar4);
  FUN_00405b84(&DAT_009044d0 + iVar2 * 4,local_8);
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0060eda3;
  puStack_14 = (undefined1 *)0x60ed9b;
  FUN_00405b48(&local_8,uStack_18,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060ec38
// name:      WideStringLoadWideLocaleTableListItemByIndex
// signature: DWS-native: procedure WideStringLoadWideLocaleTableListItemByIndex(argres, ind: Integer; const skey: String)
// body_size: 108
// callers (0): (none)
// callees (5): FUN_00405b48, FUN_00405b84, FUN_004a6e54, FUN_005defc0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure WideStringLoadWideLocaleTableListItemByIndex(argres, ind: Integer; const
   skey: String) */

void __stdcall WideStringLoadWideLocaleTableListItemByIndex(int argres,int ind,char *skey)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 *puVar4;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_0060eca4;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  iVar2 = FUN_004a6e54(argres,0,0xff);
  puVar4 = &local_8;
  iVar3 = GetDMScriptRoot();
  FUN_005defc0(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x144),ind,skey,puVar4);
  FUN_00405b84(&DAT_009044d0 + iVar2 * 4,local_8);
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0060ecab;
  puStack_14 = (undefined1 *)0x60eca3;
  FUN_00405b48(&local_8,uStack_18,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060f134
// name:      WideStringReplace
// signature: DWS-native: procedure WideStringReplace(argres: Integer; argsource: Integer; argwhat: Integer; argwith: Integer)
// body_size: 175
// callers (0): (none)
// callees (4): FUN_00405b48, FUN_00405b84, FUN_004a6e54, FUN_0053e138
// ====================================================================== //


/* DWS-native: procedure WideStringReplace(argres: Integer; argsource: Integer; argwhat: Integer;
   argwith: Integer) */

void __stdcall WideStringReplace(int argres,int argsource,int argwhat,int argwith)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  int *in_FS_OFFSET;
  undefined4 *puVar6;
  int iStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  puStack_1c = &LAB_0060f1e3;
  iStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_20;
  iVar1 = FUN_004a6e54(argres,0,0xff);
  iVar2 = FUN_004a6e54(argsource,0,0xff);
  iVar3 = FUN_004a6e54(argwhat,0,0xff);
  iVar4 = FUN_004a6e54(argwith,0,0xff);
  uVar5 = 1;
  puVar6 = &local_8;
  FUN_0053e138(*(undefined4 *)(&DAT_009044d0 + iVar2 * 4),*(undefined4 *)(&DAT_009044d0 + iVar3 * 4)
               ,*(undefined4 *)(&DAT_009044d0 + iVar4 * 4),puVar6,0);
  FUN_00405b84(&DAT_009044d0 + iVar1 * 4,local_8);
  *in_FS_OFFSET = (int)puVar6;
  FUN_00405b48(&local_8,puVar6,uVar5,&LAB_0060f1ea);
  return;
}


// ====================================================================== //
// addr:      0060f21c
// name:      WideStringToString
// signature: DWS-native: function WideStringToString(arg, codepage: Integer): String
// body_size: 46
// callers (0): (none)
// callees (2): FUN_004a6e54, FUN_0053df88
// ====================================================================== //


/* DWS-native: function WideStringToString(arg, codepage: Integer): String */

char * __stdcall WideStringToString(int arg,int codepage)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  iVar1 = FUN_004a6e54(codepage,0,0xff);
  pcVar2 = (char *)FUN_0053df88(*(undefined4 *)(&DAT_009044d0 + iVar1 * 4),in_stack_0000000c,arg);
  return pcVar2;
}


