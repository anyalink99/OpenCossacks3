// =============================================================== //
// Bucket: user
// Functions: 66
// =============================================================== //
//
// Table of contents:
//   DeleteUserStretchGroupByGroupHandle                          @ 006ab734  body=122, callers=0
//   GetUserBoolValue                                             @ 006c751c  body=32, callers=0
//   GetUserBoolValueInd                                          @ 006c763c  body=32, callers=0
//   GetUserFloatValue                                            @ 006c74f0  body=41, callers=0
//   GetUserFloatValueInd                                         @ 006c75ec  body=41, callers=0
//   GetUserIntValue                                              @ 006c74ac  body=32, callers=0
//   GetUserIntValueInd                                           @ 006c75a8  body=32, callers=0
//   GetUserProfileCustomsRoot                                    @ 006c85a0  body=23, callers=0
//   GetUserProfileStateMachineHandle                             @ 006c85b8  body=18, callers=0
//   GetUserStretchGroupByIndex                                   @ 006ab5fc  body=81, callers=0
//   GetUserStretchGroupsCount                                    @ 006ab5e4  body=23, callers=0
//   GetUserStretchIntCoordByIndex                                @ 006ab69c  body=151, callers=0
//   GetUserStretchIntGameObjectHandleByIndex                     @ 006ab650  body=76, callers=0
//   GetUserValue                                                 @ 006c7464  body=35, callers=0
//   GetUserValueInd                                              @ 006c7584  body=35, callers=0
//   SetUserBoolValue                                             @ 006c753c  body=35, callers=0
//   SetUserBoolValueInd                                          @ 006c765c  body=35, callers=0
//   SetUserFloatValue                                            @ 006c74cc  body=35, callers=0
//   SetUserFloatValueInd                                         @ 006c7618  body=35, callers=0
//   SetUserIntValue                                              @ 006c7488  body=35, callers=0
//   SetUserIntValueInd                                           @ 006c75c8  body=35, callers=0
//   SetUserProfileCustomsRoot                                    @ 006c858c  body=20, callers=0
//   SetUserValue                                                 @ 006c7440  body=35, callers=0
//   SetUserValueInd                                              @ 006c7560  body=35, callers=0
//   UserCreateProfile                                            @ 006c7700  body=63, callers=0
//   UserDeleteProfile                                            @ 006c77e4  body=63, callers=0
//   UserExecuteState                                             @ 006c7680  body=112, callers=0
//   UserGetProfileCustomByIndex                                  @ 006c8410  body=32, callers=0
//   UserGetProfileCustomDateByIndex                              @ 006c849c  body=122, callers=0
//   UserGetProfileCustomFilePathByIndex                          @ 006c8430  body=93, callers=0
//   UserGetProfileCustomsCount                                   @ 006c83fc  body=20, callers=0
//   UserGetProfileFileNameByIndex                                @ 006c80bc  body=124, callers=0
//   UserGetProfileName                                           @ 006c807c  body=32, callers=0
//   UserGetProfileNameByIndex                                    @ 006c809c  body=32, callers=0
//   UserGetProfileReplayByIndex                                  @ 006c82d0  body=32, callers=0
//   UserGetProfileReplayDateByIndex                              @ 006c835c  body=122, callers=0
//   UserGetProfileReplayFilePathByIndex                          @ 006c82f0  body=93, callers=0
//   UserGetProfileReplaysCount                                   @ 006c82bc  body=20, callers=0
//   UserGetProfileSaveByIndex                                    @ 006c8190  body=32, callers=0
//   UserGetProfileSaveDateByIndex                                @ 006c821c  body=122, callers=0
//   UserGetProfileSaveFilePathByIndex                            @ 006c81b0  body=93, callers=0
//   UserGetProfileSavesCount                                     @ 006c817c  body=20, callers=0
//   UserGetProfilesCount                                         @ 006c8168  body=20, callers=0
//   UserProfileCustomIndex                                       @ 006c805c  body=29, callers=0
//   UserProfileDeleteCustom                                      @ 006c7fdc  body=101, callers=0
//   UserProfileDeleteMap                                         @ 006c7b08  body=101, callers=0
//   UserProfileDeleteReplay                                      @ 006c7d00  body=101, callers=0
//   UserProfileLoadCustom                                        @ 006c7da0  body=104, callers=0
//   UserProfileLoadMap                                           @ 006c78cc  body=104, callers=0
//   UserProfileLoadReplay                                        @ 006c7ba8  body=104, callers=0
//   UserProfileRefreshCustomsList                                @ 006c8564  body=20, callers=0
//   UserProfileRefreshProfilesList                               @ 006c8578  body=20, callers=0
//   UserProfileRefreshReplaysList                                @ 006c8550  body=20, callers=0
//   UserProfileRefreshSavesList                                  @ 006c853c  body=20, callers=0
//   UserProfileReplayIndex                                       @ 006c7d80  body=29, callers=0
//   UserProfileSaveCustom                                        @ 006c7e14  body=199, callers=0
//   UserProfileSaveCustomExt                                     @ 006c7ef8  body=200, callers=0
//   UserProfileSaveMap                                           @ 006c7940  body=199, callers=0
//   UserProfileSaveMapExt                                        @ 006c7a24  body=200, callers=0
//   UserProfileSaveMapIndex                                      @ 006c7b88  body=29, callers=0
//   UserProfileSaveReplay                                        @ 006c7c1c  body=202, callers=0
//   UserRenameProfile                                            @ 006c7798  body=63, callers=0
//   UserSaveProfile                                              @ 006c7830  body=62, callers=0
//   UserSaveProfileExt                                           @ 006c787c  body=66, callers=0
//   UserSelectProfile                                            @ 006c774c  body=63, callers=0
//   UserStretchGroupsCopyToTemporary                             @ 006ab7b0  body=23, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006ab734
// name:      DeleteUserStretchGroupByGroupHandle
// signature: DWS-native: procedure DeleteUserStretchGroupByGroupHandle(grhandle: Integer)
// body_size: 122
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_0079af38, FUN_0079af6c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DeleteUserStretchGroupByGroupHandle(grhandle: Integer) */

void __stdcall DeleteUserStretchGroupByGroupHandle(int grhandle)

{
  int *piVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_0079af6c(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x68) + 0x130));
    if (-1 < iVar4 + -1) {
      iVar6 = 0;
      do {
        iVar5 = GetDMScriptRoot();
        iVar5 = FUN_0079af38(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x68) + 0x130),iVar6)
        ;
        if (iVar3 == iVar5) {
          iVar3 = GetDMScriptRoot();
          piVar1 = *(int **)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x68) + 0x130);
          (**(code **)(*piVar1 + 0x10))(piVar1,iVar6);
          return;
        }
        iVar6 = iVar6 + 1;
        iVar4 = iVar4 + -1;
      } while (iVar4 != 0);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c751c
// name:      GetUserBoolValue
// signature: DWS-native: function GetUserBoolValue(const key: String): Boolean
// body_size: 32
// callers (0): (none)
// callees (2): FUN_0086414c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUserBoolValue(const key: String): Boolean */

bool __stdcall GetUserBoolValue(char *key)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_0086414c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 400) + 0x1c),key);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006c763c
// name:      GetUserBoolValueInd
// signature: DWS-native: function GetUserBoolValueInd(index: Integer): Boolean
// body_size: 32
// callers (0): (none)
// callees (2): FUN_008643a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUserBoolValueInd(index: Integer): Boolean */

bool __stdcall GetUserBoolValueInd(int index)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_008643a8(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 400) + 0x1c),index);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006c74f0
// name:      GetUserFloatValue
// signature: DWS-native: function GetUserFloatValue(const key: String): Float
// body_size: 41
// callers (0): (none)
// callees (2): FUN_00863fdc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUserFloatValue(const key: String): Float */

float __stdcall GetUserFloatValue(char *key)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00863fdc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c),key);
  return fVar2;
}


// ====================================================================== //
// addr:      006c75ec
// name:      GetUserFloatValueInd
// signature: DWS-native: function GetUserFloatValueInd(index: Integer): Float
// body_size: 41
// callers (0): (none)
// callees (2): FUN_00864238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUserFloatValueInd(index: Integer): Float */

float __stdcall GetUserFloatValueInd(int index)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00864238(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c),index);
  return fVar2;
}


// ====================================================================== //
// addr:      006c74ac
// name:      GetUserIntValue
// signature: DWS-native: function GetUserIntValue(const key: String): Integer
// body_size: 32
// callers (0): (none)
// callees (2): FUN_0086409c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUserIntValue(const key: String): Integer */

int __stdcall GetUserIntValue(char *key)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0086409c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c),key);
  return iVar1;
}


// ====================================================================== //
// addr:      006c75a8
// name:      GetUserIntValueInd
// signature: DWS-native: function GetUserIntValueInd(index: Integer): Integer
// body_size: 32
// callers (0): (none)
// callees (2): FUN_008642f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUserIntValueInd(index: Integer): Integer */

int __stdcall GetUserIntValueInd(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_008642f8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c),index);
  return iVar1;
}


// ====================================================================== //
// addr:      006c85a0
// name:      GetUserProfileCustomsRoot
// signature: DWS-native: function GetUserProfileCustomsRoot: String
// body_size: 23
// callers (0): (none)
// callees (1): FUN_00405454
// ====================================================================== //


/* DWS-native: function GetUserProfileCustomsRoot: String */

char * __stdcall GetUserProfileCustomsRoot(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)PTR_PTR_008fbf50);
  return pcVar1;
}


// ====================================================================== //
// addr:      006c85b8
// name:      GetUserProfileStateMachineHandle
// signature: DWS-native: function GetUserProfileStateMachineHandle: Integer
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUserProfileStateMachineHandle: Integer */

int __stdcall GetUserProfileStateMachineHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c);
}


// ====================================================================== //
// addr:      006ab5fc
// name:      GetUserStretchGroupByIndex
// signature: DWS-native: function GetUserStretchGroupByIndex(index: integer): Integer
// body_size: 81
// callers (0): (none)
// callees (4): FUN_0079ac88, FUN_0079af6c, FUN_007b03c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUserStretchGroupByIndex(index: integer): Integer */

int __stdcall GetUserStretchGroupByIndex(int index)

{
  int iVar1;
  
  if (-1 < index) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0079af6c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x130));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_0079ac88(*(undefined4 *)
                            (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x130) + 4),index);
      iVar1 = FUN_007b03c0(*(undefined4 *)(iVar1 + 4));
      return iVar1;
    }
  }
  return 0;
}


// ====================================================================== //
// addr:      006ab5e4
// name:      GetUserStretchGroupsCount
// signature: DWS-native: function GetUserStretchGroupsCount: Integer
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0079af6c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUserStretchGroupsCount: Integer */

int __stdcall GetUserStretchGroupsCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0079af6c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x130));
  return iVar1;
}


// ====================================================================== //
// addr:      006ab69c
// name:      GetUserStretchIntCoordByIndex
// signature: DWS-native: procedure GetUserStretchIntCoordByIndex(index: integer; var x,y,z: Float)
// body_size: 151
// callers (0): (none)
// callees (3): FUN_0079ac88, FUN_0079af6c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetUserStretchIntCoordByIndex(index: integer; var x,y,z: Float) */

void __stdcall GetUserStretchIntCoordByIndex(int index,float *x,float y,float z)

{
  int iVar1;
  
  if (-1 < index) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0079af6c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x130));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_0079ac88(*(undefined4 *)
                            (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x130) + 4),index);
      *x = *(float *)(iVar1 + 0x58);
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_0079ac88(*(undefined4 *)
                            (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x130) + 4),index);
      *(undefined4 *)y = *(undefined4 *)(iVar1 + 0x5c);
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_0079ac88(*(undefined4 *)
                            (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x130) + 4),index);
      *(undefined4 *)z = *(undefined4 *)(iVar1 + 0x60);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006ab650
// name:      GetUserStretchIntGameObjectHandleByIndex
// signature: DWS-native: function GetUserStretchIntGameObjectHandleByIndex(index: integer): Integer
// body_size: 76
// callers (0): (none)
// callees (3): FUN_0079ac88, FUN_0079af6c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUserStretchIntGameObjectHandleByIndex(index: integer): Integer */

int __stdcall GetUserStretchIntGameObjectHandleByIndex(int index)

{
  int iVar1;
  
  if (-1 < index) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0079af6c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x130));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_0079ac88(*(undefined4 *)
                            (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x130) + 4),index);
      return *(int *)(iVar1 + 0x54);
    }
  }
  return 0;
}


// ====================================================================== //
// addr:      006c7464
// name:      GetUserValue
// signature: DWS-native: function GetUserValue(const key: String): String
// body_size: 35
// callers (0): (none)
// callees (2): FUN_00863fb4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUserValue(const key: String): String */

char * __stdcall GetUserValue(char *key)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00863fb4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c),
                                in_stack_00000008,key);
  return pcVar2;
}


// ====================================================================== //
// addr:      006c7584
// name:      GetUserValueInd
// signature: DWS-native: function GetUserValueInd(index: Integer): String
// body_size: 35
// callers (0): (none)
// callees (2): FUN_00864210, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUserValueInd(index: Integer): String */

char * __stdcall GetUserValueInd(int index)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00864210(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c),
                                in_stack_00000008,index);
  return pcVar2;
}


// ====================================================================== //
// addr:      006c753c
// name:      SetUserBoolValue
// signature: DWS-native: procedure SetUserBoolValue(const key: String; value: Boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_008641d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetUserBoolValue(const key: String; value: Boolean) */

void __stdcall SetUserBoolValue(char *key,bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_008641d8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c),key,value);
  return;
}


// ====================================================================== //
// addr:      006c765c
// name:      SetUserBoolValueInd
// signature: DWS-native: procedure SetUserBoolValueInd(index: Integer; value: Boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_0086444c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetUserBoolValueInd(index: Integer; value: Boolean) */

void __stdcall SetUserBoolValueInd(int index,bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0086444c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c),index,value);
  return;
}


// ====================================================================== //
// addr:      006c74cc
// name:      SetUserFloatValue
// signature: DWS-native: procedure SetUserFloatValue(const key: String; value: Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_00864040, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetUserFloatValue(const key: String; value: Float) */

void __stdcall SetUserFloatValue(char *key,float value)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  FUN_00864040(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c),key,extraout_ECX,value
              );
  return;
}


// ====================================================================== //
// addr:      006c7618
// name:      SetUserFloatValueInd
// signature: DWS-native: procedure SetUserFloatValueInd(index: Integer; value: Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_0086429c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetUserFloatValueInd(index: Integer; value: Float) */

void __stdcall SetUserFloatValueInd(int index,float value)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  FUN_0086429c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c),index,extraout_ECX,
               value);
  return;
}


// ====================================================================== //
// addr:      006c7488
// name:      SetUserIntValue
// signature: DWS-native: procedure SetUserIntValue(const key: String; value: Integer)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_008640f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetUserIntValue(const key: String; value: Integer) */

void __stdcall SetUserIntValue(char *key,int value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_008640f4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c),key,value);
  return;
}


// ====================================================================== //
// addr:      006c75c8
// name:      SetUserIntValueInd
// signature: DWS-native: procedure SetUserIntValueInd(index: Integer; value: Integer)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_00864350, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetUserIntValueInd(index: Integer; value: Integer) */

void __stdcall SetUserIntValueInd(int index,int value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00864350(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c),index,value);
  return;
}


// ====================================================================== //
// addr:      006c858c
// name:      SetUserProfileCustomsRoot
// signature: DWS-native: procedure SetUserProfileCustomsRoot(const customsroot: String)
// body_size: 20
// callers (0): (none)
// callees (1): FUN_00405454
// ====================================================================== //


/* DWS-native: procedure SetUserProfileCustomsRoot(const customsroot: String) */

void __stdcall SetUserProfileCustomsRoot(char *customsroot)

{
  FUN_00405454(PTR_PTR_008fbf50,customsroot);
  return;
}


// ====================================================================== //
// addr:      006c7440
// name:      SetUserValue
// signature: DWS-native: procedure SetUserValue(const key: String; const value: String)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_00863fd0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetUserValue(const key: String; const value: String) */

void __stdcall SetUserValue(char *key,char *value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00863fd0(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c),key,value);
  return;
}


// ====================================================================== //
// addr:      006c7560
// name:      SetUserValueInd
// signature: DWS-native: procedure SetUserValueInd(index: Integer; const value: String)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_0086422c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetUserValueInd(index: Integer; const value: String) */

void __stdcall SetUserValueInd(int index,char *value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0086422c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 0x1c),index,value);
  return;
}


// ====================================================================== //
// addr:      006c7700
// name:      UserCreateProfile
// signature: DWS-native: function UserCreateProfile(const aname: String): Boolean
// body_size: 63
// callers (0): (none)
// callees (2): FUN_00737548, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserCreateProfile(const aname: String): Boolean */

bool __stdcall UserCreateProfile(char *aname)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c7736;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_00737548(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 400),aname);
  *in_FS_OFFSET = uStack_1c;
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006c77e4
// name:      UserDeleteProfile
// signature: DWS-native: function UserDeleteProfile(const aname: String): Boolean
// body_size: 63
// callers (0): (none)
// callees (2): FUN_007377e4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserDeleteProfile(const aname: String): Boolean */

bool __stdcall UserDeleteProfile(char *aname)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c781a;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_007377e4(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 400),aname);
  *in_FS_OFFSET = uStack_1c;
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006c7680
// name:      UserExecuteState
// signature: DWS-native: procedure UserExecuteState(const state: String)
// body_size: 112
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405498, FUN_008638e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserExecuteState(const state: String) */

void __stdcall UserExecuteState(char *state)

{
  undefined4 uVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_006c76f0;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  FUN_00405498(&local_8,state);
  iVar3 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400);
  iVar3 = GetDMScriptRoot();
  *(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 400) + 0x1c) + 0x10) = uVar1;
  iVar3 = GetDMScriptRoot();
  FUN_008638e0(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 400) + 0x1c),local_8);
  puVar2 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006c76f7;
  puStack_14 = (undefined1 *)0x6c76ef;
  FUN_00405400(&local_8,uStack_18,puVar2);
  return;
}


// ====================================================================== //
// addr:      006c8410
// name:      UserGetProfileCustomByIndex
// signature: DWS-native: function UserGetProfileCustomByIndex(aindex: Integer): String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00737ef4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileCustomByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileCustomByIndex(int aindex)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00737ef4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400),in_stack_00000008,
                                aindex);
  return pcVar2;
}


// ====================================================================== //
// addr:      006c849c
// name:      UserGetProfileCustomDateByIndex
// signature: DWS-native: function UserGetProfileCustomDateByIndex(aindex: Integer): String
// body_size: 122
// callers (0): (none)
// callees (7): FUN_00405424, FUN_0040ce48, FUN_0040d560, FUN_0040fc98, FUN_00737ef4, FUN_00738908, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileCustomDateByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileCustomDateByIndex(int aindex)

{
  undefined4 uVar1;
  undefined1 *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_18 = &LAB_006c8516;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar3 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400);
  FUN_00737ef4(uVar1,in_stack_00000008,&local_c);
  FUN_00738908(uVar1,local_c,&local_8);
  FUN_0040ce48(local_8);
  FUN_0040d560();
  FUN_0040fc98("dd/mm/yy hh:nn",aindex);
  puVar2 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006c851d;
  puStack_18 = (undefined1 *)0x6c8515;
  pcVar4 = (char *)FUN_00405424(&local_c,2,puVar2);
  return pcVar4;
}


// ====================================================================== //
// addr:      006c8430
// name:      UserGetProfileCustomFilePathByIndex
// signature: DWS-native: function UserGetProfileCustomFilePathByIndex(aindex: Integer): String
// body_size: 93
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00737ef4, FUN_00738908, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileCustomFilePathByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileCustomFilePathByIndex(int aindex)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_006c848d;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  iVar3 = GetDMScriptRoot();
  FUN_00737ef4(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),in_stack_00000008,&local_8);
  uVar2 = local_8;
  iVar3 = GetDMScriptRoot();
  FUN_00738908(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),uVar2,aindex);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006c8494;
  puStack_10 = (undefined1 *)0x6c848c;
  pcVar4 = (char *)FUN_00405400(&local_8,uStack_14,puVar1);
  return pcVar4;
}


// ====================================================================== //
// addr:      006c83fc
// name:      UserGetProfileCustomsCount
// signature: DWS-native: function UserGetProfileCustomsCount: Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00737e3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileCustomsCount: Integer */

int __stdcall UserGetProfileCustomsCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00737e3c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400));
  return iVar1;
}


// ====================================================================== //
// addr:      006c80bc
// name:      UserGetProfileFileNameByIndex
// signature: DWS-native: function UserGetProfileFileNameByIndex(aindex: Integer): String
// body_size: 124
// callers (0): (none)
// callees (5): FUN_00405424, FUN_00405780, FUN_00737498, FUN_007384ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileFileNameByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileFileNameByIndex(int aindex)

{
  int iVar1;
  char *pcVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uVar3;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_14 = &LAB_006c8138;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  iVar1 = GetDMScriptRoot();
  FUN_00737498(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400),&local_8);
  uVar3 = local_8;
  iVar1 = GetDMScriptRoot();
  FUN_007384ac(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400),in_stack_00000008,&local_c,uVar3);
  uVar3 = local_c;
  FUN_00405780(aindex,4);
  *in_FS_OFFSET = "profile.cfg";
  pcVar2 = (char *)FUN_00405424(&local_c,2,uVar3,&LAB_006c813f);
  return pcVar2;
}


// ====================================================================== //
// addr:      006c807c
// name:      UserGetProfileName
// signature: DWS-native: function UserGetProfileName: String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileName: String */

char * __stdcall UserGetProfileName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 400) + 4));
  return pcVar2;
}


// ====================================================================== //
// addr:      006c809c
// name:      UserGetProfileNameByIndex
// signature: DWS-native: function UserGetProfileNameByIndex(aindex: Integer): String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_007384ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileNameByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileNameByIndex(int aindex)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_007384ac(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400),in_stack_00000008,
                                aindex);
  return pcVar2;
}


// ====================================================================== //
// addr:      006c82d0
// name:      UserGetProfileReplayByIndex
// signature: DWS-native: function UserGetProfileReplayByIndex(aindex: Integer): String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00737d78, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileReplayByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileReplayByIndex(int aindex)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00737d78(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400),in_stack_00000008,
                                aindex);
  return pcVar2;
}


// ====================================================================== //
// addr:      006c835c
// name:      UserGetProfileReplayDateByIndex
// signature: DWS-native: function UserGetProfileReplayDateByIndex(aindex: Integer): String
// body_size: 122
// callers (0): (none)
// callees (7): FUN_00405424, FUN_0040ce48, FUN_0040d560, FUN_0040fc98, FUN_00737d78, FUN_00738834, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileReplayDateByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileReplayDateByIndex(int aindex)

{
  undefined4 uVar1;
  undefined1 *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_18 = &LAB_006c83d6;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar3 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400);
  FUN_00737d78(uVar1,in_stack_00000008,&local_c);
  FUN_00738834(uVar1,local_c,&local_8);
  FUN_0040ce48(local_8);
  FUN_0040d560();
  FUN_0040fc98("dd/mm/yy hh:nn",aindex);
  puVar2 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006c83dd;
  puStack_18 = (undefined1 *)0x6c83d5;
  pcVar4 = (char *)FUN_00405424(&local_c,2,puVar2);
  return pcVar4;
}


// ====================================================================== //
// addr:      006c82f0
// name:      UserGetProfileReplayFilePathByIndex
// signature: DWS-native: function UserGetProfileReplayFilePathByIndex(aindex: Integer): String
// body_size: 93
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00737d78, FUN_00738834, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileReplayFilePathByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileReplayFilePathByIndex(int aindex)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_006c834d;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  iVar3 = GetDMScriptRoot();
  FUN_00737d78(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),in_stack_00000008,&local_8);
  uVar2 = local_8;
  iVar3 = GetDMScriptRoot();
  FUN_00738834(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),uVar2,aindex);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006c8354;
  puStack_10 = (undefined1 *)0x6c834c;
  pcVar4 = (char *)FUN_00405400(&local_8,uStack_14,puVar1);
  return pcVar4;
}


// ====================================================================== //
// addr:      006c82bc
// name:      UserGetProfileReplaysCount
// signature: DWS-native: function UserGetProfileReplaysCount: Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00737cc0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileReplaysCount: Integer */

int __stdcall UserGetProfileReplaysCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00737cc0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400));
  return iVar1;
}


// ====================================================================== //
// addr:      006c8190
// name:      UserGetProfileSaveByIndex
// signature: DWS-native: function UserGetProfileSaveByIndex(aindex: Integer): String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00737fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileSaveByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileSaveByIndex(int aindex)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00737fb8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400),in_stack_00000008,
                                aindex);
  return pcVar2;
}


// ====================================================================== //
// addr:      006c821c
// name:      UserGetProfileSaveDateByIndex
// signature: DWS-native: function UserGetProfileSaveDateByIndex(aindex: Integer): String
// body_size: 122
// callers (0): (none)
// callees (7): FUN_00405424, FUN_0040ce48, FUN_0040d560, FUN_0040fc98, FUN_00737fb8, FUN_00738764, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileSaveDateByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileSaveDateByIndex(int aindex)

{
  undefined4 uVar1;
  undefined1 *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_18 = &LAB_006c8296;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar3 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400);
  FUN_00737fb8(uVar1,in_stack_00000008,&local_c);
  FUN_00738764(uVar1,local_c,&local_8);
  FUN_0040ce48(local_8);
  FUN_0040d560();
  FUN_0040fc98("dd/mm/yy hh:nn",aindex);
  puVar2 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006c829d;
  puStack_18 = (undefined1 *)0x6c8295;
  pcVar4 = (char *)FUN_00405424(&local_c,2,puVar2);
  return pcVar4;
}


// ====================================================================== //
// addr:      006c81b0
// name:      UserGetProfileSaveFilePathByIndex
// signature: DWS-native: function UserGetProfileSaveFilePathByIndex(aindex: Integer): String
// body_size: 93
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00737fb8, FUN_00738764, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileSaveFilePathByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileSaveFilePathByIndex(int aindex)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_006c820d;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  iVar3 = GetDMScriptRoot();
  FUN_00737fb8(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),in_stack_00000008,&local_8);
  uVar2 = local_8;
  iVar3 = GetDMScriptRoot();
  FUN_00738764(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),uVar2,aindex);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006c8214;
  puStack_10 = (undefined1 *)0x6c820c;
  pcVar4 = (char *)FUN_00405400(&local_8,uStack_14,puVar1);
  return pcVar4;
}


// ====================================================================== //
// addr:      006c817c
// name:      UserGetProfileSavesCount
// signature: DWS-native: function UserGetProfileSavesCount: Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00738128, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfileSavesCount: Integer */

int __stdcall UserGetProfileSavesCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00738128(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400));
  return iVar1;
}


// ====================================================================== //
// addr:      006c8168
// name:      UserGetProfilesCount
// signature: DWS-native: function UserGetProfilesCount: Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00738538, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserGetProfilesCount: Integer */

int __stdcall UserGetProfilesCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00738538(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400));
  return iVar1;
}


// ====================================================================== //
// addr:      006c805c
// name:      UserProfileCustomIndex
// signature: DWS-native: function UserProfileCustomIndex(const aname: String): Integer
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00737e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserProfileCustomIndex(const aname: String): Integer */

int __stdcall UserProfileCustomIndex(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00737e48(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400),aname);
  return iVar1;
}


// ====================================================================== //
// addr:      006c7fdc
// name:      UserProfileDeleteCustom
// signature: DWS-native: procedure UserProfileDeleteCustom(const aname: String)
// body_size: 101
// callers (0): (none)
// callees (4): FUN_00405400, FUN_0040cfe0, FUN_00738908, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileDeleteCustom(const aname: String) */

void __stdcall UserProfileDeleteCustom(char *aname)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  puStack_1c = &LAB_006c804b;
  local_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_20;
  puStack_28 = &LAB_006c802b;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  iVar2 = GetDMScriptRoot();
  FUN_00738908(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 400),aname,&local_8);
  FUN_0040cfe0(local_8);
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_2c;
  *in_FS_OFFSET = local_20;
  puStack_18 = &LAB_006c8052;
  puStack_1c = (undefined1 *)0x6c804a;
  FUN_00405400(&local_8,local_20,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c7b08
// name:      UserProfileDeleteMap
// signature: DWS-native: procedure UserProfileDeleteMap(const aname: String)
// body_size: 101
// callers (0): (none)
// callees (4): FUN_00405400, FUN_0040cfe0, FUN_00738764, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileDeleteMap(const aname: String) */

void __stdcall UserProfileDeleteMap(char *aname)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  puStack_1c = &LAB_006c7b77;
  local_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_20;
  puStack_28 = &LAB_006c7b57;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  iVar2 = GetDMScriptRoot();
  FUN_00738764(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 400),aname,&local_8);
  FUN_0040cfe0(local_8);
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_2c;
  *in_FS_OFFSET = local_20;
  puStack_18 = &LAB_006c7b7e;
  puStack_1c = (undefined1 *)0x6c7b76;
  FUN_00405400(&local_8,local_20,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c7d00
// name:      UserProfileDeleteReplay
// signature: DWS-native: procedure UserProfileDeleteReplay(const aname: String)
// body_size: 101
// callers (0): (none)
// callees (4): FUN_00405400, FUN_0040cfe0, FUN_00738834, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileDeleteReplay(const aname: String) */

void __stdcall UserProfileDeleteReplay(char *aname)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  puStack_1c = &LAB_006c7d6f;
  local_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_20;
  puStack_28 = &LAB_006c7d4f;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  iVar2 = GetDMScriptRoot();
  FUN_00738834(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 400),aname,&local_8);
  FUN_0040cfe0(local_8);
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_2c;
  *in_FS_OFFSET = local_20;
  puStack_18 = &LAB_006c7d76;
  puStack_1c = (undefined1 *)0x6c7d6e;
  FUN_00405400(&local_8,local_20,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c7da0
// name:      UserProfileLoadCustom
// signature: DWS-native: procedure UserProfileLoadCustom(const aname: String)
// body_size: 104
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00738908, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileLoadCustom(const aname: String) */

void __stdcall UserProfileLoadCustom(char *aname)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_006c7e08;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  iVar2 = GetDMScriptRoot();
  iVar2 = *(int *)(iVar2 + 0x4c);
  iVar3 = GetDMScriptRoot();
  FUN_00738908(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),aname,&local_8);
  FUN_00405454(iVar2 + 0xec,local_8);
  iVar2 = GetDMScriptRoot();
  puVar1 = puStack_c;
  *(undefined1 *)(*(int *)(iVar2 + 0x4c) + 0xea) = 1;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006c7e0f;
  puStack_10 = (undefined1 *)0x6c7e07;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c78cc
// name:      UserProfileLoadMap
// signature: DWS-native: procedure UserProfileLoadMap(const aname: String)
// body_size: 104
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00738764, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileLoadMap(const aname: String) */

void __stdcall UserProfileLoadMap(char *aname)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_006c7934;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  iVar2 = GetDMScriptRoot();
  iVar2 = *(int *)(iVar2 + 0x4c);
  iVar3 = GetDMScriptRoot();
  FUN_00738764(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),aname,&local_8);
  FUN_00405454(iVar2 + 0xec,local_8);
  iVar2 = GetDMScriptRoot();
  puVar1 = puStack_c;
  *(undefined1 *)(*(int *)(iVar2 + 0x4c) + 0xea) = 1;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006c793b;
  puStack_10 = (undefined1 *)0x6c7933;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c7ba8
// name:      UserProfileLoadReplay
// signature: DWS-native: procedure UserProfileLoadReplay(const aname: String)
// body_size: 104
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00738834, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileLoadReplay(const aname: String) */

void __stdcall UserProfileLoadReplay(char *aname)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_006c7c10;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  iVar2 = GetDMScriptRoot();
  iVar2 = *(int *)(iVar2 + 0x4c);
  iVar3 = GetDMScriptRoot();
  FUN_00738834(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),aname,&local_8);
  FUN_00405454(iVar2 + 0xec,local_8);
  iVar2 = GetDMScriptRoot();
  puVar1 = puStack_c;
  *(undefined1 *)(*(int *)(iVar2 + 0x4c) + 0xea) = 1;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006c7c17;
  puStack_10 = (undefined1 *)0x6c7c0f;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c8564
// name:      UserProfileRefreshCustomsList
// signature: DWS-native: procedure UserProfileRefreshCustomsList
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00738390, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileRefreshCustomsList */

void __stdcall UserProfileRefreshCustomsList(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00738390(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400));
  return;
}


// ====================================================================== //
// addr:      006c8578
// name:      UserProfileRefreshProfilesList
// signature: DWS-native: procedure UserProfileRefreshProfilesList
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00738544, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileRefreshProfilesList */

void __stdcall UserProfileRefreshProfilesList(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00738544(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400));
  return;
}


// ====================================================================== //
// addr:      006c8550
// name:      UserProfileRefreshReplaysList
// signature: DWS-native: procedure UserProfileRefreshReplaysList
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00738260, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileRefreshReplaysList */

void __stdcall UserProfileRefreshReplaysList(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00738260(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400));
  return;
}


// ====================================================================== //
// addr:      006c853c
// name:      UserProfileRefreshSavesList
// signature: DWS-native: procedure UserProfileRefreshSavesList
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00738134, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileRefreshSavesList */

void __stdcall UserProfileRefreshSavesList(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00738134(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400));
  return;
}


// ====================================================================== //
// addr:      006c7d80
// name:      UserProfileReplayIndex
// signature: DWS-native: function UserProfileReplayIndex(const aname: String): Integer
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00737ccc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserProfileReplayIndex(const aname: String): Integer */

int __stdcall UserProfileReplayIndex(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00737ccc(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400),aname);
  return iVar1;
}


// ====================================================================== //
// addr:      006c7e14
// name:      UserProfileSaveCustom
// signature: DWS-native: procedure UserProfileSaveCustom(const aname: String)
// body_size: 199
// callers (0): (none)
// callees (8): FUN_00405424, FUN_0040d0a4, FUN_004c322c, FUN_0071228c, FUN_00712e88, FUN_00738390, FUN_00738908, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileSaveCustom(const aname: String) */

void __stdcall UserProfileSaveCustom(char *aname)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  puStack_2c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  puStack_24 = &LAB_006c7ee5;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  puStack_30 = &LAB_006c7ec0;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  iVar3 = GetDMScriptRoot();
  FUN_00738908(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),aname,&local_c);
  FUN_0040d0a4(local_c,&local_8);
  FUN_004c322c(local_8);
  iVar3 = GetDMScriptRoot();
  FUN_00712e88(*(undefined4 *)(iVar3 + 0x4c),1);
  iVar3 = GetDMScriptRoot();
  FUN_00738908(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),aname,&local_10);
  uVar2 = local_10;
  iVar3 = GetDMScriptRoot();
  FUN_0071228c(*(undefined4 *)(iVar3 + 0x4c),uVar2);
  iVar3 = GetDMScriptRoot();
  FUN_00738390(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400));
  puVar1 = puStack_20;
  *in_FS_OFFSET = uStack_34;
  *in_FS_OFFSET = local_28;
  puStack_20 = &LAB_006c7eec;
  puStack_24 = (undefined1 *)0x6c7ee4;
  FUN_00405424(&local_10,3,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c7ef8
// name:      UserProfileSaveCustomExt
// signature: DWS-native: procedure UserProfileSaveCustomExt(const filename: String; hidegui: Boolean)
// body_size: 200
// callers (0): (none)
// callees (8): FUN_00405424, FUN_0040d0a4, FUN_004c322c, FUN_0071228c, FUN_00712e88, FUN_00738390, FUN_00738908, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileSaveCustomExt(const filename: String; hidegui: Boolean) */

void __stdcall UserProfileSaveCustomExt(char *filename,bool hidegui)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  puStack_2c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  puStack_24 = &LAB_006c7fca;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  puStack_30 = &LAB_006c7fa5;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  iVar3 = GetDMScriptRoot();
  FUN_00738908(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),filename,&local_c);
  FUN_0040d0a4(local_c,&local_8);
  FUN_004c322c(local_8);
  iVar3 = GetDMScriptRoot();
  FUN_00712e88(*(undefined4 *)(iVar3 + 0x4c),hidegui);
  iVar3 = GetDMScriptRoot();
  FUN_00738908(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),filename,&local_10);
  uVar2 = local_10;
  iVar3 = GetDMScriptRoot();
  FUN_0071228c(*(undefined4 *)(iVar3 + 0x4c),uVar2);
  iVar3 = GetDMScriptRoot();
  FUN_00738390(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400));
  puVar1 = puStack_20;
  *in_FS_OFFSET = uStack_34;
  *in_FS_OFFSET = local_28;
  puStack_20 = &LAB_006c7fd1;
  puStack_24 = (undefined1 *)0x6c7fc9;
  FUN_00405424(&local_10,3,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c7940
// name:      UserProfileSaveMap
// signature: DWS-native: procedure UserProfileSaveMap(const aname: String)
// body_size: 199
// callers (0): (none)
// callees (8): FUN_00405424, FUN_0040d0a4, FUN_004c322c, FUN_0071228c, FUN_00712e88, FUN_00738134, FUN_00738764, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileSaveMap(const aname: String) */

void __stdcall UserProfileSaveMap(char *aname)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  puStack_2c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  puStack_24 = &LAB_006c7a11;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  puStack_30 = &LAB_006c79ec;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  iVar3 = GetDMScriptRoot();
  FUN_00738764(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),aname,&local_c);
  FUN_0040d0a4(local_c,&local_8);
  FUN_004c322c(local_8);
  iVar3 = GetDMScriptRoot();
  FUN_00712e88(*(undefined4 *)(iVar3 + 0x4c),1);
  iVar3 = GetDMScriptRoot();
  FUN_00738764(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),aname,&local_10);
  uVar2 = local_10;
  iVar3 = GetDMScriptRoot();
  FUN_0071228c(*(undefined4 *)(iVar3 + 0x4c),uVar2);
  iVar3 = GetDMScriptRoot();
  FUN_00738134(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400));
  puVar1 = puStack_20;
  *in_FS_OFFSET = uStack_34;
  *in_FS_OFFSET = local_28;
  puStack_20 = &LAB_006c7a18;
  puStack_24 = (undefined1 *)0x6c7a10;
  FUN_00405424(&local_10,3,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c7a24
// name:      UserProfileSaveMapExt
// signature: DWS-native: procedure UserProfileSaveMapExt(const filename: String; const hidegui: Boolean)
// body_size: 200
// callers (0): (none)
// callees (8): FUN_00405424, FUN_0040d0a4, FUN_004c322c, FUN_0071228c, FUN_00712e88, FUN_00738134, FUN_00738764, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileSaveMapExt(const filename: String; const hidegui: Boolean) */

void __stdcall UserProfileSaveMapExt(char *filename,bool hidegui)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  puStack_2c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  puStack_24 = &LAB_006c7af6;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  puStack_30 = &LAB_006c7ad1;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  iVar3 = GetDMScriptRoot();
  FUN_00738764(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),filename,&local_c);
  FUN_0040d0a4(local_c,&local_8);
  FUN_004c322c(local_8);
  iVar3 = GetDMScriptRoot();
  FUN_00712e88(*(undefined4 *)(iVar3 + 0x4c),hidegui);
  iVar3 = GetDMScriptRoot();
  FUN_00738764(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),filename,&local_10);
  uVar2 = local_10;
  iVar3 = GetDMScriptRoot();
  FUN_0071228c(*(undefined4 *)(iVar3 + 0x4c),uVar2);
  iVar3 = GetDMScriptRoot();
  FUN_00738134(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400));
  puVar1 = puStack_20;
  *in_FS_OFFSET = uStack_34;
  *in_FS_OFFSET = local_28;
  puStack_20 = &LAB_006c7afd;
  puStack_24 = (undefined1 *)0x6c7af5;
  FUN_00405424(&local_10,3,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c7b88
// name:      UserProfileSaveMapIndex
// signature: DWS-native: function UserProfileSaveMapIndex(const aname: String): Integer
// body_size: 29
// callers (0): (none)
// callees (2): FUN_0073807c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserProfileSaveMapIndex(const aname: String): Integer */

int __stdcall UserProfileSaveMapIndex(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073807c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400),aname);
  return iVar1;
}


// ====================================================================== //
// addr:      006c7c1c
// name:      UserProfileSaveReplay
// signature: DWS-native: procedure UserProfileSaveReplay(const aname: String; const sorignmap: String)
// body_size: 202
// callers (0): (none)
// callees (8): FUN_00405424, FUN_0040d0a4, FUN_004c322c, FUN_00712e88, FUN_007145d4, FUN_00738260, FUN_00738834, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserProfileSaveReplay(const aname: String; const sorignmap: String) */

void __stdcall UserProfileSaveReplay(char *aname,char *sorignmap)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  puStack_2c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  puStack_24 = &LAB_006c7cf0;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  puStack_30 = &LAB_006c7ccb;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  iVar3 = GetDMScriptRoot();
  FUN_00738834(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),aname,&local_c);
  FUN_0040d0a4(local_c,&local_8);
  FUN_004c322c(local_8);
  iVar3 = GetDMScriptRoot();
  FUN_00712e88(*(undefined4 *)(iVar3 + 0x4c),1);
  iVar3 = GetDMScriptRoot();
  FUN_00738834(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400),aname,&local_10);
  uVar2 = local_10;
  iVar3 = GetDMScriptRoot();
  FUN_007145d4(*(undefined4 *)(iVar3 + 0x4c),uVar2,sorignmap);
  iVar3 = GetDMScriptRoot();
  FUN_00738260(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 400));
  puVar1 = puStack_20;
  *in_FS_OFFSET = uStack_34;
  *in_FS_OFFSET = local_28;
  puStack_20 = &LAB_006c7cf7;
  puStack_24 = (undefined1 *)0x6c7cef;
  FUN_00405424(&local_10,3,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c7798
// name:      UserRenameProfile
// signature: DWS-native: function UserRenameProfile(const aname: String): Boolean
// body_size: 63
// callers (0): (none)
// callees (2): FUN_00737844, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserRenameProfile(const aname: String): Boolean */

bool __stdcall UserRenameProfile(char *aname)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c77ce;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_00737844(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 400),aname);
  *in_FS_OFFSET = uStack_1c;
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006c7830
// name:      UserSaveProfile
// signature: DWS-native: function UserSaveProfile: Boolean
// body_size: 62
// callers (0): (none)
// callees (2): FUN_007375ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserSaveProfile: Boolean */

bool __stdcall UserSaveProfile(void)

{
  int iVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c7867;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar1 = GetDMScriptRoot();
  FUN_007375ec(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400),1,1);
  *in_FS_OFFSET = uStack_1c;
  return true;
}


// ====================================================================== //
// addr:      006c787c
// name:      UserSaveProfileExt
// signature: DWS-native: function UserSaveProfileExt(const engine, data: boolean): Boolean
// body_size: 66
// callers (0): (none)
// callees (2): FUN_007375ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserSaveProfileExt(const engine, data: boolean): Boolean */

bool __stdcall UserSaveProfileExt(bool engine,bool data)

{
  int iVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c78b5;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar1 = GetDMScriptRoot();
  FUN_007375ec(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 400),engine,data);
  *in_FS_OFFSET = uStack_1c;
  return true;
}


// ====================================================================== //
// addr:      006c774c
// name:      UserSelectProfile
// signature: DWS-native: function UserSelectProfile(const aname: String): Boolean
// body_size: 63
// callers (0): (none)
// callees (2): FUN_0073791c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function UserSelectProfile(const aname: String): Boolean */

bool __stdcall UserSelectProfile(char *aname)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c7782;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_0073791c(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 400),aname);
  *in_FS_OFFSET = uStack_1c;
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006ab7b0
// name:      UserStretchGroupsCopyToTemporary
// signature: DWS-native: procedure UserStretchGroupsCopyToTemporary()
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0079b074, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure UserStretchGroupsCopyToTemporary() */

void __stdcall UserStretchGroupsCopyToTemporary(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0079b074(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x130));
  return;
}


