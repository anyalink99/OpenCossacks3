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
//   callees: FUN_00710220, FUN_0080a294, FUN_0080c5d0, FUN_0080c680, FUN_00890d00, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, ... +1 more


/* DWS-native: function AddNewDecalByLibName(const parenthnd: Integer; const x, z, texrollangle:
   Float; const libdecalname, decalname: String): Integer */

int __stdcall
AddNewDecalByLibName
          (int parenthnd,float x,float z,float texrollangle,char *libdecalname,char *decalname)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  TGameObject *pTVar4;
  undefined1 local_10 [12];
  
  if (libdecalname == (char *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_00710220(pDVar1->submanager);
    iVar3 = FUN_0080c5d0();
  }
  else {
    pDVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710220(pDVar1->submanager);
    iVar3 = FUN_0080c680(uVar2,libdecalname);
  }
  if (iVar3 != 0) {
    if (decalname != (char *)0x0) {
      _System_LStrAsg((char **)(iVar3 + 0xa8),decalname);
    }
    FUN_0080a294(iVar3);
    _Vector_Init3Reversed(local_10);
    FUN_00890d00(*(undefined4 *)(iVar3 + 0x44),local_10);
    if (parenthnd != 0) {
      pDVar1 = GetDMScriptRoot();
      pTVar4 = ValidateGameObjectHandle((undefined *)pDVar1,parenthnd);
      if (pTVar4 != (TGameObject *)0x0) {
        *(int *)&pTVar4->field_0xd8 = iVar3;
        *(TGameObject **)(iVar3 + 0xc) = pTVar4;
        (*(code *)pTVar4->vtable->AfterPositionChanged)(pTVar4,pTVar4->transform);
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
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,parent);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    iVar2 = FUN_0076fa18(puVar3,elementname,classname,iVar2,tag);
  }
  return iVar2;
}


// --- AddNewElementContainer  @006742b4  body=63  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function AddNewElementContainer(const elementname: String; parent: Integer): Integer
    */

int __stdcall AddNewElementContainer(char *elementname,int parent)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetCollectionItemByIndex(pDVar1,parent);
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
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined *puVar3;
  int unaff_ESI;
  
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager != (TGameSubManager *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
    if (obj != (undefined *)0x0) {
      bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_0057d538);
      if (bVar1) {
        pDVar2 = GetDMScriptRoot();
        puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
        FUN_0076fc88(puVar3,obj,buttonname);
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
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,parent);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    iVar2 = FUN_0076f918(puVar3,buttonname,elementname,iVar2,tag);
  }
  return iVar2;
}


// --- AddNewElementTop  @00674250  body=35  c=0/3 ---
//   callees: FUN_0076f8fc, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function AddNewElementTop(const buttonname: String; const elementname: String; tag:
   Integer): Integer */

int __stdcall AddNewElementTop(char *buttonname,char *elementname,int tag)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_0076f8fc(puVar2,buttonname,elementname,tag);
  return iVar3;
}


// --- AddNewElementTopByClassName  @006742f4  body=35  c=0/3 ---
//   callees: FUN_0076f9fc, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function AddNewElementTopByClassName(const elementname: String; const classname:
   String; tag: Integer): Integer */

int __stdcall AddNewElementTopByClassName(char *elementname,char *classname,int tag)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_0076f9fc(puVar2,elementname,classname,tag);
  return iVar3;
}


// --- NewMap  @0068b72c  body=73  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure NewMap(const awidth, aheight, atilebrush: Integer) */

void __stdcall NewMap(int awidth,int aheight,int atilebrush)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  pDVar1->submanager->field_0x154 = 1;
  pDVar1 = GetDMScriptRoot();
  *(int *)&pDVar1->submanager->field_0x158 = awidth;
  pDVar1 = GetDMScriptRoot();
  *(int *)&pDVar1->submanager->field_0x15c = aheight;
  pDVar1 = GetDMScriptRoot();
  *(int *)&pDVar1->submanager->field_0x160 = atilebrush;
  return;
}


