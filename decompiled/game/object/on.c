// =============================================================== //
// Bucket: game/object/on
// Functions: 31
// =============================================================== //
//
// Table of contents:
//   GetGameObjectOnStateArrowTargetReachedByHandle               @ 0064a7d8  body=48, callers=0
//   GetGameObjectOnStateCollectingPointReachedByHandle           @ 0064ccc0  body=58, callers=0
//   GetGameObjectOnStateDestroyByHandle                          @ 00655a34  body=72, callers=0
//   GetGameObjectOnStateDirectionReachedByHandle                 @ 0064a704  body=61, callers=0
//   GetGameObjectOnStateDistanceToPointByHandle                  @ 0064a004  body=58, callers=0
//   GetGameObjectOnStateEndCyclesReachedByHandle                 @ 00649e5c  body=58, callers=0
//   GetGameObjectOnStateEndFrameReachedByHandle                  @ 0064969c  body=55, callers=0
//   GetGameObjectOnStateEndPointReachedByHandle                  @ 006498f0  body=58, callers=0
//   GetGameObjectOnStateFBEndCyclesReachedByHandle               @ 0064c65c  body=58, callers=0
//   GetGameObjectOnStateFrameChangedByHandle                     @ 006495e0  body=55, callers=0
//   GetGameObjectOnStateObservationTargetReachedByHandle         @ 0064ada8  body=48, callers=0
//   GetGameObjectOnStatePointChangedByHandle                     @ 00649814  body=58, callers=0
//   GetGameObjectOnStateStartCyclesReachedByHandle               @ 00649f30  body=58, callers=0
//   GetGameObjectOnStateStartFrameReachedByHandle                @ 00649758  body=55, callers=0
//   GetGameObjectOnStateStartPointReachedByHandle                @ 006499c4  body=58, callers=0
//   SetGameObjectOnStateArrowTargetReachedByHandle               @ 0064a7a8  body=47, callers=0
//   SetGameObjectOnStateCollectingPointReachedByHandle           @ 0064ccfc  body=38, callers=0
//   SetGameObjectOnStateDestroyByHandle                          @ 00655a7c  body=59, callers=0
//   SetGameObjectOnStateDirectionReachedByHandle                 @ 0064a744  body=47, callers=0
//   SetGameObjectOnStateDistanceToPointByHandle                  @ 0064a040  body=57, callers=0
//   SetGameObjectOnStateEndCyclesReachedByHandle                 @ 00649e98  body=38, callers=0
//   SetGameObjectOnStateEndFrameReachedByHandle                  @ 006496d4  body=32, callers=0
//   SetGameObjectOnStateEndPointReachedByHandle                  @ 0064992c  body=38, callers=0
//   SetGameObjectOnStateFBEndCyclesReachedByHandle               @ 0064c634  body=38, callers=0
//   SetGameObjectOnStateFollowTargetMoveAway                     @ 00647c50  body=47, callers=0
//   SetGameObjectOnStateFrameChangedByHandle                     @ 00649618  body=32, callers=0
//   SetGameObjectOnStateObservationTargetReachedByHandle         @ 0064ad78  body=47, callers=0
//   SetGameObjectOnStatePointChangedByHandle                     @ 00649850  body=45, callers=0
//   SetGameObjectOnStateStartCyclesReachedByHandle               @ 00649f6c  body=38, callers=0
//   SetGameObjectOnStateStartFrameReachedByHandle                @ 00649790  body=32, callers=0
//   SetGameObjectOnStateStartPointReachedByHandle                @ 00649a00  body=45, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0064a7d8
// name:      GetGameObjectOnStateArrowTargetReachedByHandle
// signature: DWS-native: function GetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer): String
// body_size: 48
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateArrowTargetReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0xe0));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064ccc0
// name:      GetGameObjectOnStateCollectingPointReachedByHandle
// signature: DWS-native: function GetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer): String
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer):
   String */

char * __stdcall GetGameObjectOnStateCollectingPointReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x74));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00655a34
// name:      GetGameObjectOnStateDestroyByHandle
// signature: DWS-native: function GetGameObjectOnStateDestroyByHandle(const gohandle: Integer): String
// body_size: 72
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00706090, FUN_007c330c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStateDestroyByHandle(const gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateDestroyByHandle(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,in_stack_00000008);
  if ((iVar3 != 0) && (cVar1 = FUN_007c330c(iVar3), cVar1 != '\0')) {
    pcVar4 = (char *)FUN_00405454(gohandle,*(undefined4 *)
                                            (*(int *)(*(int *)(iVar3 + 200) + 0x28) + 0x18));
    return pcVar4;
  }
  pcVar4 = (char *)FUN_00405400(gohandle);
  return pcVar4;
}


// ====================================================================== //
// addr:      0064a704
// name:      GetGameObjectOnStateDirectionReachedByHandle
// signature: DWS-native: function GetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer): String
// body_size: 61
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateDirectionReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x98));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064a004
// name:      GetGameObjectOnStateDistanceToPointByHandle
// signature: DWS-native: function GetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer): String
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateDistanceToPointByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 100));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00649e5c
// name:      GetGameObjectOnStateEndCyclesReachedByHandle
// signature: DWS-native: function GetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer): String
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateEndCyclesReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xd4) + 0x20));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064969c
// name:      GetGameObjectOnStateEndFrameReachedByHandle
// signature: DWS-native: function GetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer): String
// body_size: 55
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateEndFrameReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(iVar2 + 300));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006498f0
// name:      GetGameObjectOnStateEndPointReachedByHandle
// signature: DWS-native: function GetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer): String
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateEndPointReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x5c));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064c65c
// name:      GetGameObjectOnStateFBEndCyclesReachedByHandle
// signature: DWS-native: function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer): String
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateFBEndCyclesReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xd4) + 0x34));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006495e0
// name:      GetGameObjectOnStateFrameChangedByHandle
// signature: DWS-native: function GetGameObjectOnStateFrameChangedByHandle(gohandle: Integer): String
// body_size: 55
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStateFrameChangedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateFrameChangedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(iVar2 + 0x128));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064ada8
// name:      GetGameObjectOnStateObservationTargetReachedByHandle
// signature: DWS-native: function GetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer): String
// body_size: 48
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer):
   String */

char * __stdcall GetGameObjectOnStateObservationTargetReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x98));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00649814
// name:      GetGameObjectOnStatePointChangedByHandle
// signature: DWS-native: function GetGameObjectOnStatePointChangedByHandle(gohandle: Integer): String
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStatePointChangedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStatePointChangedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x58));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00649f30
// name:      GetGameObjectOnStateStartCyclesReachedByHandle
// signature: DWS-native: function GetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer): String
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateStartCyclesReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xd4) + 0x24));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00649758
// name:      GetGameObjectOnStateStartFrameReachedByHandle
// signature: DWS-native: function GetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer): String
// body_size: 55
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateStartFrameReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(iVar2 + 0x130));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006499c4
// name:      GetGameObjectOnStateStartPointReachedByHandle
// signature: DWS-native: function GetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer): String
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateStartPointReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x60));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064a7a8
// name:      SetGameObjectOnStateArrowTargetReachedByHandle
// signature: DWS-native: procedure SetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer; const state: String)
// body_size: 47
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateArrowTargetReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0xe0,state);
  }
  return;
}


// ====================================================================== //
// addr:      0064ccfc
// name:      SetGameObjectOnStateCollectingPointReachedByHandle
// signature: DWS-native: procedure SetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer; const state: String)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d208c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateCollectingPointReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d208c(*(undefined4 *)(iVar2 + 0xcc),state);
  }
  return;
}


// ====================================================================== //
// addr:      00655a7c
// name:      SetGameObjectOnStateDestroyByHandle
// signature: DWS-native: procedure SetGameObjectOnStateDestroyByHandle(const gohandle: Integer; const state: String)
// body_size: 59
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00706090, FUN_007c330c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateDestroyByHandle(const gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStateDestroyByHandle(int gohandle,char *state)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    cVar1 = FUN_007c330c(iVar3);
    if (cVar1 != '\0') {
      FUN_00405454(*(int *)(*(int *)(iVar3 + 200) + 0x28) + 0x18,state);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064a744
// name:      SetGameObjectOnStateDirectionReachedByHandle
// signature: DWS-native: procedure SetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer; const state: String)
// body_size: 47
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateDirectionReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x98,state);
  }
  return;
}


// ====================================================================== //
// addr:      0064a040
// name:      SetGameObjectOnStateDistanceToPointByHandle
// signature: DWS-native: procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer; const state: String; distance: Float)
// body_size: 57
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer; const state:
   String; distance: Float) */

void __stdcall SetGameObjectOnStateDistanceToPointByHandle(int gohandle,char *state,float distance)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 100,state);
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x54) = distance;
  }
  return;
}


// ====================================================================== //
// addr:      00649e98
// name:      SetGameObjectOnStateEndCyclesReachedByHandle
// signature: DWS-native: procedure SetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer; const state: String)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086f3f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateEndCyclesReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0086f3f8(*(undefined4 *)(iVar2 + 0xd4),state);
  }
  return;
}


// ====================================================================== //
// addr:      006496d4
// name:      SetGameObjectOnStateEndFrameReachedByHandle
// signature: DWS-native: procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer; const state: String)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d05a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStateEndFrameReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d05a4(iVar2,state);
  }
  return;
}


// ====================================================================== //
// addr:      0064992c
// name:      SetGameObjectOnStateEndPointReachedByHandle
// signature: DWS-native: procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer; const state: String)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d2070, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStateEndPointReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d2070(*(undefined4 *)(iVar2 + 0xcc),state);
  }
  return;
}


// ====================================================================== //
// addr:      0064c634
// name:      SetGameObjectOnStateFBEndCyclesReachedByHandle
// signature: DWS-native: procedure SetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer; const state: String)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086f448, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateFBEndCyclesReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0086f448(*(undefined4 *)(iVar2 + 0xd4),state);
  }
  return;
}


// ====================================================================== //
// addr:      00647c50
// name:      SetGameObjectOnStateFollowTargetMoveAway
// signature: DWS-native: procedure SetGameObjectOnStateFollowTargetMoveAway(gohandle: Integer; const aevent: String)
// body_size: 47
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateFollowTargetMoveAway(gohandle: Integer; const aevent:
   String) */

void __stdcall SetGameObjectOnStateFollowTargetMoveAway(int gohandle,char *aevent)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x154,aevent);
  }
  return;
}


// ====================================================================== //
// addr:      00649618
// name:      SetGameObjectOnStateFrameChangedByHandle
// signature: DWS-native: procedure SetGameObjectOnStateFrameChangedByHandle(gohandle: Integer; const state: String)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d0570, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateFrameChangedByHandle(gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStateFrameChangedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d0570(iVar2,state);
  }
  return;
}


// ====================================================================== //
// addr:      0064ad78
// name:      SetGameObjectOnStateObservationTargetReachedByHandle
// signature: DWS-native: procedure SetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer; const state: String)
// body_size: 47
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer;
   const state: String) */

void __stdcall SetGameObjectOnStateObservationTargetReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x98,state);
  }
  return;
}


// ====================================================================== //
// addr:      00649850
// name:      SetGameObjectOnStatePointChangedByHandle
// signature: DWS-native: procedure SetGameObjectOnStatePointChangedByHandle(gohandle: Integer; const state: String)
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStatePointChangedByHandle(gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStatePointChangedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x58,state);
  }
  return;
}


// ====================================================================== //
// addr:      00649f6c
// name:      SetGameObjectOnStateStartCyclesReachedByHandle
// signature: DWS-native: procedure SetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer; const state: String)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086f420, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateStartCyclesReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0086f420(*(undefined4 *)(iVar2 + 0xd4),state);
  }
  return;
}


// ====================================================================== //
// addr:      00649790
// name:      SetGameObjectOnStateStartFrameReachedByHandle
// signature: DWS-native: procedure SetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer; const state: String)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d05d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateStartFrameReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d05d8(iVar2,state);
  }
  return;
}


// ====================================================================== //
// addr:      00649a00
// name:      SetGameObjectOnStateStartPointReachedByHandle
// signature: DWS-native: procedure SetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer; const state: String)
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateStartPointReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x60,state);
  }
  return;
}


