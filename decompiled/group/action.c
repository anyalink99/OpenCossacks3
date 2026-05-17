// =============================================================== //
// Bucket: group/action
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   GetGroupActionBoolValueByName                                @ 006653ec  body=75, callers=0
//   GetGroupActionFloatValueByName                               @ 00665448  body=86, callers=0
//   GetGroupActionIntValueByName                                 @ 00665390  body=75, callers=0
//   GetGroupActionValueByName                                    @ 00665344  body=75, callers=3
//   GroupActionRemoveByIndex                                     @ 00665304  body=32, callers=0
//   SetGroupActionBoolValueByName                                @ 0066556c  body=75, callers=0
//   SetGroupActionFloatValueByName                               @ 006655c4  body=80, callers=0
//   SetGroupActionIntValueByName                                 @ 00665514  body=73, callers=0
//   SetGroupActionValueByName                                    @ 006654b0  body=87, callers=3
//
// =============================================================== //

// ====================================================================== //
// addr:      006653ec
// name:      GetGroupActionBoolValueByName
// signature: DWS-native: function GetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: String):Boolean
// body_size: 75
// callers (0): (none)
// callees (3): FUN_00405400, FUN_0040cb04, GetGroupActionValueByName
// ====================================================================== //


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
  uVar2 = FUN_00405400(&local_8,uStack_18,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      00665448
// name:      GetGroupActionFloatValueByName
// signature: DWS-native: function GetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: String):Float
// body_size: 86
// callers (0): (none)
// callees (3): FUN_00405400, FUN_0089a5d4, GetGroupActionValueByName
// ====================================================================== //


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
  fVar2 = (float)FUN_00405400(&local_c,uStack_18,puVar1);
  return fVar2;
}


// ====================================================================== //
// addr:      00665390
// name:      GetGroupActionIntValueByName
// signature: DWS-native: function GetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: String):Integer
// body_size: 75
// callers (0): (none)
// callees (3): FUN_00405400, FUN_0040c9b4, GetGroupActionValueByName
// ====================================================================== //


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
  iVar2 = FUN_00405400(&local_8,uStack_18,puVar1);
  return iVar2;
}


// ====================================================================== //
// addr:      00665344
// name:      GetGroupActionValueByName
// signature: DWS-native: function GetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: String):String
// body_size: 75
// callers (3): GetGroupActionBoolValueByName, GetGroupActionFloatValueByName, GetGroupActionIntValueByName
// callees (5): FUN_00405400, FUN_007060d8, FUN_007b519c, FUN_008653e4, GetDMScriptRoot
// ====================================================================== //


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
    pcVar3 = (char *)FUN_00405400(grhandle);
  }
  else {
    iVar2 = FUN_007b519c(iVar2,aname);
    if (iVar2 == 0) {
      pcVar3 = (char *)FUN_00405400(grhandle);
    }
    else {
      pcVar3 = (char *)FUN_008653e4(iVar2,in_stack_00000010,grhandle);
    }
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00665304
// name:      GroupActionRemoveByIndex
// signature: DWS-native: procedure GroupActionRemoveByIndex(grhandle: Integer; aaction: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b51d8, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      0066556c
// name:      SetGroupActionBoolValueByName
// signature: DWS-native: procedure SetGroupActionBoolValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Boolean)
// body_size: 75
// callers (0): (none)
// callees (3): FUN_00405400, FUN_0040cbfc, SetGroupActionValueByName
// ====================================================================== //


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
  FUN_00405400(&local_8,grhandle,aname,&LAB_006655be);
  return;
}


// ====================================================================== //
// addr:      006655c4
// name:      SetGroupActionFloatValueByName
// signature: DWS-native: procedure SetGroupActionFloatValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Float)
// body_size: 80
// callers (0): (none)
// callees (3): FUN_00405400, FUN_0089a60c, SetGroupActionValueByName
// ====================================================================== //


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
  FUN_00405400(&local_8,grhandle,aname,&LAB_0066561b);
  return;
}


// ====================================================================== //
// addr:      00665514
// name:      SetGroupActionIntValueByName
// signature: DWS-native: procedure SetGroupActionIntValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :Integer)
// body_size: 73
// callers (0): (none)
// callees (3): FUN_00405400, FUN_0040c758, SetGroupActionValueByName
// ====================================================================== //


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
  FUN_00405400(&local_8,grhandle,aname,&LAB_00665564);
  return;
}


// ====================================================================== //
// addr:      006654b0
// name:      SetGroupActionValueByName
// signature: DWS-native: procedure SetGroupActionValueByName(grhandle: Integer; aaction: Integer; const aname: String; avalue :String)
// body_size: 87
// callers (3): SetGroupActionBoolValueByName, SetGroupActionFloatValueByName, SetGroupActionIntValueByName
// callees (6): FUN_00405400, FUN_004058b0, FUN_007060d8, FUN_007b519c, FUN_00865458, GetDMScriptRoot
// ====================================================================== //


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
  FUN_00405400(&avalue,uStack_10,puVar1);
  return;
}


