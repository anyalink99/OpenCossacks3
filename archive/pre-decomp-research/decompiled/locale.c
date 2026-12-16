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
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_005de0bc(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x13c));
  pDVar1 = GetDMScriptRoot();
  FUN_005ddfd0(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x13c),id,filename);
  return iVar2;
}


// --- DeleteLocaleTableList  @006ae7d8  body=66  c=0/3 ---
//   callees: FUN_005de0b0, FUN_005de0bc, GetDMScriptRoot


/* DWS-native: procedure DeleteLocaleTableList(const ind: Integer) */

void __stdcall DeleteLocaleTableList(int ind)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  if (-1 < ind) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_005de0bc(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x13c));
    if (ind < iVar2) {
      pDVar1 = GetDMScriptRoot();
      FUN_005de0b0(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x13c),ind);
    }
  }
  return;
}


// --- GetLocaleTableFileName  @006ae63c  body=26  c=0/2 ---
//   callees: FUN_00753d44, GetDMScriptRoot


/* DWS-native: function GetLocaleTableFileName: String */

char * __stdcall GetLocaleTableFileName(void)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00753d44(*(undefined4 *)&pDVar1->submanager->field_0x50,in_stack_00000004);
  return pcVar2;
}


// --- GetLocaleTableItem  @006ae6ac  body=35  c=0/2 ---
//   callees: FUN_005ddbe8, GetDMScriptRoot


/* DWS-native: function GetLocaleTableItem(const skey: String): String */

char * __stdcall GetLocaleTableItem(char *skey)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_005ddbe8(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x138),
                                in_stack_00000008,skey);
  return pcVar2;
}


// --- GetLocaleTableListFileName  @006ae674  body=26  c=0/2 ---
//   callees: FUN_00753ca0, GetDMScriptRoot


/* DWS-native: function GetLocaleTableListFileName: String */

char * __stdcall GetLocaleTableListFileName(void)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00753ca0(*(undefined4 *)&pDVar1->submanager->field_0x50,in_stack_00000004);
  return pcVar2;
}


// --- GetLocaleTableListItemByID  @006ae70c  body=60  c=0/2 ---
//   callees: FUN_005de22c, GetDMScriptRoot


/* DWS-native: function GetLocaleTableListItemByID(const sid, skey: String): String */

char * __stdcall GetLocaleTableListItemByID(char *sid,char *skey)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 in_stack_0000000c;
  
  pDVar2 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)&pDVar2->submanager->field_0x50 + 0x13c);
  uVar3 = CONCAT31((int3)((uint)iVar1 >> 8),*(undefined1 *)(iVar1 + 0x10));
  pDVar2 = GetDMScriptRoot();
  pcVar4 = (char *)FUN_005de22c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x13c),
                                skey,in_stack_0000000c,sid,uVar3);
  return pcVar4;
}


// --- GetLocaleTableListItemByIndex  @006ae6d0  body=60  c=0/2 ---
//   callees: FUN_005de18c, GetDMScriptRoot


/* DWS-native: function GetLocaleTableListItemByIndex(const ind: Integer; const skey: String):
   String */

char * __stdcall GetLocaleTableListItemByIndex(int ind,char *skey)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 in_stack_0000000c;
  
  pDVar2 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)&pDVar2->submanager->field_0x50 + 0x13c);
  uVar3 = CONCAT31((int3)((uint)iVar1 >> 8),*(undefined1 *)(iVar1 + 0x10));
  pDVar2 = GetDMScriptRoot();
  pcVar4 = (char *)FUN_005de18c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x13c),
                                skey,in_stack_0000000c,ind,uVar3);
  return pcVar4;
}


// --- GetLocaleTableListUseTags  @006ae748  body=21  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetLocaleTableListUseTags: Boolean */

bool __stdcall GetLocaleTableListUseTags(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)&pDVar1->submanager->field_0x50 + 0x13c) + 0x10);
}


// --- SaveLocaleTableList  @006ae85c  body=314  c=0/10 ---
//   callees: FUN_005ddac8, FUN_005ddb8c, FUN_005dddb0, FUN_005de0bc, FUN_005de178, FUN_008467ec, GetDMScriptRoot, _System_IntfCopy, ... +2 more


/* DWS-native: procedure SaveLocaleTableList(const ind: Integer; const filename: String) */

void __stdcall SaveLocaleTableList(int ind,char *filename)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_10;
  char *local_c;
  int local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  local_10 = (char *)0x0;
  puStack_1c = &LAB_006ae996;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  if (-1 < ind) {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005de0bc(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x13c));
    if (ind < iVar3) {
      if (filename == (char *)0x0) {
        pDVar2 = GetDMScriptRoot();
        iVar3 = FUN_005de178(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x13c),ind);
        _System_IntfCopy(&local_8,*(undefined4 *)(iVar3 + 8));
      }
      else {
        _System_IntfCopy(&local_8,filename);
      }
      if (local_8 != 0) {
        FUN_008467ec(local_8,&local_c);
        bVar1 = _System_LStrEqu(local_c,"txt");
        if (bVar1) {
          pDVar2 = GetDMScriptRoot();
          uVar4 = FUN_005de178(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x13c),ind)
          ;
          FUN_005dddb0(uVar4,local_8);
        }
        else {
          FUN_008467ec(local_8,&local_10);
          bVar1 = _System_LStrEqu(local_10,"csv");
          if (bVar1) {
            pDVar2 = GetDMScriptRoot();
            uVar4 = FUN_005de178(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x13c),
                                 ind);
            FUN_005ddb8c(uVar4,local_8,1);
          }
          else {
            pDVar2 = GetDMScriptRoot();
            uVar4 = FUN_005de178(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x13c),
                                 ind);
            FUN_005ddac8(uVar4,local_8);
          }
        }
      }
    }
  }
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_006ae99d;
  puStack_1c = (undefined1 *)0x6ae995;
  _System_LStrArrayClr(&local_10,3);
  return;
}


// --- SetLocaleTableFileName  @006ae658  body=26  c=0/2 ---
//   callees: FUN_00753cbc, GetDMScriptRoot


/* DWS-native: procedure SetLocaleTableFileName(const val: String) */

void __stdcall SetLocaleTableFileName(char *val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00753cbc(*(undefined4 *)&pDVar1->submanager->field_0x50,val);
  return;
}


// --- SetLocaleTableListFileName  @006ae690  body=26  c=0/2 ---
//   callees: FUN_00753c18, GetDMScriptRoot


/* DWS-native: procedure SetLocaleTableListFileName(const val: String) */

void __stdcall SetLocaleTableListFileName(char *val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00753c18(*(undefined4 *)&pDVar1->submanager->field_0x50,val);
  return;
}


// --- SetLocaleTableListUseTags  @006ae760  body=30  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetLocaleTableListUseTags(const val: Boolean) */

void __stdcall SetLocaleTableListUseTags(bool val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)&pDVar1->submanager->field_0x50 + 0x13c) + 0x10) = val;
  return;
}


