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
//   callees: FUN_007060d8, FUN_007b26f4, GetDMScriptRoot


/* DWS-native: function GetGroupFriendCountInQuarterByHandle(grhandle: Integer; dist: Float; rq:
   Integer): Integer */

int __stdcall GetGroupFriendCountInQuarterByHandle(int grhandle,float dist,int rq)

{
  undefined *puVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(puVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b26f4(iVar2,rq & 0xff,extraout_ECX,dist);
  }
  return iVar2;
}


// --- GetGroupFriendGRHandleInAreaByHandle  @00663934  body=222  c=0/9 ---
//   callees: FUN_007060d8, FUN_0078eb78, FUN_007b03c0, FUN_007b049c, FUN_007bdf28, FUN_007bdf54, FUN_007bdf6c, GetDMScriptRoot, ... +1 more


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
  int iVar6;
  int iVar7;
  int iVar8;
  undefined4 uVar9;
  int iVar10;
  
  puVar4 = GetDMScriptRoot();
  iVar5 = FUN_007060d8(puVar4,grhandle);
  if (iVar5 != 0) {
    FUN_007bdf6c(iVar5);
    iVar6 = FUN_007bdf54(iVar5);
    if (-1 < iVar6 + -1) {
      iVar10 = 0;
      do {
        puVar4 = (undefined *)FUN_007bdf28(iVar5,iVar10);
        bVar2 = _System_IsClass(puVar4,(undefined *)&PTR_FUN_007c31ac);
        if ((bVar2) && (iVar7 = FUN_007bdf28(iVar5,iVar10), *(int *)(iVar7 + 0xac) != 0)) {
          iVar7 = FUN_007bdf28(iVar5,iVar10);
          iVar7 = *(int *)(iVar7 + 0xa8);
          iVar8 = FUN_007b049c(iVar5);
          if (iVar7 == iVar8) {
LAB_006639e6:
            iVar5 = FUN_007bdf28(iVar5,iVar10);
            iVar5 = FUN_007b03c0(*(undefined4 *)(iVar5 + 0xac));
            return iVar5;
          }
          iVar7 = FUN_007bdf28(iVar5,iVar10);
          uVar1 = *(undefined4 *)(iVar7 + 0xa8);
          uVar9 = FUN_007b049c(iVar5);
          cVar3 = FUN_0078eb78(uVar9,uVar1);
          if (cVar3 != '\0') goto LAB_006639e6;
        }
        iVar10 = iVar10 + 1;
        iVar6 = iVar6 + -1;
      } while (iVar6 != 0);
    }
  }
  return 0;
}


// --- GetGroupFriendGroupBetweenGroupByHandle  @00663ee0  body=71  c=0/4 ---
//   callees: FUN_007060d8, FUN_007b03c0, FUN_007b2bb8, GetDMScriptRoot


/* DWS-native: function GetGroupFriendGroupBetweenGroupByHandle(grhandle: Integer; togrhandle:
   Integer): Integer */

int __stdcall GetGroupFriendGroupBetweenGroupByHandle(int grhandle,int togrhandle)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(puVar1,grhandle);
  puVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(puVar1,togrhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b2bb8(iVar2,iVar3);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = FUN_007b03c0();
    }
  }
  return iVar2;
}


// --- GetGroupFriendGroupBetweenGroupInMyFOVByHandle  @00663f70  body=74  c=0/4 ---
//   callees: FUN_007060d8, FUN_007b03c0, FUN_007b3010, GetDMScriptRoot


/* DWS-native: function GetGroupFriendGroupBetweenGroupInMyFOVByHandle(grhandle: Integer;
   togrhandle: Integer; aFOV: Float): Integer */

int __stdcall GetGroupFriendGroupBetweenGroupInMyFOVByHandle(int grhandle,int togrhandle,float aFOV)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 extraout_ECX;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(puVar1,grhandle);
  puVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(puVar1,togrhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b3010(iVar2,iVar3,extraout_ECX,aFOV);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = FUN_007b03c0();
    }
  }
  return iVar2;
}


// --- GetGroupFriendGroupBetweenGroupLineByHandle  @00663f28  body=71  c=0/4 ---
//   callees: FUN_007060d8, FUN_007b03c0, FUN_007b2eb4, GetDMScriptRoot


/* DWS-native: function GetGroupFriendGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle:
   Integer): Integer */

int __stdcall GetGroupFriendGroupBetweenGroupLineByHandle(int grhandle,int togrhandle)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(puVar1,grhandle);
  puVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(puVar1,togrhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b2eb4(iVar2,iVar3);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = FUN_007b03c0();
    }
  }
  return iVar2;
}


// --- GetGroupFriendGroupDataDistByHandle  @00663d88  body=48  c=0/3 ---
//   callees: FUN_007060d8, FUN_007b25ac, GetDMScriptRoot


/* DWS-native: function GetGroupFriendGroupDataDistByHandle(grhandle: Integer; index: Integer):
   Float */

float __stdcall GetGroupFriendGroupDataDistByHandle(int grhandle,int index)

{
  undefined *puVar1;
  int iVar2;
  float fVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(puVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_007b25ac(iVar2,index);
  }
  return fVar3;
}


// --- GetGroupFriendGroupDataHandleByHandle  @00663d58  body=47  c=0/4 ---
//   callees: FUN_007060d8, FUN_007b03c0, FUN_007b257c, GetDMScriptRoot


/* DWS-native: function GetGroupFriendGroupDataHandleByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupFriendGroupDataHandleByHandle(int grhandle,int index)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(puVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    FUN_007b257c(iVar2,index);
    iVar2 = FUN_007b03c0();
  }
  return iVar2;
}


// --- GetGroupFriendGroupDataHisRQByHandle  @00663de8  body=45  c=0/3 ---
//   callees: FUN_007060d8, FUN_007b2610, GetDMScriptRoot


/* DWS-native: function GetGroupFriendGroupDataHisRQByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupFriendGroupDataHisRQByHandle(int grhandle,int index)

{
  undefined *puVar1;
  int iVar2;
  uint uVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(puVar1,grhandle);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_007b2610(iVar2,index);
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


// --- GetGroupFriendGroupDataMyRQByHandle  @00663db8  body=45  c=0/3 ---
//   callees: FUN_007060d8, FUN_007b25e4, GetDMScriptRoot


/* DWS-native: function GetGroupFriendGroupDataMyRQByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupFriendGroupDataMyRQByHandle(int grhandle,int index)

{
  undefined *puVar1;
  int iVar2;
  uint uVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(puVar1,grhandle);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_007b25e4(iVar2,index);
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


