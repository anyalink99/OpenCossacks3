// =============================================================== //
// Bucket: user
// Functions: 66
// =============================================================== //
//
// Table of contents:
//   DeleteUserStretchGroupByGroupHandle                          @ 006ab734  body=122, c=0/4
//   GetUserBoolValue                                             @ 006c751c  body=32, c=0/2
//   GetUserBoolValueInd                                          @ 006c763c  body=32, c=0/2
//   GetUserFloatValue                                            @ 006c74f0  body=41, c=0/2
//   GetUserFloatValueInd                                         @ 006c75ec  body=41, c=0/2
//   GetUserIntValue                                              @ 006c74ac  body=32, c=0/2
//   GetUserIntValueInd                                           @ 006c75a8  body=32, c=0/2
//   GetUserProfileCustomsRoot                                    @ 006c85a0  body=23, c=0/1
//   GetUserProfileStateMachineHandle                             @ 006c85b8  body=18, c=0/1
//   GetUserStretchGroupByIndex                                   @ 006ab5fc  body=81, c=0/4
//   GetUserStretchGroupsCount                                    @ 006ab5e4  body=23, c=0/2
//   GetUserStretchIntCoordByIndex                                @ 006ab69c  body=151, c=0/3
//   GetUserStretchIntGameObjectHandleByIndex                     @ 006ab650  body=76, c=0/3
//   GetUserValue                                                 @ 006c7464  body=35, c=0/2
//   GetUserValueInd                                              @ 006c7584  body=35, c=0/2
//   SetUserBoolValue                                             @ 006c753c  body=35, c=0/2
//   SetUserBoolValueInd                                          @ 006c765c  body=35, c=0/2
//   SetUserFloatValue                                            @ 006c74cc  body=35, c=0/2
//   SetUserFloatValueInd                                         @ 006c7618  body=35, c=0/2
//   SetUserIntValue                                              @ 006c7488  body=35, c=0/2
//   SetUserIntValueInd                                           @ 006c75c8  body=35, c=0/2
//   SetUserProfileCustomsRoot                                    @ 006c858c  body=20, c=0/1
//   SetUserValue                                                 @ 006c7440  body=35, c=0/2
//   SetUserValueInd                                              @ 006c7560  body=35, c=0/2
//   UserCreateProfile                                            @ 006c7700  body=63, c=0/2
//   UserDeleteProfile                                            @ 006c77e4  body=63, c=0/2
//   UserExecuteState                                             @ 006c7680  body=112, c=0/4
//   UserGetProfileCustomByIndex                                  @ 006c8410  body=32, c=0/2
//   UserGetProfileCustomDateByIndex                              @ 006c849c  body=122, c=0/7
//   UserGetProfileCustomFilePathByIndex                          @ 006c8430  body=93, c=0/4
//   UserGetProfileCustomsCount                                   @ 006c83fc  body=20, c=0/2
//   UserGetProfileFileNameByIndex                                @ 006c80bc  body=124, c=0/5
//   UserGetProfileName                                           @ 006c807c  body=32, c=0/2
//   UserGetProfileNameByIndex                                    @ 006c809c  body=32, c=0/2
//   UserGetProfileReplayByIndex                                  @ 006c82d0  body=32, c=0/2
//   UserGetProfileReplayDateByIndex                              @ 006c835c  body=122, c=0/7
//   UserGetProfileReplayFilePathByIndex                          @ 006c82f0  body=93, c=0/4
//   UserGetProfileReplaysCount                                   @ 006c82bc  body=20, c=0/2
//   UserGetProfileSaveByIndex                                    @ 006c8190  body=32, c=0/2
//   UserGetProfileSaveDateByIndex                                @ 006c821c  body=122, c=0/7
//   UserGetProfileSaveFilePathByIndex                            @ 006c81b0  body=93, c=0/4
//   UserGetProfileSavesCount                                     @ 006c817c  body=20, c=0/2
//   UserGetProfilesCount                                         @ 006c8168  body=20, c=0/2
//   UserProfileCustomIndex                                       @ 006c805c  body=29, c=0/2
//   UserProfileDeleteCustom                                      @ 006c7fdc  body=101, c=0/4
//   UserProfileDeleteMap                                         @ 006c7b08  body=101, c=0/4
//   UserProfileDeleteReplay                                      @ 006c7d00  body=101, c=0/4
//   UserProfileLoadCustom                                        @ 006c7da0  body=104, c=0/4
//   UserProfileLoadMap                                           @ 006c78cc  body=104, c=0/4
//   UserProfileLoadReplay                                        @ 006c7ba8  body=104, c=0/4
//   UserProfileRefreshCustomsList                                @ 006c8564  body=20, c=0/2
//   UserProfileRefreshProfilesList                               @ 006c8578  body=20, c=0/2
//   UserProfileRefreshReplaysList                                @ 006c8550  body=20, c=0/2
//   UserProfileRefreshSavesList                                  @ 006c853c  body=20, c=0/2
//   UserProfileReplayIndex                                       @ 006c7d80  body=29, c=0/2
//   UserProfileSaveCustom                                        @ 006c7e14  body=199, c=0/8
//   UserProfileSaveCustomExt                                     @ 006c7ef8  body=200, c=0/8
//   UserProfileSaveMap                                           @ 006c7940  body=199, c=0/8
//   UserProfileSaveMapExt                                        @ 006c7a24  body=200, c=0/8
//   UserProfileSaveMapIndex                                      @ 006c7b88  body=29, c=0/2
//   UserProfileSaveReplay                                        @ 006c7c1c  body=202, c=0/8
//   UserRenameProfile                                            @ 006c7798  body=63, c=0/2
//   UserSaveProfile                                              @ 006c7830  body=62, c=0/2
//   UserSaveProfileExt                                           @ 006c787c  body=66, c=0/2
//   UserSelectProfile                                            @ 006c774c  body=63, c=0/2
//   UserStretchGroupsCopyToTemporary                             @ 006ab7b0  body=23, c=0/2
//
// =============================================================== //

// --- DeleteUserStretchGroupByGroupHandle  @006ab734  body=122  c=0/4 ---
//   callees: FUN_0079af38, FUN_0079af6c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure DeleteUserStretchGroupByGroupHandle(grhandle: Integer) */

void __stdcall DeleteUserStretchGroupByGroupHandle(int grhandle)

{
  int *piVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  int iVar4;
  undefined *puVar5;
  int iVar6;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar2,grhandle);
  if (puVar3 != (undefined *)0x0) {
    pDVar2 = GetDMScriptRoot();
    iVar4 = FUN_0079af6c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x68 + 0x130));
    if (-1 < iVar4 + -1) {
      iVar6 = 0;
      do {
        pDVar2 = GetDMScriptRoot();
        puVar5 = (undefined *)
                 FUN_0079af38(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x68 + 0x130),iVar6
                             );
        if (puVar3 == puVar5) {
          pDVar2 = GetDMScriptRoot();
          piVar1 = *(int **)(*(int *)&pDVar2->submanager->field_0x68 + 0x130);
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


// --- GetUserBoolValue  @006c751c  body=32  c=0/2 ---
//   callees: FUN_0086414c, GetDMScriptRoot


/* DWS-native: function GetUserBoolValue(const key: String): Boolean */

bool __stdcall GetUserBoolValue(char *key)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_0086414c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x190 + 0x1c),key);
  return (bool)uVar1;
}


// --- GetUserBoolValueInd  @006c763c  body=32  c=0/2 ---
//   callees: FUN_008643a8, GetDMScriptRoot


/* DWS-native: function GetUserBoolValueInd(index: Integer): Boolean */

bool __stdcall GetUserBoolValueInd(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_008643a8(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x190 + 0x1c),index);
  return (bool)uVar1;
}


// --- GetUserFloatValue  @006c74f0  body=41  c=0/2 ---
//   callees: FUN_00863fdc, GetDMScriptRoot


/* DWS-native: function GetUserFloatValue(const key: String): Float */

float __stdcall GetUserFloatValue(char *key)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00863fdc(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c),key);
  return fVar2;
}


// --- GetUserFloatValueInd  @006c75ec  body=41  c=0/2 ---
//   callees: FUN_00864238, GetDMScriptRoot


/* DWS-native: function GetUserFloatValueInd(index: Integer): Float */

float __stdcall GetUserFloatValueInd(int index)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00864238(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c),index
                             );
  return fVar2;
}


// --- GetUserIntValue  @006c74ac  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, _StateMachine_GetVariableInt


/* DWS-native: function GetUserIntValue(const key: String): Integer */

int __stdcall GetUserIntValue(char *key)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = _StateMachine_GetVariableInt
                    (*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c),key);
  return iVar2;
}


// --- GetUserIntValueInd  @006c75a8  body=32  c=0/2 ---
//   callees: FUN_008642f8, GetDMScriptRoot


/* DWS-native: function GetUserIntValueInd(index: Integer): Integer */

int __stdcall GetUserIntValueInd(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_008642f8(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c),index);
  return iVar2;
}


// --- GetUserProfileCustomsRoot  @006c85a0  body=23  c=0/1 ---
//   callees: _System_LStrAsg


/* DWS-native: function GetUserProfileCustomsRoot: String */

char * __stdcall GetUserProfileCustomsRoot(void)

{
  char **in_stack_00000004;
  
  _System_LStrAsg(in_stack_00000004,*(char **)PTR_PTR_008fbf50);
  return (char *)in_stack_00000004;
}


// --- GetUserProfileStateMachineHandle  @006c85b8  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetUserProfileStateMachineHandle: Integer */

int __stdcall GetUserProfileStateMachineHandle(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c);
}


// --- GetUserStretchGroupByIndex  @006ab5fc  body=81  c=0/4 ---
//   callees: FUN_0079ac88, FUN_0079af6c, GetDMScriptRoot, _GroupStruct_GetHandle


/* DWS-native: function GetUserStretchGroupByIndex(index: integer): Integer */

int __stdcall GetUserStretchGroupByIndex(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  if (-1 < index) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0079af6c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0x130));
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_0079ac88(*(undefined4 *)
                            (*(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0x130) + 4),index);
      iVar2 = _GroupStruct_GetHandle(*(undefined4 *)(iVar2 + 4));
      return iVar2;
    }
  }
  return 0;
}


// --- GetUserStretchGroupsCount  @006ab5e4  body=23  c=0/2 ---
//   callees: FUN_0079af6c, GetDMScriptRoot


/* DWS-native: function GetUserStretchGroupsCount: Integer */

int __stdcall GetUserStretchGroupsCount(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0079af6c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0x130));
  return iVar2;
}


// --- GetUserStretchIntCoordByIndex  @006ab69c  body=151  c=0/3 ---
//   callees: FUN_0079ac88, FUN_0079af6c, GetDMScriptRoot


/* DWS-native: procedure GetUserStretchIntCoordByIndex(index: integer; var x,y,z: Float) */

void __stdcall GetUserStretchIntCoordByIndex(int index,float *x,float y,float z)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  if (-1 < index) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0079af6c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0x130));
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_0079ac88(*(undefined4 *)
                            (*(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0x130) + 4),index);
      *x = *(float *)(iVar2 + 0x58);
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_0079ac88(*(undefined4 *)
                            (*(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0x130) + 4),index);
      *(undefined4 *)y = *(undefined4 *)(iVar2 + 0x5c);
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_0079ac88(*(undefined4 *)
                            (*(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0x130) + 4),index);
      *(undefined4 *)z = *(undefined4 *)(iVar2 + 0x60);
    }
  }
  return;
}


// --- GetUserStretchIntGameObjectHandleByIndex  @006ab650  body=76  c=0/3 ---
//   callees: FUN_0079ac88, FUN_0079af6c, GetDMScriptRoot


/* DWS-native: function GetUserStretchIntGameObjectHandleByIndex(index: integer): Integer */

int __stdcall GetUserStretchIntGameObjectHandleByIndex(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  if (-1 < index) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0079af6c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0x130));
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_0079ac88(*(undefined4 *)
                            (*(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0x130) + 4),index);
      return *(int *)(iVar2 + 0x54);
    }
  }
  return 0;
}


// --- GetUserValue  @006c7464  body=35  c=0/2 ---
//   callees: FUN_00863fb4, GetDMScriptRoot


/* DWS-native: function GetUserValue(const key: String): String */

char * __stdcall GetUserValue(char *key)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00863fb4(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c),
                                in_stack_00000008,key);
  return pcVar2;
}


// --- GetUserValueInd  @006c7584  body=35  c=0/2 ---
//   callees: FUN_00864210, GetDMScriptRoot


/* DWS-native: function GetUserValueInd(index: Integer): String */

char * __stdcall GetUserValueInd(int index)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00864210(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c),
                                in_stack_00000008,index);
  return pcVar2;
}


// --- SetUserBoolValue  @006c753c  body=35  c=0/2 ---
//   callees: FUN_008641d8, GetDMScriptRoot


/* DWS-native: procedure SetUserBoolValue(const key: String; value: Boolean) */

void __stdcall SetUserBoolValue(char *key,bool value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_008641d8(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c),key,value);
  return;
}


// --- SetUserBoolValueInd  @006c765c  body=35  c=0/2 ---
//   callees: FUN_0086444c, GetDMScriptRoot


/* DWS-native: procedure SetUserBoolValueInd(index: Integer; value: Boolean) */

void __stdcall SetUserBoolValueInd(int index,bool value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0086444c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c),index,value);
  return;
}


// --- SetUserFloatValue  @006c74cc  body=35  c=0/2 ---
//   callees: FUN_00864040, GetDMScriptRoot


/* DWS-native: procedure SetUserFloatValue(const key: String; value: Float) */

void __stdcall SetUserFloatValue(char *key,float value)

{
  DMScriptRoot *pDVar1;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00864040(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c),key,extraout_ECX,
               value);
  return;
}


// --- SetUserFloatValueInd  @006c7618  body=35  c=0/2 ---
//   callees: FUN_0086429c, GetDMScriptRoot


/* DWS-native: procedure SetUserFloatValueInd(index: Integer; value: Float) */

void __stdcall SetUserFloatValueInd(int index,float value)

{
  DMScriptRoot *pDVar1;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0086429c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c),index,extraout_ECX,
               value);
  return;
}


// --- SetUserIntValue  @006c7488  body=35  c=0/2 ---
//   callees: FUN_008640f4, GetDMScriptRoot


/* DWS-native: procedure SetUserIntValue(const key: String; value: Integer) */

void __stdcall SetUserIntValue(char *key,int value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_008640f4(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c),key,value);
  return;
}


// --- SetUserIntValueInd  @006c75c8  body=35  c=0/2 ---
//   callees: FUN_00864350, GetDMScriptRoot


/* DWS-native: procedure SetUserIntValueInd(index: Integer; value: Integer) */

void __stdcall SetUserIntValueInd(int index,int value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00864350(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c),index,value);
  return;
}


// --- SetUserProfileCustomsRoot  @006c858c  body=20  c=0/1 ---
//   callees: _System_LStrAsg


/* DWS-native: procedure SetUserProfileCustomsRoot(const customsroot: String) */

void __stdcall SetUserProfileCustomsRoot(char *customsroot)

{
  _System_LStrAsg((char **)PTR_PTR_008fbf50,customsroot);
  return;
}


// --- SetUserValue  @006c7440  body=35  c=0/2 ---
//   callees: FUN_00863fd0, GetDMScriptRoot


/* DWS-native: procedure SetUserValue(const key: String; const value: String) */

void __stdcall SetUserValue(char *key,char *value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00863fd0(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c),key,value);
  return;
}


// --- SetUserValueInd  @006c7560  body=35  c=0/2 ---
//   callees: FUN_0086422c, GetDMScriptRoot


/* DWS-native: procedure SetUserValueInd(index: Integer; const value: String) */

void __stdcall SetUserValueInd(int index,char *value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0086422c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x190 + 0x1c),index,value);
  return;
}


// --- UserCreateProfile  @006c7700  body=63  c=0/2 ---
//   callees: FUN_00737548, GetDMScriptRoot


/* DWS-native: function UserCreateProfile(const aname: String): Boolean */

bool __stdcall UserCreateProfile(char *aname)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c7736;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_00737548(*(undefined4 *)&pDVar2->submanager->field_0x190,aname);
  *in_FS_OFFSET = uStack_1c;
  return (bool)uVar1;
}


// --- UserDeleteProfile  @006c77e4  body=63  c=0/2 ---
//   callees: FUN_007377e4, GetDMScriptRoot


/* DWS-native: function UserDeleteProfile(const aname: String): Boolean */

bool __stdcall UserDeleteProfile(char *aname)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c781a;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_007377e4(*(undefined4 *)&pDVar2->submanager->field_0x190,aname);
  *in_FS_OFFSET = uStack_1c;
  return (bool)uVar1;
}


// --- UserExecuteState  @006c7680  body=112  c=0/4 ---
//   callees: FUN_008638e0, GetDMScriptRoot, _System_IntfCopy, _System_LStrClr


/* DWS-native: procedure UserExecuteState(const state: String) */

void __stdcall UserExecuteState(char *state)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_006c76f0;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  _System_IntfCopy(&local_8,state);
  pDVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)&pDVar2->submanager->field_0x190;
  pDVar2 = GetDMScriptRoot();
  *(undefined4 *)(*(int *)(*(int *)&pDVar2->submanager->field_0x190 + 0x1c) + 0x10) = uVar1;
  pDVar2 = GetDMScriptRoot();
  FUN_008638e0(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x190 + 0x1c),local_8);
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006c76f7;
  puStack_14 = (undefined1 *)0x6c76ef;
  _System_LStrClr(&local_8);
  return;
}


// --- UserGetProfileCustomByIndex  @006c8410  body=32  c=0/2 ---
//   callees: FUN_00737ef4, GetDMScriptRoot


/* DWS-native: function UserGetProfileCustomByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileCustomByIndex(int aindex)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00737ef4(*(undefined4 *)&pDVar1->submanager->field_0x190,in_stack_00000008,
                                aindex);
  return pcVar2;
}


// --- UserGetProfileCustomDateByIndex  @006c849c  body=122  c=0/7 ---
//   callees: FUN_0040ce48, FUN_0040d560, FUN_0040fc98, FUN_00737ef4, FUN_00738908, GetDMScriptRoot, _System_LStrArrayClr


/* DWS-native: function UserGetProfileCustomDateByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileCustomDateByIndex(int aindex)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_006c8516;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)&pDVar2->submanager->field_0x190;
  FUN_00737ef4(uVar1,in_stack_00000008,&local_c);
  FUN_00738908(uVar1,local_c,&local_8);
  FUN_0040ce48(local_8);
  FUN_0040d560();
  FUN_0040fc98("dd/mm/yy hh:nn",aindex);
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006c851d;
  array_ptr = &local_c;
  puStack_18 = (undefined1 *)0x6c8515;
  _System_LStrArrayClr(array_ptr,2);
  return (char *)array_ptr;
}


// --- UserGetProfileCustomFilePathByIndex  @006c8430  body=93  c=0/4 ---
//   callees: FUN_00737ef4, FUN_00738908, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function UserGetProfileCustomFilePathByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileCustomFilePathByIndex(int aindex)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_006c848d;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  pDVar1 = GetDMScriptRoot();
  FUN_00737ef4(*(undefined4 *)&pDVar1->submanager->field_0x190,in_stack_00000008,&local_8);
  pcVar2 = local_8;
  pDVar1 = GetDMScriptRoot();
  FUN_00738908(*(undefined4 *)&pDVar1->submanager->field_0x190,pcVar2,aindex);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006c8494;
  puStack_10 = (undefined1 *)0x6c848c;
  pcVar2 = _System_LStrClr(&local_8);
  return pcVar2;
}


// --- UserGetProfileCustomsCount  @006c83fc  body=20  c=0/2 ---
//   callees: FUN_00737e3c, GetDMScriptRoot


/* DWS-native: function UserGetProfileCustomsCount: Integer */

int __stdcall UserGetProfileCustomsCount(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00737e3c(*(undefined4 *)&pDVar1->submanager->field_0x190);
  return iVar2;
}


// --- UserGetProfileFileNameByIndex  @006c80bc  body=124  c=0/5 ---
//   callees: FUN_00405780, FUN_00737498, FUN_007384ac, GetDMScriptRoot, _System_LStrArrayClr


/* DWS-native: function UserGetProfileFileNameByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileFileNameByIndex(int aindex)

{
  DMScriptRoot *pDVar1;
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uVar2;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_c;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_14 = &LAB_006c8138;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  pDVar1 = GetDMScriptRoot();
  FUN_00737498(*(undefined4 *)&pDVar1->submanager->field_0x190,&local_8);
  uVar2 = local_8;
  pDVar1 = GetDMScriptRoot();
  FUN_007384ac(*(undefined4 *)&pDVar1->submanager->field_0x190,in_stack_00000008,&local_c,uVar2);
  FUN_00405780(aindex,4);
  *in_FS_OFFSET = "profile.cfg";
  array_ptr = &local_c;
  _System_LStrArrayClr(array_ptr,2);
  return (char *)array_ptr;
}


// --- UserGetProfileName  @006c807c  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function UserGetProfileName: String */

char * __stdcall UserGetProfileName(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)&pDVar1->submanager->field_0x190 + 4));
  return (char *)in_stack_00000004;
}


// --- UserGetProfileNameByIndex  @006c809c  body=32  c=0/2 ---
//   callees: FUN_007384ac, GetDMScriptRoot


/* DWS-native: function UserGetProfileNameByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileNameByIndex(int aindex)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_007384ac(*(undefined4 *)&pDVar1->submanager->field_0x190,in_stack_00000008,
                                aindex);
  return pcVar2;
}


// --- UserGetProfileReplayByIndex  @006c82d0  body=32  c=0/2 ---
//   callees: FUN_00737d78, GetDMScriptRoot


/* DWS-native: function UserGetProfileReplayByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileReplayByIndex(int aindex)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00737d78(*(undefined4 *)&pDVar1->submanager->field_0x190,in_stack_00000008,
                                aindex);
  return pcVar2;
}


// --- UserGetProfileReplayDateByIndex  @006c835c  body=122  c=0/7 ---
//   callees: FUN_0040ce48, FUN_0040d560, FUN_0040fc98, FUN_00737d78, FUN_00738834, GetDMScriptRoot, _System_LStrArrayClr


/* DWS-native: function UserGetProfileReplayDateByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileReplayDateByIndex(int aindex)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_006c83d6;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)&pDVar2->submanager->field_0x190;
  FUN_00737d78(uVar1,in_stack_00000008,&local_c);
  FUN_00738834(uVar1,local_c,&local_8);
  FUN_0040ce48(local_8);
  FUN_0040d560();
  FUN_0040fc98("dd/mm/yy hh:nn",aindex);
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006c83dd;
  array_ptr = &local_c;
  puStack_18 = (undefined1 *)0x6c83d5;
  _System_LStrArrayClr(array_ptr,2);
  return (char *)array_ptr;
}


// --- UserGetProfileReplayFilePathByIndex  @006c82f0  body=93  c=0/4 ---
//   callees: FUN_00737d78, FUN_00738834, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function UserGetProfileReplayFilePathByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileReplayFilePathByIndex(int aindex)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_006c834d;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  pDVar1 = GetDMScriptRoot();
  FUN_00737d78(*(undefined4 *)&pDVar1->submanager->field_0x190,in_stack_00000008,&local_8);
  pcVar2 = local_8;
  pDVar1 = GetDMScriptRoot();
  FUN_00738834(*(undefined4 *)&pDVar1->submanager->field_0x190,pcVar2,aindex);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006c8354;
  puStack_10 = (undefined1 *)0x6c834c;
  pcVar2 = _System_LStrClr(&local_8);
  return pcVar2;
}


// --- UserGetProfileReplaysCount  @006c82bc  body=20  c=0/2 ---
//   callees: FUN_00737cc0, GetDMScriptRoot


/* DWS-native: function UserGetProfileReplaysCount: Integer */

int __stdcall UserGetProfileReplaysCount(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00737cc0(*(undefined4 *)&pDVar1->submanager->field_0x190);
  return iVar2;
}


// --- UserGetProfileSaveByIndex  @006c8190  body=32  c=0/2 ---
//   callees: FUN_00737fb8, GetDMScriptRoot


/* DWS-native: function UserGetProfileSaveByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileSaveByIndex(int aindex)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00737fb8(*(undefined4 *)&pDVar1->submanager->field_0x190,in_stack_00000008,
                                aindex);
  return pcVar2;
}


// --- UserGetProfileSaveDateByIndex  @006c821c  body=122  c=0/7 ---
//   callees: FUN_0040ce48, FUN_0040d560, FUN_0040fc98, FUN_00737fb8, FUN_00738764, GetDMScriptRoot, _System_LStrArrayClr


/* DWS-native: function UserGetProfileSaveDateByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileSaveDateByIndex(int aindex)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_006c8296;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)&pDVar2->submanager->field_0x190;
  FUN_00737fb8(uVar1,in_stack_00000008,&local_c);
  FUN_00738764(uVar1,local_c,&local_8);
  FUN_0040ce48(local_8);
  FUN_0040d560();
  FUN_0040fc98("dd/mm/yy hh:nn",aindex);
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006c829d;
  array_ptr = &local_c;
  puStack_18 = (undefined1 *)0x6c8295;
  _System_LStrArrayClr(array_ptr,2);
  return (char *)array_ptr;
}


// --- UserGetProfileSaveFilePathByIndex  @006c81b0  body=93  c=0/4 ---
//   callees: FUN_00737fb8, FUN_00738764, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function UserGetProfileSaveFilePathByIndex(aindex: Integer): String */

char * __stdcall UserGetProfileSaveFilePathByIndex(int aindex)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_006c820d;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  pDVar1 = GetDMScriptRoot();
  FUN_00737fb8(*(undefined4 *)&pDVar1->submanager->field_0x190,in_stack_00000008,&local_8);
  pcVar2 = local_8;
  pDVar1 = GetDMScriptRoot();
  FUN_00738764(*(undefined4 *)&pDVar1->submanager->field_0x190,pcVar2,aindex);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006c8214;
  puStack_10 = (undefined1 *)0x6c820c;
  pcVar2 = _System_LStrClr(&local_8);
  return pcVar2;
}


// --- UserGetProfileSavesCount  @006c817c  body=20  c=0/2 ---
//   callees: FUN_00738128, GetDMScriptRoot


/* DWS-native: function UserGetProfileSavesCount: Integer */

int __stdcall UserGetProfileSavesCount(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00738128(*(undefined4 *)&pDVar1->submanager->field_0x190);
  return iVar2;
}


// --- UserGetProfilesCount  @006c8168  body=20  c=0/2 ---
//   callees: FUN_00738538, GetDMScriptRoot


/* DWS-native: function UserGetProfilesCount: Integer */

int __stdcall UserGetProfilesCount(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00738538(*(undefined4 *)&pDVar1->submanager->field_0x190);
  return iVar2;
}


// --- UserProfileCustomIndex  @006c805c  body=29  c=0/2 ---
//   callees: FUN_00737e48, GetDMScriptRoot


/* DWS-native: function UserProfileCustomIndex(const aname: String): Integer */

int __stdcall UserProfileCustomIndex(char *aname)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00737e48(*(undefined4 *)&pDVar1->submanager->field_0x190,aname);
  return iVar2;
}


// --- UserProfileDeleteCustom  @006c7fdc  body=101  c=0/4 ---
//   callees: FUN_0040cfe0, FUN_00738908, GetDMScriptRoot, _System_LStrClr


/* DWS-native: procedure UserProfileDeleteCustom(const aname: String) */

void __stdcall UserProfileDeleteCustom(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_24 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_1c = &LAB_006c804b;
  local_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_20;
  puStack_28 = &LAB_006c802b;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  pDVar1 = GetDMScriptRoot();
  FUN_00738908(*(undefined4 *)&pDVar1->submanager->field_0x190,aname,&local_8);
  FUN_0040cfe0(local_8);
  *in_FS_OFFSET = uStack_2c;
  *in_FS_OFFSET = local_20;
  puStack_18 = &LAB_006c8052;
  puStack_1c = (undefined1 *)0x6c804a;
  _System_LStrClr(&local_8);
  return;
}


// --- UserProfileDeleteMap  @006c7b08  body=101  c=0/4 ---
//   callees: FUN_0040cfe0, FUN_00738764, GetDMScriptRoot, _System_LStrClr


/* DWS-native: procedure UserProfileDeleteMap(const aname: String) */

void __stdcall UserProfileDeleteMap(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_24 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_1c = &LAB_006c7b77;
  local_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_20;
  puStack_28 = &LAB_006c7b57;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  pDVar1 = GetDMScriptRoot();
  FUN_00738764(*(undefined4 *)&pDVar1->submanager->field_0x190,aname,&local_8);
  FUN_0040cfe0(local_8);
  *in_FS_OFFSET = uStack_2c;
  *in_FS_OFFSET = local_20;
  puStack_18 = &LAB_006c7b7e;
  puStack_1c = (undefined1 *)0x6c7b76;
  _System_LStrClr(&local_8);
  return;
}


// --- UserProfileDeleteReplay  @006c7d00  body=101  c=0/4 ---
//   callees: FUN_0040cfe0, FUN_00738834, GetDMScriptRoot, _System_LStrClr


/* DWS-native: procedure UserProfileDeleteReplay(const aname: String) */

void __stdcall UserProfileDeleteReplay(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_24 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_1c = &LAB_006c7d6f;
  local_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_20;
  puStack_28 = &LAB_006c7d4f;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  pDVar1 = GetDMScriptRoot();
  FUN_00738834(*(undefined4 *)&pDVar1->submanager->field_0x190,aname,&local_8);
  FUN_0040cfe0(local_8);
  *in_FS_OFFSET = uStack_2c;
  *in_FS_OFFSET = local_20;
  puStack_18 = &LAB_006c7d76;
  puStack_1c = (undefined1 *)0x6c7d6e;
  _System_LStrClr(&local_8);
  return;
}


// --- UserProfileLoadCustom  @006c7da0  body=104  c=0/4 ---
//   callees: FUN_00738908, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure UserProfileLoadCustom(const aname: String) */

void __stdcall UserProfileLoadCustom(char *aname)

{
  TGameSubManager *pTVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_006c7e08;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  pDVar2 = GetDMScriptRoot();
  pTVar1 = pDVar2->submanager;
  pDVar2 = GetDMScriptRoot();
  FUN_00738908(*(undefined4 *)&pDVar2->submanager->field_0x190,aname,&local_8);
  _System_LStrAsg(&pTVar1->load_filename,local_8);
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->load_needed_flag = 1;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006c7e0f;
  puStack_10 = (undefined1 *)0x6c7e07;
  _System_LStrClr(&local_8);
  return;
}


// --- UserProfileLoadMap  @006c78cc  body=104  c=0/4 ---
//   callees: FUN_00738764, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure UserProfileLoadMap(const aname: String) */

void __stdcall UserProfileLoadMap(char *aname)

{
  TGameSubManager *pTVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_006c7934;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  pDVar2 = GetDMScriptRoot();
  pTVar1 = pDVar2->submanager;
  pDVar2 = GetDMScriptRoot();
  FUN_00738764(*(undefined4 *)&pDVar2->submanager->field_0x190,aname,&local_8);
  _System_LStrAsg(&pTVar1->load_filename,local_8);
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->load_needed_flag = 1;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006c793b;
  puStack_10 = (undefined1 *)0x6c7933;
  _System_LStrClr(&local_8);
  return;
}


// --- UserProfileLoadReplay  @006c7ba8  body=104  c=0/4 ---
//   callees: FUN_00738834, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure UserProfileLoadReplay(const aname: String) */

void __stdcall UserProfileLoadReplay(char *aname)

{
  TGameSubManager *pTVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_006c7c10;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  pDVar2 = GetDMScriptRoot();
  pTVar1 = pDVar2->submanager;
  pDVar2 = GetDMScriptRoot();
  FUN_00738834(*(undefined4 *)&pDVar2->submanager->field_0x190,aname,&local_8);
  _System_LStrAsg(&pTVar1->load_filename,local_8);
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->load_needed_flag = 1;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006c7c17;
  puStack_10 = (undefined1 *)0x6c7c0f;
  _System_LStrClr(&local_8);
  return;
}


// --- UserProfileRefreshCustomsList  @006c8564  body=20  c=0/2 ---
//   callees: FUN_00738390, GetDMScriptRoot


/* DWS-native: procedure UserProfileRefreshCustomsList */

void __stdcall UserProfileRefreshCustomsList(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00738390(*(undefined4 *)&pDVar1->submanager->field_0x190);
  return;
}


// --- UserProfileRefreshProfilesList  @006c8578  body=20  c=0/2 ---
//   callees: FUN_00738544, GetDMScriptRoot


/* DWS-native: procedure UserProfileRefreshProfilesList */

void __stdcall UserProfileRefreshProfilesList(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00738544(*(undefined4 *)&pDVar1->submanager->field_0x190);
  return;
}


// --- UserProfileRefreshReplaysList  @006c8550  body=20  c=0/2 ---
//   callees: FUN_00738260, GetDMScriptRoot


/* DWS-native: procedure UserProfileRefreshReplaysList */

void __stdcall UserProfileRefreshReplaysList(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00738260(*(undefined4 *)&pDVar1->submanager->field_0x190);
  return;
}


// --- UserProfileRefreshSavesList  @006c853c  body=20  c=0/2 ---
//   callees: FUN_00738134, GetDMScriptRoot


/* DWS-native: procedure UserProfileRefreshSavesList */

void __stdcall UserProfileRefreshSavesList(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00738134(*(undefined4 *)&pDVar1->submanager->field_0x190);
  return;
}


// --- UserProfileReplayIndex  @006c7d80  body=29  c=0/2 ---
//   callees: FUN_00737ccc, GetDMScriptRoot


/* DWS-native: function UserProfileReplayIndex(const aname: String): Integer */

int __stdcall UserProfileReplayIndex(char *aname)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00737ccc(*(undefined4 *)&pDVar1->submanager->field_0x190,aname);
  return iVar2;
}


// --- UserProfileSaveCustom  @006c7e14  body=199  c=0/8 ---
//   callees: FUN_0040d0a4, FUN_004c322c, FUN_0071228c, FUN_00712e88, FUN_00738390, FUN_00738908, GetDMScriptRoot, _System_LStrArrayClr


/* DWS-native: procedure UserProfileSaveCustom(const aname: String) */

void __stdcall UserProfileSaveCustom(char *aname)

{
  char *pcVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  puStack_2c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = (char *)0x0;
  puStack_24 = &LAB_006c7ee5;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  puStack_30 = &LAB_006c7ec0;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  pDVar2 = GetDMScriptRoot();
  FUN_00738908(*(undefined4 *)&pDVar2->submanager->field_0x190,aname,&local_c);
  FUN_0040d0a4(local_c,&local_8);
  FUN_004c322c(local_8);
  pDVar2 = GetDMScriptRoot();
  FUN_00712e88(pDVar2->submanager,1);
  pDVar2 = GetDMScriptRoot();
  FUN_00738908(*(undefined4 *)&pDVar2->submanager->field_0x190,aname,&local_10);
  pcVar1 = local_10;
  pDVar2 = GetDMScriptRoot();
  FUN_0071228c(pDVar2->submanager,pcVar1);
  pDVar2 = GetDMScriptRoot();
  FUN_00738390(*(undefined4 *)&pDVar2->submanager->field_0x190);
  *in_FS_OFFSET = uStack_34;
  *in_FS_OFFSET = local_28;
  puStack_20 = &LAB_006c7eec;
  puStack_24 = (undefined1 *)0x6c7ee4;
  _System_LStrArrayClr(&local_10,3);
  return;
}


// --- UserProfileSaveCustomExt  @006c7ef8  body=200  c=0/8 ---
//   callees: FUN_0040d0a4, FUN_004c322c, FUN_0071228c, FUN_00712e88, FUN_00738390, FUN_00738908, GetDMScriptRoot, _System_LStrArrayClr


/* DWS-native: procedure UserProfileSaveCustomExt(const filename: String; hidegui: Boolean) */

void __stdcall UserProfileSaveCustomExt(char *filename,bool hidegui)

{
  char *pcVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  puStack_2c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = (char *)0x0;
  puStack_24 = &LAB_006c7fca;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  puStack_30 = &LAB_006c7fa5;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  pDVar2 = GetDMScriptRoot();
  FUN_00738908(*(undefined4 *)&pDVar2->submanager->field_0x190,filename,&local_c);
  FUN_0040d0a4(local_c,&local_8);
  FUN_004c322c(local_8);
  pDVar2 = GetDMScriptRoot();
  FUN_00712e88(pDVar2->submanager,hidegui);
  pDVar2 = GetDMScriptRoot();
  FUN_00738908(*(undefined4 *)&pDVar2->submanager->field_0x190,filename,&local_10);
  pcVar1 = local_10;
  pDVar2 = GetDMScriptRoot();
  FUN_0071228c(pDVar2->submanager,pcVar1);
  pDVar2 = GetDMScriptRoot();
  FUN_00738390(*(undefined4 *)&pDVar2->submanager->field_0x190);
  *in_FS_OFFSET = uStack_34;
  *in_FS_OFFSET = local_28;
  puStack_20 = &LAB_006c7fd1;
  puStack_24 = (undefined1 *)0x6c7fc9;
  _System_LStrArrayClr(&local_10,3);
  return;
}


// --- UserProfileSaveMap  @006c7940  body=199  c=0/8 ---
//   callees: FUN_0040d0a4, FUN_004c322c, FUN_0071228c, FUN_00712e88, FUN_00738134, FUN_00738764, GetDMScriptRoot, _System_LStrArrayClr


/* DWS-native: procedure UserProfileSaveMap(const aname: String) */

void __stdcall UserProfileSaveMap(char *aname)

{
  char *pcVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  puStack_2c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = (char *)0x0;
  puStack_24 = &LAB_006c7a11;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  puStack_30 = &LAB_006c79ec;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  pDVar2 = GetDMScriptRoot();
  FUN_00738764(*(undefined4 *)&pDVar2->submanager->field_0x190,aname,&local_c);
  FUN_0040d0a4(local_c,&local_8);
  FUN_004c322c(local_8);
  pDVar2 = GetDMScriptRoot();
  FUN_00712e88(pDVar2->submanager,1);
  pDVar2 = GetDMScriptRoot();
  FUN_00738764(*(undefined4 *)&pDVar2->submanager->field_0x190,aname,&local_10);
  pcVar1 = local_10;
  pDVar2 = GetDMScriptRoot();
  FUN_0071228c(pDVar2->submanager,pcVar1);
  pDVar2 = GetDMScriptRoot();
  FUN_00738134(*(undefined4 *)&pDVar2->submanager->field_0x190);
  *in_FS_OFFSET = uStack_34;
  *in_FS_OFFSET = local_28;
  puStack_20 = &LAB_006c7a18;
  puStack_24 = (undefined1 *)0x6c7a10;
  _System_LStrArrayClr(&local_10,3);
  return;
}


// --- UserProfileSaveMapExt  @006c7a24  body=200  c=0/8 ---
//   callees: FUN_0040d0a4, FUN_004c322c, FUN_0071228c, FUN_00712e88, FUN_00738134, FUN_00738764, GetDMScriptRoot, _System_LStrArrayClr


/* DWS-native: procedure UserProfileSaveMapExt(const filename: String; const hidegui: Boolean) */

void __stdcall UserProfileSaveMapExt(char *filename,bool hidegui)

{
  char *pcVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  puStack_2c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = (char *)0x0;
  puStack_24 = &LAB_006c7af6;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  puStack_30 = &LAB_006c7ad1;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  pDVar2 = GetDMScriptRoot();
  FUN_00738764(*(undefined4 *)&pDVar2->submanager->field_0x190,filename,&local_c);
  FUN_0040d0a4(local_c,&local_8);
  FUN_004c322c(local_8);
  pDVar2 = GetDMScriptRoot();
  FUN_00712e88(pDVar2->submanager,hidegui);
  pDVar2 = GetDMScriptRoot();
  FUN_00738764(*(undefined4 *)&pDVar2->submanager->field_0x190,filename,&local_10);
  pcVar1 = local_10;
  pDVar2 = GetDMScriptRoot();
  FUN_0071228c(pDVar2->submanager,pcVar1);
  pDVar2 = GetDMScriptRoot();
  FUN_00738134(*(undefined4 *)&pDVar2->submanager->field_0x190);
  *in_FS_OFFSET = uStack_34;
  *in_FS_OFFSET = local_28;
  puStack_20 = &LAB_006c7afd;
  puStack_24 = (undefined1 *)0x6c7af5;
  _System_LStrArrayClr(&local_10,3);
  return;
}


// --- UserProfileSaveMapIndex  @006c7b88  body=29  c=0/2 ---
//   callees: FUN_0073807c, GetDMScriptRoot


/* DWS-native: function UserProfileSaveMapIndex(const aname: String): Integer */

int __stdcall UserProfileSaveMapIndex(char *aname)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073807c(*(undefined4 *)&pDVar1->submanager->field_0x190,aname);
  return iVar2;
}


// --- UserProfileSaveReplay  @006c7c1c  body=202  c=0/8 ---
//   callees: FUN_0040d0a4, FUN_004c322c, FUN_00712e88, FUN_007145d4, FUN_00738260, FUN_00738834, GetDMScriptRoot, _System_LStrArrayClr


/* DWS-native: procedure UserProfileSaveReplay(const aname: String; const sorignmap: String) */

void __stdcall UserProfileSaveReplay(char *aname,char *sorignmap)

{
  char *pcVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_20 = &stack0xfffffffc;
  puStack_2c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = (char *)0x0;
  puStack_24 = &LAB_006c7cf0;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  puStack_30 = &LAB_006c7ccb;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  pDVar2 = GetDMScriptRoot();
  FUN_00738834(*(undefined4 *)&pDVar2->submanager->field_0x190,aname,&local_c);
  FUN_0040d0a4(local_c,&local_8);
  FUN_004c322c(local_8);
  pDVar2 = GetDMScriptRoot();
  FUN_00712e88(pDVar2->submanager,1);
  pDVar2 = GetDMScriptRoot();
  FUN_00738834(*(undefined4 *)&pDVar2->submanager->field_0x190,aname,&local_10);
  pcVar1 = local_10;
  pDVar2 = GetDMScriptRoot();
  FUN_007145d4(pDVar2->submanager,pcVar1,sorignmap);
  pDVar2 = GetDMScriptRoot();
  FUN_00738260(*(undefined4 *)&pDVar2->submanager->field_0x190);
  *in_FS_OFFSET = uStack_34;
  *in_FS_OFFSET = local_28;
  puStack_20 = &LAB_006c7cf7;
  puStack_24 = (undefined1 *)0x6c7cef;
  _System_LStrArrayClr(&local_10,3);
  return;
}


// --- UserRenameProfile  @006c7798  body=63  c=0/2 ---
//   callees: FUN_00737844, GetDMScriptRoot


/* DWS-native: function UserRenameProfile(const aname: String): Boolean */

bool __stdcall UserRenameProfile(char *aname)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c77ce;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_00737844(*(undefined4 *)&pDVar2->submanager->field_0x190,aname);
  *in_FS_OFFSET = uStack_1c;
  return (bool)uVar1;
}


// --- UserSaveProfile  @006c7830  body=62  c=0/2 ---
//   callees: FUN_007375ec, GetDMScriptRoot


/* DWS-native: function UserSaveProfile: Boolean */

bool __stdcall UserSaveProfile(void)

{
  DMScriptRoot *pDVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c7867;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar1 = GetDMScriptRoot();
  FUN_007375ec(*(undefined4 *)&pDVar1->submanager->field_0x190,1,1);
  *in_FS_OFFSET = uStack_1c;
  return true;
}


// --- UserSaveProfileExt  @006c787c  body=66  c=0/2 ---
//   callees: FUN_007375ec, GetDMScriptRoot


/* DWS-native: function UserSaveProfileExt(const engine, data: boolean): Boolean */

bool __stdcall UserSaveProfileExt(bool engine,bool data)

{
  DMScriptRoot *pDVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c78b5;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar1 = GetDMScriptRoot();
  FUN_007375ec(*(undefined4 *)&pDVar1->submanager->field_0x190,engine,data);
  *in_FS_OFFSET = uStack_1c;
  return true;
}


// --- UserSelectProfile  @006c774c  body=63  c=0/2 ---
//   callees: FUN_0073791c, GetDMScriptRoot


/* DWS-native: function UserSelectProfile(const aname: String): Boolean */

bool __stdcall UserSelectProfile(char *aname)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006c7782;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_0073791c(*(undefined4 *)&pDVar2->submanager->field_0x190,aname);
  *in_FS_OFFSET = uStack_1c;
  return (bool)uVar1;
}


// --- UserStretchGroupsCopyToTemporary  @006ab7b0  body=23  c=0/2 ---
//   callees: FUN_0079b074, GetDMScriptRoot


/* DWS-native: procedure UserStretchGroupsCopyToTemporary() */

void __stdcall UserStretchGroupsCopyToTemporary(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0079b074(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0x130));
  return;
}


