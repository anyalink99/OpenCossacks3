// =============================================================== //
// Bucket: group/friend
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   GetGroupFriendCountInQuarterByHandle                         @ 00664384  body=39, c=0/3
//   GetGroupFriendGRHandleInAreaByHandle                         @ 00663934  body=222, c=0/9
//   GetGroupFriendGroupBetweenGroupByHandle                      @ 00663ee0  body=71, c=0/4
//   GetGroupFriendGroupBetweenGroupInMyFOVByHandle               @ 00663f70  body=74, c=0/4
//   GetGroupFriendGroupBetweenGroupLineByHandle                  @ 00663f28  body=71, c=0/4
//   GetGroupFriendGroupDataDistByHandle                          @ 00663d88  body=48, c=0/3
//   GetGroupFriendGroupDataHandleByHandle                        @ 00663d58  body=47, c=0/4
//   GetGroupFriendGroupDataHisRQByHandle                         @ 00663de8  body=45, c=0/3
//   GetGroupFriendGroupDataMyRQByHandle                          @ 00663db8  body=45, c=0/3
//
// =============================================================== //

// --- GetGroupFriendCountInQuarterByHandle  @00664384  body=39  c=0/3 ---
//   callees: FUN_007b26f4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupFriendCountInQuarterByHandle(grhandle: Integer; dist: Float; rq:
   Integer): Integer */

int __stdcall GetGroupFriendCountInQuarterByHandle(int grhandle,float dist,int rq)

{
  undefined *puVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b26f4(puVar1,rq & 0xff,extraout_ECX,dist);
  }
  return iVar2;
}


// --- GetGroupFriendGRHandleInAreaByHandle  @00663934  body=222  c=0/9 ---
//   callees: FUN_0078eb78, FUN_007b049c, FUN_007bdf28, FUN_007bdf54, FUN_007bdf6c, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle, ... +1 more


/* DWS-native: function GetGroupFriendGRHandleInAreaByHandle(grhandle: Integer; x: Float; y: Float;
   width: Float; height: Float): Integer */

int __stdcall
GetGroupFriendGRHandleInAreaByHandle(int grhandle,float x,float y,float width,float height)

{
  undefined4 uVar1;
  bool bVar2;
  char cVar3;
  undefined *puVar4;
  int iVar5;
  undefined *obj;
  int iVar6;
  int iVar7;
  undefined4 uVar8;
  int iVar9;
  
  puVar4 = GetDMScriptRoot();
  puVar4 = ResolveTaggedHandle(puVar4,grhandle);
  if (puVar4 != (undefined *)0x0) {
    FUN_007bdf6c(puVar4);
    iVar5 = FUN_007bdf54(puVar4);
    if (-1 < iVar5 + -1) {
      iVar9 = 0;
      do {
        obj = (undefined *)FUN_007bdf28(puVar4,iVar9);
        bVar2 = _System_IsClass(obj,(undefined *)&PTR_FUN_007c31ac);
        if ((bVar2) && (iVar6 = FUN_007bdf28(puVar4,iVar9), *(int *)(iVar6 + 0xac) != 0)) {
          iVar6 = FUN_007bdf28(puVar4,iVar9);
          iVar6 = *(int *)(iVar6 + 0xa8);
          iVar7 = FUN_007b049c(puVar4);
          if (iVar6 == iVar7) {
LAB_006639e6:
            iVar5 = FUN_007bdf28(puVar4,iVar9);
            iVar5 = _GroupStruct_GetHandle(*(undefined4 *)(iVar5 + 0xac));
            return iVar5;
          }
          iVar6 = FUN_007bdf28(puVar4,iVar9);
          uVar1 = *(undefined4 *)(iVar6 + 0xa8);
          uVar8 = FUN_007b049c(puVar4);
          cVar3 = FUN_0078eb78(uVar8,uVar1);
          if (cVar3 != '\0') goto LAB_006639e6;
        }
        iVar9 = iVar9 + 1;
        iVar5 = iVar5 + -1;
      } while (iVar5 != 0);
    }
  }
  return 0;
}


// --- GetGroupFriendGroupBetweenGroupByHandle  @00663ee0  body=71  c=0/4 ---
//   callees: FUN_007b2bb8, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle


/* DWS-native: function GetGroupFriendGroupBetweenGroupByHandle(grhandle: Integer; togrhandle:
   Integer): Integer */

int __stdcall GetGroupFriendGroupBetweenGroupByHandle(int grhandle,int togrhandle)

{
  undefined *puVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  puVar2 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle(puVar2,togrhandle);
  if ((puVar1 == (undefined *)0x0) || (puVar2 == (undefined *)0x0)) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_007b2bb8(puVar1,puVar2);
    if (iVar3 == 0) {
      iVar3 = 0;
    }
    else {
      iVar3 = _GroupStruct_GetHandle();
    }
  }
  return iVar3;
}


// --- GetGroupFriendGroupBetweenGroupInMyFOVByHandle  @00663f70  body=74  c=0/4 ---
//   callees: FUN_007b3010, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle


/* DWS-native: function GetGroupFriendGroupBetweenGroupInMyFOVByHandle(grhandle: Integer;
   togrhandle: Integer; aFOV: Float): Integer */

int __stdcall GetGroupFriendGroupBetweenGroupInMyFOVByHandle(int grhandle,int togrhandle,float aFOV)

{
  undefined *puVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 extraout_ECX;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  puVar2 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle(puVar2,togrhandle);
  if ((puVar1 == (undefined *)0x0) || (puVar2 == (undefined *)0x0)) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_007b3010(puVar1,puVar2,extraout_ECX,aFOV);
    if (iVar3 == 0) {
      iVar3 = 0;
    }
    else {
      iVar3 = _GroupStruct_GetHandle();
    }
  }
  return iVar3;
}


// --- GetGroupFriendGroupBetweenGroupLineByHandle  @00663f28  body=71  c=0/4 ---
//   callees: FUN_007b2eb4, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle


/* DWS-native: function GetGroupFriendGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle:
   Integer): Integer */

int __stdcall GetGroupFriendGroupBetweenGroupLineByHandle(int grhandle,int togrhandle)

{
  undefined *puVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  puVar2 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle(puVar2,togrhandle);
  if ((puVar1 == (undefined *)0x0) || (puVar2 == (undefined *)0x0)) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_007b2eb4(puVar1,puVar2);
    if (iVar3 == 0) {
      iVar3 = 0;
    }
    else {
      iVar3 = _GroupStruct_GetHandle();
    }
  }
  return iVar3;
}


// --- GetGroupFriendGroupDataDistByHandle  @00663d88  body=48  c=0/3 ---
//   callees: FUN_007b25ac, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupFriendGroupDataDistByHandle(grhandle: Integer; index: Integer):
   Float */

float __stdcall GetGroupFriendGroupDataDistByHandle(int grhandle,int index)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_007b25ac(puVar1,index);
  }
  return fVar2;
}


// --- GetGroupFriendGroupDataHandleByHandle  @00663d58  body=47  c=0/4 ---
//   callees: FUN_007b257c, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle


/* DWS-native: function GetGroupFriendGroupDataHandleByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupFriendGroupDataHandleByHandle(int grhandle,int index)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    FUN_007b257c(puVar1,index);
    iVar2 = _GroupStruct_GetHandle();
  }
  return iVar2;
}


// --- GetGroupFriendGroupDataHisRQByHandle  @00663de8  body=45  c=0/3 ---
//   callees: FUN_007b2610, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupFriendGroupDataHisRQByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupFriendGroupDataHisRQByHandle(int grhandle,int index)

{
  undefined *puVar1;
  uint uVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 == (undefined *)0x0) {
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_007b2610(puVar1,index);
    uVar2 = uVar2 & 0x7f;
  }
  return uVar2;
}


// --- GetGroupFriendGroupDataMyRQByHandle  @00663db8  body=45  c=0/3 ---
//   callees: FUN_007b25e4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupFriendGroupDataMyRQByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupFriendGroupDataMyRQByHandle(int grhandle,int index)

{
  undefined *puVar1;
  uint uVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 == (undefined *)0x0) {
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_007b25e4(puVar1,index);
    uVar2 = uVar2 & 0x7f;
  }
  return uVar2;
}


