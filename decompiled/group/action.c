// =============================================================== //
// Bucket: group/action
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   GetGroupActionBoolValueByName                                @ 006653ec  body=75, c=0/3
//   GetGroupActionFloatValueByName                               @ 00665448  body=86, c=0/3
//   GetGroupActionIntValueByName                                 @ 00665390  body=75, c=0/3
//   GetGroupActionValueByName                                    @ 00665344  body=75, c=3/5
//   GroupActionRemoveByIndex                                     @ 00665304  body=32, c=0/3
//   SetGroupActionBoolValueByName                                @ 0066556c  body=75, c=0/3
//   SetGroupActionFloatValueByName                               @ 006655c4  body=80, c=0/3
//   SetGroupActionIntValueByName                                 @ 00665514  body=73, c=0/3
//   SetGroupActionValueByName                                    @ 006654b0  body=87, c=3/6
//
// =============================================================== //

// --- GetGroupActionBoolValueByName  @006653ec  body=75  c=0/3 ---
//   callees: FUN_0040cb04, GetGroupActionValueByName, _System_LStrClr


/* DWS-native: function GetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const
   aname: String):Boolean */

bool __stdcall GetGroupActionBoolValueByName(int grhandle,int aaction,char *aname)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_00665437;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  GetGroupActionValueByName((int)&local_8,grhandle,(char *)aaction);
  FUN_0040cb04(local_8,0);
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0066543e;
  puStack_14 = (undefined1 *)0x665436;
  uVar2 = _System_LStrClr(&local_8,uStack_18,puVar1);
  return (bool)uVar2;
}


// --- GetGroupActionFloatValueByName  @00665448  body=86  c=0/3 ---
//   callees: FUN_0089a5d4, GetGroupActionValueByName, _System_LStrClr


/* DWS-native: function GetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const
   aname: String):Float */

float __stdcall GetGroupActionFloatValueByName(int grhandle,int aaction,char *aname)

{
  undefined1 *puVar1;
  float fVar2;
  undefined4 *in_FS_OFFSET;
  float10 in_ST0;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_c;
  float local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_c = 0;
  puStack_14 = &LAB_0066549e;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  GetGroupActionValueByName((int)&local_c,grhandle,(char *)aaction);
  FUN_0089a5d4(local_c);
  puVar1 = puStack_10;
  local_8 = (float)in_ST0;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006654a5;
  puStack_14 = (undefined1 *)0x66549d;
  fVar2 = (float)_System_LStrClr(&local_c,uStack_18,puVar1);
  return fVar2;
}


// --- GetGroupActionIntValueByName  @00665390  body=75  c=0/3 ---
//   callees: FUN_0040c9b4, GetGroupActionValueByName, _System_LStrClr


/* DWS-native: function GetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const
   aname: String):Integer */

int __stdcall GetGroupActionIntValueByName(int grhandle,int aaction,char *aname)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_006653db;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  GetGroupActionValueByName((int)&local_8,grhandle,(char *)aaction);
  FUN_0040c9b4(local_8,0);
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006653e2;
  puStack_14 = (undefined1 *)0x6653da;
  iVar2 = _System_LStrClr(&local_8,uStack_18,puVar1);
  return iVar2;
}


// --- GetGroupActionValueByName  @00665344  body=75  c=3/5 ---
//   callees: FUN_007060d8, FUN_007b519c, FUN_008653e4, GetDMScriptRoot, _System_LStrClr
//   callers: GetGroupActionBoolValueByName, GetGroupActionFloatValueByName, GetGroupActionIntValueByName


/* DWS-native: function GetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname:
   String):String */

char * __stdcall GetGroupActionValueByName(int grhandle,int aaction,char *aname)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000010;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,aaction);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(grhandle);
  }
  else {
    iVar2 = FUN_007b519c(iVar2,aname);
    if (iVar2 == 0) {
      pcVar3 = (char *)_System_LStrClr(grhandle);
    }
    else {
      pcVar3 = (char *)FUN_008653e4(iVar2,in_stack_00000010,grhandle);
    }
  }
  return pcVar3;
}


// --- GroupActionRemoveByIndex  @00665304  body=32  c=0/3 ---
//   callees: FUN_007060d8, FUN_007b51d8, GetDMScriptRoot


/* DWS-native: procedure GroupActionRemoveByIndex(grhandle: Integer; aaction: Integer) */

void __stdcall GroupActionRemoveByIndex(int grhandle,int aaction)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b51d8(iVar2,aaction);
  }
  return;
}


// --- SetGroupActionBoolValueByName  @0066556c  body=75  c=0/3 ---
//   callees: FUN_0040cbfc, SetGroupActionValueByName, _System_LStrClr


/* DWS-native: procedure SetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const
   aname: String; avalue :Boolean) */

void __stdcall SetGroupActionBoolValueByName(int grhandle,int aaction,char *aname,bool avalue)

{
  int *in_FS_OFFSET;
  int iStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_006655b7;
  iStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_14;
  FUN_0040cbfc(avalue,0,&local_8);
  SetGroupActionValueByName(grhandle,aaction,aname,local_8);
  *in_FS_OFFSET = grhandle;
  _System_LStrClr(&local_8,grhandle,aname,&LAB_006655be);
  return;
}


// --- SetGroupActionFloatValueByName  @006655c4  body=80  c=0/3 ---
//   callees: FUN_0089a60c, SetGroupActionValueByName, _System_LStrClr


/* DWS-native: procedure SetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const
   aname: String; avalue :Float) */

void __stdcall SetGroupActionFloatValueByName(int grhandle,int aaction,char *aname,float avalue)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  int *in_FS_OFFSET;
  int iStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_00665614;
  iStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_14;
  FUN_0089a60c(&local_8,in_EDX,in_ECX,(float10)avalue);
  SetGroupActionValueByName(grhandle,aaction,aname,local_8);
  *in_FS_OFFSET = grhandle;
  _System_LStrClr(&local_8,grhandle,aname,&LAB_0066561b);
  return;
}


// --- SetGroupActionIntValueByName  @00665514  body=73  c=0/3 ---
//   callees: FUN_0040c758, SetGroupActionValueByName, _System_LStrClr


/* DWS-native: procedure SetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const
   aname: String; avalue :Integer) */

void __stdcall SetGroupActionIntValueByName(int grhandle,int aaction,char *aname,int avalue)

{
  int *in_FS_OFFSET;
  int iStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_0066555d;
  iStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_14;
  FUN_0040c758(avalue,&local_8);
  SetGroupActionValueByName(grhandle,aaction,aname,local_8);
  *in_FS_OFFSET = grhandle;
  _System_LStrClr(&local_8,grhandle,aname,&LAB_00665564);
  return;
}


// --- SetGroupActionValueByName  @006654b0  body=87  c=3/6 ---
//   callees: FUN_004058b0, FUN_007060d8, FUN_007b519c, FUN_00865458, GetDMScriptRoot, _System_LStrClr
//   callers: SetGroupActionBoolValueByName, SetGroupActionFloatValueByName, SetGroupActionIntValueByName


/* DWS-native: procedure SetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname:
   String; avalue :String) */

void __stdcall SetGroupActionValueByName(int grhandle,int aaction,char *aname,char *avalue)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6654bb;
  FUN_004058b0(avalue);
  puStack_c = &LAB_00665507;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 != 0) {
    iVar3 = FUN_007b519c(iVar3,aaction);
    if (iVar3 != 0) {
      FUN_00865458(iVar3,aname,avalue);
    }
  }
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_0066550e;
  puStack_c = (undefined1 *)0x665506;
  _System_LStrClr(&avalue,uStack_10,puVar1);
  return;
}


