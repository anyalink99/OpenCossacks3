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
  int iVar1;
  undefined4 uVar2;
  int *piVar3;
  undefined1 local_10 [12];
  
  if (libdecalname == (char *)0x0) {
    iVar1 = GetDMScriptRoot();
    FUN_00710220(*(undefined4 *)(iVar1 + 0x4c));
    iVar1 = FUN_0080c5d0();
  }
  else {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710220(*(undefined4 *)(iVar1 + 0x4c));
    iVar1 = FUN_0080c680(uVar2,libdecalname);
  }
  if (iVar1 != 0) {
    if (decalname != (char *)0x0) {
      _System_LStrAsg(iVar1 + 0xa8,decalname);
    }
    FUN_0080a294(iVar1);
    FUN_004a2144(local_10);
    FUN_00890d00(*(undefined4 *)(iVar1 + 0x44),local_10);
    if (parenthnd != 0) {
      uVar2 = GetDMScriptRoot();
      piVar3 = (int *)ValidateGameObjectHandle(uVar2,parenthnd);
      if (piVar3 != (int *)0x0) {
        piVar3[0x36] = iVar1;
        *(int **)(iVar1 + 0xc) = piVar3;
        (**(code **)(*piVar3 + 0xa4))(piVar3,piVar3[0x11]);
      }
    }
  }
  return iVar1;
}


// --- AddNewElementByClassNameParent  @00674318  body=61  c=0/4 ---
//   callees: FUN_0076fa18, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function AddNewElementByClassNameParent(const elementname: String; const classname:
   String; tag: Integer; parent: Integer): Integer */

int __stdcall AddNewElementByClassNameParent(char *elementname,char *classname,int tag,int parent)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(uVar1,parent);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar3 = GetDMScriptRoot();
    uVar1 = GetGUIRoot(*(undefined4 *)(iVar3 + 0x4c));
    iVar2 = FUN_0076fa18(uVar1,elementname,classname,iVar2,tag);
  }
  return iVar2;
}


// --- AddNewElementContainer  @006742b4  body=63  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function AddNewElementContainer(const elementname: String; parent: Integer): Integer
    */

int __stdcall AddNewElementContainer(char *elementname,int parent)

{
  undefined4 uVar1;
  int *piVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetCollectionItemByIndex(uVar1,parent);
  if (piVar2 == (int *)0x0) {
    iVar3 = 0;
  }
  else {
    iVar3 = (**(code **)(*piVar2 + 0x6c))(piVar2,&PTR_FUN_005a8e74);
    _System_LStrAsg(iVar3 + 0x174,elementname);
  }
  return iVar3;
}


// --- AddNewElementLayer  @00674358  body=83  c=0/5 ---
//   callees: FUN_0076fc88, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot, _System_IsClass


/* DWS-native: function AddNewElementLayer(index: Integer; const buttonname: String): Integer */

int __stdcall AddNewElementLayer(int index,char *buttonname)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int unaff_ESI;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) != 0) {
    uVar3 = GetDMScriptRoot();
    iVar2 = GetCollectionItemByIndex(uVar3,index);
    if (iVar2 != 0) {
      cVar1 = _System_IsClass(iVar2,&PTR_FUN_0057d538);
      if (cVar1 != '\0') {
        iVar4 = GetDMScriptRoot();
        uVar3 = GetGUIRoot(*(undefined4 *)(iVar4 + 0x4c));
        FUN_0076fc88(uVar3,iVar2,buttonname);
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
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(uVar1,parent);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar3 = GetDMScriptRoot();
    uVar1 = GetGUIRoot(*(undefined4 *)(iVar3 + 0x4c));
    iVar2 = FUN_0076f918(uVar1,buttonname,elementname,iVar2,tag);
  }
  return iVar2;
}


// --- AddNewElementTop  @00674250  body=35  c=0/3 ---
//   callees: FUN_0076f8fc, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function AddNewElementTop(const buttonname: String; const elementname: String; tag:
   Integer): Integer */

int __stdcall AddNewElementTop(char *buttonname,char *elementname,int tag)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = GetGUIRoot(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_0076f8fc(uVar2,buttonname,elementname,tag);
  return iVar1;
}


// --- AddNewElementTopByClassName  @006742f4  body=35  c=0/3 ---
//   callees: FUN_0076f9fc, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function AddNewElementTopByClassName(const elementname: String; const classname:
   String; tag: Integer): Integer */

int __stdcall AddNewElementTopByClassName(char *elementname,char *classname,int tag)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = GetGUIRoot(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_0076f9fc(uVar2,elementname,classname,tag);
  return iVar1;
}


// --- NewMap  @0068b72c  body=73  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure NewMap(const awidth, aheight, atilebrush: Integer) */

void __stdcall NewMap(int awidth,int aheight,int atilebrush)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0x154) = 1;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x158) = awidth;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x15c) = aheight;
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar1 + 0x4c) + 0x160) = atilebrush;
  return;
}


