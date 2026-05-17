// =============================================================== //
// Bucket: locale
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   AddLocaleTableList                                           @ 006ae798  body=63, c=0/3
//   DeleteLocaleTableList                                        @ 006ae7d8  body=66, c=0/3
//   GetLocaleTableFileName                                       @ 006ae63c  body=26, c=0/2
//   GetLocaleTableItem                                           @ 006ae6ac  body=35, c=0/2
//   GetLocaleTableListFileName                                   @ 006ae674  body=26, c=0/2
//   GetLocaleTableListItemByID                                   @ 006ae70c  body=60, c=0/2
//   GetLocaleTableListItemByIndex                                @ 006ae6d0  body=60, c=0/2
//   GetLocaleTableListUseTags                                    @ 006ae748  body=21, c=0/1
//   SaveLocaleTableList                                          @ 006ae85c  body=314, c=0/10
//   SetLocaleTableFileName                                       @ 006ae658  body=26, c=0/2
//   SetLocaleTableListFileName                                   @ 006ae690  body=26, c=0/2
//   SetLocaleTableListUseTags                                    @ 006ae760  body=30, c=0/1
//
// =============================================================== //

// --- AddLocaleTableList  @006ae798  body=63  c=0/3 ---
//   callees: FUN_005ddfd0, FUN_005de0bc, GetDMScriptRoot


/* DWS-native: function AddLocaleTableList(const id, filename: String): Integer */

int __stdcall AddLocaleTableList(char *id,char *filename)

{
  int iVar1;
  int iVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_005de0bc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x13c));
  iVar2 = GetDMScriptRoot();
  FUN_005ddfd0(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x13c),id,filename);
  return iVar1;
}


// --- DeleteLocaleTableList  @006ae7d8  body=66  c=0/3 ---
//   callees: FUN_005de0b0, FUN_005de0bc, GetDMScriptRoot


/* DWS-native: procedure DeleteLocaleTableList(const ind: Integer) */

void __stdcall DeleteLocaleTableList(int ind)

{
  int iVar1;
  
  if (-1 < ind) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_005de0bc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x13c));
    if (ind < iVar1) {
      iVar1 = GetDMScriptRoot();
      FUN_005de0b0(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x13c),ind);
    }
  }
  return;
}


// --- GetLocaleTableFileName  @006ae63c  body=26  c=0/2 ---
//   callees: FUN_00753d44, GetDMScriptRoot


/* DWS-native: function GetLocaleTableFileName: String */

char * __stdcall GetLocaleTableFileName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00753d44(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x50),in_stack_00000004);
  return pcVar2;
}


// --- GetLocaleTableItem  @006ae6ac  body=35  c=0/2 ---
//   callees: FUN_005ddbe8, GetDMScriptRoot


/* DWS-native: function GetLocaleTableItem(const skey: String): String */

char * __stdcall GetLocaleTableItem(char *skey)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_005ddbe8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x138),
                                in_stack_00000008,skey);
  return pcVar2;
}


// --- GetLocaleTableListFileName  @006ae674  body=26  c=0/2 ---
//   callees: FUN_00753ca0, GetDMScriptRoot


/* DWS-native: function GetLocaleTableListFileName: String */

char * __stdcall GetLocaleTableListFileName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00753ca0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x50),in_stack_00000004);
  return pcVar2;
}


// --- GetLocaleTableListItemByID  @006ae70c  body=60  c=0/2 ---
//   callees: FUN_005de22c, GetDMScriptRoot


/* DWS-native: function GetLocaleTableListItemByID(const sid, skey: String): String */

char * __stdcall GetLocaleTableListItemByID(char *sid,char *skey)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x13c);
  uVar2 = CONCAT31((int3)((uint)iVar1 >> 8),*(undefined1 *)(iVar1 + 0x10));
  iVar1 = GetDMScriptRoot();
  pcVar3 = (char *)FUN_005de22c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x13c),
                                skey,in_stack_0000000c,sid,uVar2);
  return pcVar3;
}


// --- GetLocaleTableListItemByIndex  @006ae6d0  body=60  c=0/2 ---
//   callees: FUN_005de18c, GetDMScriptRoot


/* DWS-native: function GetLocaleTableListItemByIndex(const ind: Integer; const skey: String):
   String */

char * __stdcall GetLocaleTableListItemByIndex(int ind,char *skey)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x13c);
  uVar2 = CONCAT31((int3)((uint)iVar1 >> 8),*(undefined1 *)(iVar1 + 0x10));
  iVar1 = GetDMScriptRoot();
  pcVar3 = (char *)FUN_005de18c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x13c),
                                skey,in_stack_0000000c,ind,uVar2);
  return pcVar3;
}


// --- GetLocaleTableListUseTags  @006ae748  body=21  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetLocaleTableListUseTags: Boolean */

bool __stdcall GetLocaleTableListUseTags(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x13c) + 0x10);
}


// --- SaveLocaleTableList  @006ae85c  body=314  c=0/10 ---
//   callees: FUN_00405424, FUN_00405498, FUN_0040be30, FUN_005ddac8, FUN_005ddb8c, FUN_005dddb0, FUN_005de0bc, FUN_005de178, ... +2 more


/* DWS-native: procedure SaveLocaleTableList(const ind: Integer; const filename: String) */

void __stdcall SaveLocaleTableList(int ind,char *filename)

{
  undefined1 *puVar1;
  char cVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_10;
  undefined4 local_c;
  int local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  puStack_1c = &LAB_006ae996;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  puVar1 = &stack0xfffffffc;
  if (-1 < ind) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_005de0bc(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x13c));
    puVar1 = puStack_18;
    if (ind < iVar3) {
      if (filename == (char *)0x0) {
        iVar3 = GetDMScriptRoot();
        iVar3 = FUN_005de178(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x13c),ind);
        FUN_00405498(&local_8,*(undefined4 *)(iVar3 + 8));
      }
      else {
        FUN_00405498(&local_8,filename);
      }
      puVar1 = puStack_18;
      if (local_8 != 0) {
        FUN_008467ec(local_8,&local_c);
        cVar2 = FUN_0040be30(local_c,&DAT_006ae9ac);
        if (cVar2 == '\0') {
          FUN_008467ec(local_8,&local_10);
          cVar2 = FUN_0040be30(local_10,&DAT_006ae9b8);
          if (cVar2 == '\0') {
            iVar3 = GetDMScriptRoot();
            uVar4 = FUN_005de178(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x13c),
                                 ind);
            FUN_005ddac8(uVar4,local_8);
            puVar1 = puStack_18;
          }
          else {
            iVar3 = GetDMScriptRoot();
            uVar4 = FUN_005de178(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x13c),
                                 ind);
            FUN_005ddb8c(uVar4,local_8,1);
            puVar1 = puStack_18;
          }
        }
        else {
          iVar3 = GetDMScriptRoot();
          uVar4 = FUN_005de178(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x13c),ind)
          ;
          FUN_005dddb0(uVar4,local_8);
          puVar1 = puStack_18;
        }
      }
    }
  }
  puStack_18 = puVar1;
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_006ae99d;
  puStack_1c = (undefined1 *)0x6ae995;
  FUN_00405424(&local_10,3,puVar1);
  return;
}


// --- SetLocaleTableFileName  @006ae658  body=26  c=0/2 ---
//   callees: FUN_00753cbc, GetDMScriptRoot


/* DWS-native: procedure SetLocaleTableFileName(const val: String) */

void __stdcall SetLocaleTableFileName(char *val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00753cbc(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x50),val);
  return;
}


// --- SetLocaleTableListFileName  @006ae690  body=26  c=0/2 ---
//   callees: FUN_00753c18, GetDMScriptRoot


/* DWS-native: procedure SetLocaleTableListFileName(const val: String) */

void __stdcall SetLocaleTableListFileName(char *val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00753c18(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x50),val);
  return;
}


// --- SetLocaleTableListUseTags  @006ae760  body=30  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetLocaleTableListUseTags(const val: Boolean) */

void __stdcall SetLocaleTableListUseTags(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x13c) + 0x10) = val;
  return;
}


