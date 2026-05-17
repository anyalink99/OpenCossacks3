// =============================================================== //
// Bucket: new
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   AddNewDecalByLibName                                         @ 006b3fc0  body=171, callers=0
//   AddNewElementByClassNameParent                               @ 00674318  body=61, callers=0
//   AddNewElementContainer                                       @ 006742b4  body=63, callers=0
//   AddNewElementLayer                                           @ 00674358  body=83, callers=0
//   AddNewElementParent                                          @ 00674274  body=61, callers=0
//   AddNewElementTop                                             @ 00674250  body=35, callers=0
//   AddNewElementTopByClassName                                  @ 006742f4  body=35, callers=0
//   NewMap                                                       @ 0068b72c  body=73, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006b3fc0
// name:      AddNewDecalByLibName
// signature: DWS-native: function AddNewDecalByLibName(const parenthnd: Integer; const x, z, texrollangle: Float; const libdecalname, decalname: String): Integer
// body_size: 171
// callers (0): (none)
// callees (9): FUN_00405454, FUN_004a2144, FUN_00706090, FUN_00710220, FUN_0080a294, FUN_0080c5d0, FUN_0080c680, FUN_00890d00, ... +1 more
// ====================================================================== //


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
      FUN_00405454(iVar1 + 0xa8,decalname);
    }
    FUN_0080a294(iVar1);
    FUN_004a2144(local_10);
    FUN_00890d00(*(undefined4 *)(iVar1 + 0x44),local_10);
    if (parenthnd != 0) {
      uVar2 = GetDMScriptRoot();
      piVar3 = (int *)FUN_00706090(uVar2,parenthnd);
      if (piVar3 != (int *)0x0) {
        piVar3[0x36] = iVar1;
        *(int **)(iVar1 + 0xc) = piVar3;
        (**(code **)(*piVar3 + 0xa4))(piVar3,piVar3[0x11]);
      }
    }
  }
  return iVar1;
}


// ====================================================================== //
// addr:      00674318
// name:      AddNewElementByClassNameParent
// signature: DWS-native: function AddNewElementByClassNameParent(const elementname: String; const classname: String; tag: Integer; parent: Integer): Integer
// body_size: 61
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_0076fa18, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function AddNewElementByClassNameParent(const elementname: String; const classname:
   String; tag: Integer; parent: Integer): Integer */

int __stdcall AddNewElementByClassNameParent(char *elementname,char *classname,int tag,int parent)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,parent);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    iVar2 = FUN_0076fa18(uVar1,elementname,classname,iVar2,tag);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006742b4
// name:      AddNewElementContainer
// signature: DWS-native: function AddNewElementContainer(const elementname: String; parent: Integer): Integer
// body_size: 63
// callers (0): (none)
// callees (3): FUN_00405454, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function AddNewElementContainer(const elementname: String; parent: Integer): Integer
    */

int __stdcall AddNewElementContainer(char *elementname,int parent)

{
  undefined4 uVar1;
  int *piVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_007061c8(uVar1,parent);
  if (piVar2 == (int *)0x0) {
    iVar3 = 0;
  }
  else {
    iVar3 = (**(code **)(*piVar2 + 0x6c))(piVar2,&PTR_FUN_005a8e74);
    FUN_00405454(iVar3 + 0x174,elementname);
  }
  return iVar3;
}


// ====================================================================== //
// addr:      00674358
// name:      AddNewElementLayer
// signature: DWS-native: function AddNewElementLayer(index: Integer; const buttonname: String): Integer
// body_size: 83
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_007061c8, FUN_00710248, FUN_0076fc88, GetDMScriptRoot
// ====================================================================== //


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
    iVar2 = FUN_007061c8(uVar3,index);
    if (iVar2 != 0) {
      cVar1 = FUN_0040470c(iVar2,&PTR_FUN_0057d538);
      if (cVar1 != '\0') {
        iVar4 = GetDMScriptRoot();
        uVar3 = FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
        FUN_0076fc88(uVar3,iVar2,buttonname);
      }
    }
  }
  return unaff_ESI;
}


// ====================================================================== //
// addr:      00674274
// name:      AddNewElementParent
// signature: DWS-native: function AddNewElementParent(const buttonname: String; const elementname: String; tag: Integer; parent: Integer): Integer
// body_size: 61
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_0076f918, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function AddNewElementParent(const buttonname: String; const elementname: String;
   tag: Integer; parent: Integer): Integer */

int __stdcall AddNewElementParent(char *buttonname,char *elementname,int tag,int parent)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,parent);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    iVar2 = FUN_0076f918(uVar1,buttonname,elementname,iVar2,tag);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00674250
// name:      AddNewElementTop
// signature: DWS-native: function AddNewElementTop(const buttonname: String; const elementname: String; tag: Integer): Integer
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0076f8fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function AddNewElementTop(const buttonname: String; const elementname: String; tag:
   Integer): Integer */

int __stdcall AddNewElementTop(char *buttonname,char *elementname,int tag)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_0076f8fc(uVar2,buttonname,elementname,tag);
  return iVar1;
}


// ====================================================================== //
// addr:      006742f4
// name:      AddNewElementTopByClassName
// signature: DWS-native: function AddNewElementTopByClassName(const elementname: String; const classname: String; tag: Integer): Integer
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0076f9fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function AddNewElementTopByClassName(const elementname: String; const classname:
   String; tag: Integer): Integer */

int __stdcall AddNewElementTopByClassName(char *elementname,char *classname,int tag)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_0076f9fc(uVar2,elementname,classname,tag);
  return iVar1;
}


// ====================================================================== //
// addr:      0068b72c
// name:      NewMap
// signature: DWS-native: procedure NewMap(const awidth, aheight, atilebrush: Integer)
// body_size: 73
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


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


