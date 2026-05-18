// =============================================================== //
// Bucket: new
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   AddNewDecalByLibName                                         @ 006b3fc0  body=171, c=0/9
//   AddNewElementByClassNameParent                               @ 00674318  body=61, c=0/4
//   AddNewElementContainer                                       @ 006742b4  body=63, c=0/3
//   AddNewElementLayer                                           @ 00674358  body=83, c=0/5
//   AddNewElementParent                                          @ 00674274  body=61, c=0/4
//   AddNewElementTop                                             @ 00674250  body=35, c=0/3
//   AddNewElementTopByClassName                                  @ 006742f4  body=35, c=0/3
//   NewMap                                                       @ 0068b72c  body=73, c=0/1
//
// =============================================================== //

// --- AddNewDecalByLibName  @006b3fc0  body=171  c=0/9 ---
//   callees: FUN_004a2144, FUN_00710220, FUN_0080a294, FUN_0080c5d0, FUN_0080c680, FUN_00890d00, GetDMScriptRoot, ValidateGameObjectHandle, ... +1 more


/* DWS-native: function AddNewDecalByLibName(const parenthnd: Integer; const x, z, texrollangle:
   Float; const libdecalname, decalname: String): Integer */

int __stdcall
AddNewDecalByLibName
          (int parenthnd,float x,float z,float texrollangle,char *libdecalname,char *decalname)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  TGameObject *pTVar4;
  undefined1 local_10 [12];
  
  if (libdecalname == (char *)0x0) {
    puVar1 = GetDMScriptRoot();
    FUN_00710220(*(undefined4 *)(puVar1 + 0x4c));
    iVar3 = FUN_0080c5d0();
  }
  else {
    puVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710220(*(undefined4 *)(puVar1 + 0x4c));
    iVar3 = FUN_0080c680(uVar2,libdecalname);
  }
  if (iVar3 != 0) {
    if (decalname != (char *)0x0) {
      _System_LStrAsg((char **)(iVar3 + 0xa8),decalname);
    }
    FUN_0080a294(iVar3);
    FUN_004a2144(local_10);
    FUN_00890d00(*(undefined4 *)(iVar3 + 0x44),local_10);
    if (parenthnd != 0) {
      puVar1 = GetDMScriptRoot();
      pTVar4 = ValidateGameObjectHandle(puVar1,parenthnd);
      if (pTVar4 != (TGameObject *)0x0) {
        *(int *)&pTVar4->field_0xd8 = iVar3;
        *(TGameObject **)(iVar3 + 0xc) = pTVar4;
        (**(code **)(*(int *)pTVar4 + 0xa4))(pTVar4,pTVar4->transform);
      }
    }
  }
  return iVar3;
}


// --- AddNewElementByClassNameParent  @00674318  body=61  c=0/4 ---
//   callees: FUN_0076fa18, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function AddNewElementByClassNameParent(const elementname: String; const classname:
   String; tag: Integer; parent: Integer): Integer */

int __stdcall AddNewElementByClassNameParent(char *elementname,char *classname,int tag,int parent)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(puVar1,parent);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
    iVar2 = FUN_0076fa18(puVar1,elementname,classname,iVar2,tag);
  }
  return iVar2;
}


// --- AddNewElementContainer  @006742b4  body=63  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function AddNewElementContainer(const elementname: String; parent: Integer): Integer
    */

int __stdcall AddNewElementContainer(char *elementname,int parent)

{
  undefined *puVar1;
  int *piVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetCollectionItemByIndex(puVar1,parent);
  if (piVar2 == (int *)0x0) {
    iVar3 = 0;
  }
  else {
    iVar3 = (**(code **)(*piVar2 + 0x6c))(piVar2,&PTR_FUN_005a8e74);
    _System_LStrAsg((char **)(iVar3 + 0x174),elementname);
  }
  return iVar3;
}


// --- AddNewElementLayer  @00674358  body=83  c=0/5 ---
//   callees: FUN_0076fc88, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot, _System_IsClass


/* DWS-native: function AddNewElementLayer(index: Integer; const buttonname: String): Integer */

int __stdcall AddNewElementLayer(int index,char *buttonname)

{
  bool bVar1;
  undefined *puVar2;
  undefined *puVar3;
  int unaff_ESI;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(puVar2 + 0x4c) != 0) {
    puVar2 = GetDMScriptRoot();
    puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
    if (puVar2 != (undefined *)0x0) {
      bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_0057d538);
      if (bVar1) {
        puVar3 = GetDMScriptRoot();
        puVar3 = GetGUIRoot(*(undefined **)(puVar3 + 0x4c));
        FUN_0076fc88(puVar3,puVar2,buttonname);
      }
    }
  }
  return unaff_ESI;
}


// --- AddNewElementParent  @00674274  body=61  c=0/4 ---
//   callees: FUN_0076f918, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function AddNewElementParent(const buttonname: String; const elementname: String;
   tag: Integer; parent: Integer): Integer */

int __stdcall AddNewElementParent(char *buttonname,char *elementname,int tag,int parent)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(puVar1,parent);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
    iVar2 = FUN_0076f918(puVar1,buttonname,elementname,iVar2,tag);
  }
  return iVar2;
}


// --- AddNewElementTop  @00674250  body=35  c=0/3 ---
//   callees: FUN_0076f8fc, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function AddNewElementTop(const buttonname: String; const elementname: String; tag:
   Integer): Integer */

int __stdcall AddNewElementTop(char *buttonname,char *elementname,int tag)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_0076f8fc(puVar1,buttonname,elementname,tag);
  return iVar2;
}


// --- AddNewElementTopByClassName  @006742f4  body=35  c=0/3 ---
//   callees: FUN_0076f9fc, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function AddNewElementTopByClassName(const elementname: String; const classname:
   String; tag: Integer): Integer */

int __stdcall AddNewElementTopByClassName(char *elementname,char *classname,int tag)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_0076f9fc(puVar1,elementname,classname,tag);
  return iVar2;
}


// --- NewMap  @0068b72c  body=73  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure NewMap(const awidth, aheight, atilebrush: Integer) */

void __stdcall NewMap(int awidth,int aheight,int atilebrush)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(puVar1 + 0x4c) + 0x154) = 1;
  puVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(puVar1 + 0x4c) + 0x158) = awidth;
  puVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(puVar1 + 0x4c) + 0x15c) = aheight;
  puVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(puVar1 + 0x4c) + 0x160) = atilebrush;
  return;
}


