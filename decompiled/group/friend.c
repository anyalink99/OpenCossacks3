// =============================================================== //
// Bucket: group/friend
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   GetGroupFriendCountInQuarterByHandle                         @ 00664384  body=39, callers=0
//   GetGroupFriendGRHandleInAreaByHandle                         @ 00663934  body=222, callers=0
//   GetGroupFriendGroupBetweenGroupByHandle                      @ 00663ee0  body=71, callers=0
//   GetGroupFriendGroupBetweenGroupInMyFOVByHandle               @ 00663f70  body=74, callers=0
//   GetGroupFriendGroupBetweenGroupLineByHandle                  @ 00663f28  body=71, callers=0
//   GetGroupFriendGroupDataDistByHandle                          @ 00663d88  body=48, callers=0
//   GetGroupFriendGroupDataHandleByHandle                        @ 00663d58  body=47, callers=0
//   GetGroupFriendGroupDataHisRQByHandle                         @ 00663de8  body=45, callers=0
//   GetGroupFriendGroupDataMyRQByHandle                          @ 00663db8  body=45, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00664384
// name:      GetGroupFriendCountInQuarterByHandle
// signature: DWS-native: function GetGroupFriendCountInQuarterByHandle(grhandle: Integer; dist: Float; rq: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b26f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupFriendCountInQuarterByHandle(grhandle: Integer; dist: Float; rq:
   Integer): Integer */

int __stdcall GetGroupFriendCountInQuarterByHandle(int grhandle,float dist,int rq)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b26f4(iVar2,rq & 0xff,extraout_ECX,dist);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00663934
// name:      GetGroupFriendGRHandleInAreaByHandle
// signature: DWS-native: function GetGroupFriendGRHandleInAreaByHandle(grhandle: Integer; x: Float; y: Float; width: Float; height: Float): Integer
// body_size: 222
// callers (0): (none)
// callees (9): FUN_0040470c, FUN_007060d8, FUN_0078eb78, FUN_007b03c0, FUN_007b049c, FUN_007bdf28, FUN_007bdf54, FUN_007bdf6c, ... +1 more
// ====================================================================== //


/* DWS-native: function GetGroupFriendGRHandleInAreaByHandle(grhandle: Integer; x: Float; y: Float;
   width: Float; height: Float): Integer */

int __stdcall
GetGroupFriendGRHandleInAreaByHandle(int grhandle,float x,float y,float width,float height)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined4 uVar7;
  int iVar8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 != 0) {
    FUN_007bdf6c(iVar3);
    iVar4 = FUN_007bdf54(iVar3);
    if (-1 < iVar4 + -1) {
      iVar8 = 0;
      do {
        uVar2 = FUN_007bdf28(iVar3,iVar8);
        cVar1 = FUN_0040470c(uVar2,&PTR_FUN_007c31ac);
        if ((cVar1 != '\0') && (iVar5 = FUN_007bdf28(iVar3,iVar8), *(int *)(iVar5 + 0xac) != 0)) {
          iVar5 = FUN_007bdf28(iVar3,iVar8);
          iVar5 = *(int *)(iVar5 + 0xa8);
          iVar6 = FUN_007b049c(iVar3);
          if (iVar5 == iVar6) {
LAB_006639e6:
            iVar3 = FUN_007bdf28(iVar3,iVar8);
            iVar3 = FUN_007b03c0(*(undefined4 *)(iVar3 + 0xac));
            return iVar3;
          }
          iVar5 = FUN_007bdf28(iVar3,iVar8);
          uVar2 = *(undefined4 *)(iVar5 + 0xa8);
          uVar7 = FUN_007b049c(iVar3);
          cVar1 = FUN_0078eb78(uVar7,uVar2);
          if (cVar1 != '\0') goto LAB_006639e6;
        }
        iVar8 = iVar8 + 1;
        iVar4 = iVar4 + -1;
      } while (iVar4 != 0);
    }
  }
  return 0;
}


// ====================================================================== //
// addr:      00663ee0
// name:      GetGroupFriendGroupBetweenGroupByHandle
// signature: DWS-native: function GetGroupFriendGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer
// body_size: 71
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_007b03c0, FUN_007b2bb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupFriendGroupBetweenGroupByHandle(grhandle: Integer; togrhandle:
   Integer): Integer */

int __stdcall GetGroupFriendGroupBetweenGroupByHandle(int grhandle,int togrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,togrhandle);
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


// ====================================================================== //
// addr:      00663f70
// name:      GetGroupFriendGroupBetweenGroupInMyFOVByHandle
// signature: DWS-native: function GetGroupFriendGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; aFOV: Float): Integer
// body_size: 74
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_007b03c0, FUN_007b3010, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupFriendGroupBetweenGroupInMyFOVByHandle(grhandle: Integer;
   togrhandle: Integer; aFOV: Float): Integer */

int __stdcall GetGroupFriendGroupBetweenGroupInMyFOVByHandle(int grhandle,int togrhandle,float aFOV)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,togrhandle);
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


// ====================================================================== //
// addr:      00663f28
// name:      GetGroupFriendGroupBetweenGroupLineByHandle
// signature: DWS-native: function GetGroupFriendGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer
// body_size: 71
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_007b03c0, FUN_007b2eb4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupFriendGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle:
   Integer): Integer */

int __stdcall GetGroupFriendGroupBetweenGroupLineByHandle(int grhandle,int togrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,togrhandle);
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


// ====================================================================== //
// addr:      00663d88
// name:      GetGroupFriendGroupDataDistByHandle
// signature: DWS-native: function GetGroupFriendGroupDataDistByHandle(grhandle: Integer; index: Integer): Float
// body_size: 48
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b25ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupFriendGroupDataDistByHandle(grhandle: Integer; index: Integer):
   Float */

float __stdcall GetGroupFriendGroupDataDistByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_007b25ac(iVar2,index);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00663d58
// name:      GetGroupFriendGroupDataHandleByHandle
// signature: DWS-native: function GetGroupFriendGroupDataHandleByHandle(grhandle: Integer; index: Integer): Integer
// body_size: 47
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_007b03c0, FUN_007b257c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupFriendGroupDataHandleByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupFriendGroupDataHandleByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    FUN_007b257c(iVar2,index);
    iVar2 = FUN_007b03c0();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00663de8
// name:      GetGroupFriendGroupDataHisRQByHandle
// signature: DWS-native: function GetGroupFriendGroupDataHisRQByHandle(grhandle: Integer; index: Integer): Integer
// body_size: 45
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b2610, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupFriendGroupDataHisRQByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupFriendGroupDataHisRQByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_007b2610(iVar2,index);
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


// ====================================================================== //
// addr:      00663db8
// name:      GetGroupFriendGroupDataMyRQByHandle
// signature: DWS-native: function GetGroupFriendGroupDataMyRQByHandle(grhandle: Integer; index: Integer): Integer
// body_size: 45
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b25e4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGroupFriendGroupDataMyRQByHandle(grhandle: Integer; index: Integer):
   Integer */

int __stdcall GetGroupFriendGroupDataMyRQByHandle(int grhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_007b25e4(iVar2,index);
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


