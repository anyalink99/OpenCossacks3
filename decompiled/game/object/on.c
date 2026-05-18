// =============================================================== //
// Bucket: game/object/on
// Functions: 31
// =============================================================== //
//
// Table of contents:
//   GetGameObjectOnStateArrowTargetReachedByHandle               @ 0064a7d8  body=48, c=0/3
//   GetGameObjectOnStateCollectingPointReachedByHandle           @ 0064ccc0  body=58, c=0/4
//   GetGameObjectOnStateDestroyByHandle                          @ 00655a34  body=72, c=0/5
//   GetGameObjectOnStateDirectionReachedByHandle                 @ 0064a704  body=61, c=0/4
//   GetGameObjectOnStateDistanceToPointByHandle                  @ 0064a004  body=58, c=0/4
//   GetGameObjectOnStateEndCyclesReachedByHandle                 @ 00649e5c  body=58, c=0/4
//   GetGameObjectOnStateEndFrameReachedByHandle                  @ 0064969c  body=55, c=0/4
//   GetGameObjectOnStateEndPointReachedByHandle                  @ 006498f0  body=58, c=0/4
//   GetGameObjectOnStateFBEndCyclesReachedByHandle               @ 0064c65c  body=58, c=0/4
//   GetGameObjectOnStateFrameChangedByHandle                     @ 006495e0  body=55, c=0/4
//   GetGameObjectOnStateObservationTargetReachedByHandle         @ 0064ada8  body=48, c=0/3
//   GetGameObjectOnStatePointChangedByHandle                     @ 00649814  body=58, c=0/4
//   GetGameObjectOnStateStartCyclesReachedByHandle               @ 00649f30  body=58, c=0/4
//   GetGameObjectOnStateStartFrameReachedByHandle                @ 00649758  body=55, c=0/4
//   GetGameObjectOnStateStartPointReachedByHandle                @ 006499c4  body=58, c=0/4
//   SetGameObjectOnStateArrowTargetReachedByHandle               @ 0064a7a8  body=47, c=0/3
//   SetGameObjectOnStateCollectingPointReachedByHandle           @ 0064ccfc  body=38, c=0/3
//   SetGameObjectOnStateDestroyByHandle                          @ 00655a7c  body=59, c=0/4
//   SetGameObjectOnStateDirectionReachedByHandle                 @ 0064a744  body=47, c=0/3
//   SetGameObjectOnStateDistanceToPointByHandle                  @ 0064a040  body=57, c=0/3
//   SetGameObjectOnStateEndCyclesReachedByHandle                 @ 00649e98  body=38, c=0/3
//   SetGameObjectOnStateEndFrameReachedByHandle                  @ 006496d4  body=32, c=0/3
//   SetGameObjectOnStateEndPointReachedByHandle                  @ 0064992c  body=38, c=0/3
//   SetGameObjectOnStateFBEndCyclesReachedByHandle               @ 0064c634  body=38, c=0/3
//   SetGameObjectOnStateFollowTargetMoveAway                     @ 00647c50  body=47, c=0/3
//   SetGameObjectOnStateFrameChangedByHandle                     @ 00649618  body=32, c=0/3
//   SetGameObjectOnStateObservationTargetReachedByHandle         @ 0064ad78  body=47, c=0/3
//   SetGameObjectOnStatePointChangedByHandle                     @ 00649850  body=45, c=0/3
//   SetGameObjectOnStateStartCyclesReachedByHandle               @ 00649f6c  body=38, c=0/3
//   SetGameObjectOnStateStartFrameReachedByHandle                @ 00649790  body=32, c=0/3
//   SetGameObjectOnStateStartPointReachedByHandle                @ 00649a00  body=45, c=0/3
//
// =============================================================== //

// --- GetGameObjectOnStateArrowTargetReachedByHandle  @0064a7d8  body=48  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: function GetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateArrowTargetReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    pcVar3 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0xe0));
  }
  return pcVar3;
}


// --- GetGameObjectOnStateCollectingPointReachedByHandle  @0064ccc0  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer):
   String */

char * __stdcall GetGameObjectOnStateCollectingPointReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x74));
  }
  return pcVar3;
}


// --- GetGameObjectOnStateDestroyByHandle  @00655a34  body=72  c=0/5 ---
//   callees: FUN_007c330c, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateDestroyByHandle(const gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateDestroyByHandle(int gohandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,in_stack_00000008);
  if ((iVar3 != 0) && (cVar1 = FUN_007c330c(iVar3), cVar1 != '\0')) {
    pcVar4 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)
                                               (*(int *)(*(int *)(iVar3 + 200) + 0x28) + 0x18));
    return pcVar4;
  }
  pcVar4 = (char *)_System_LStrClr(gohandle);
  return pcVar4;
}


// --- GetGameObjectOnStateDirectionReachedByHandle  @0064a704  body=61  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateDirectionReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x98));
  }
  return pcVar3;
}


// --- GetGameObjectOnStateDistanceToPointByHandle  @0064a004  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateDistanceToPointByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 100));
  }
  return pcVar3;
}


// --- GetGameObjectOnStateEndCyclesReachedByHandle  @00649e5c  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateEndCyclesReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xd4) + 0x20));
  }
  return pcVar3;
}


// --- GetGameObjectOnStateEndFrameReachedByHandle  @0064969c  body=55  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateEndFrameReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(iVar2 + 300));
  }
  return pcVar3;
}


// --- GetGameObjectOnStateEndPointReachedByHandle  @006498f0  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateEndPointReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x5c));
  }
  return pcVar3;
}


// --- GetGameObjectOnStateFBEndCyclesReachedByHandle  @0064c65c  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateFBEndCyclesReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xd4) + 0x34));
  }
  return pcVar3;
}


// --- GetGameObjectOnStateFrameChangedByHandle  @006495e0  body=55  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateFrameChangedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateFrameChangedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(iVar2 + 0x128));
  }
  return pcVar3;
}


// --- GetGameObjectOnStateObservationTargetReachedByHandle  @0064ada8  body=48  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: function GetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer):
   String */

char * __stdcall GetGameObjectOnStateObservationTargetReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    pcVar3 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x98));
  }
  return pcVar3;
}


// --- GetGameObjectOnStatePointChangedByHandle  @00649814  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStatePointChangedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStatePointChangedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x58));
  }
  return pcVar3;
}


// --- GetGameObjectOnStateStartCyclesReachedByHandle  @00649f30  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateStartCyclesReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xd4) + 0x24));
  }
  return pcVar3;
}


// --- GetGameObjectOnStateStartFrameReachedByHandle  @00649758  body=55  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateStartFrameReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(iVar2 + 0x130));
  }
  return pcVar3;
}


// --- GetGameObjectOnStateStartPointReachedByHandle  @006499c4  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateStartPointReachedByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x60));
  }
  return pcVar3;
}


// --- SetGameObjectOnStateArrowTargetReachedByHandle  @0064a7a8  body=47  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateArrowTargetReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 0xe0,state);
  }
  return;
}


// --- SetGameObjectOnStateCollectingPointReachedByHandle  @0064ccfc  body=38  c=0/3 ---
//   callees: FUN_007d208c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateCollectingPointReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d208c(*(undefined4 *)(iVar2 + 0xcc),state);
  }
  return;
}


// --- SetGameObjectOnStateDestroyByHandle  @00655a7c  body=59  c=0/4 ---
//   callees: FUN_007c330c, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectOnStateDestroyByHandle(const gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStateDestroyByHandle(int gohandle,char *state)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohandle);
  if (iVar3 != 0) {
    cVar1 = FUN_007c330c(iVar3);
    if (cVar1 != '\0') {
      _System_LStrAsg(*(int *)(*(int *)(iVar3 + 200) + 0x28) + 0x18,state);
    }
  }
  return;
}


// --- SetGameObjectOnStateDirectionReachedByHandle  @0064a744  body=47  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateDirectionReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 0x98,state);
  }
  return;
}


// --- SetGameObjectOnStateDistanceToPointByHandle  @0064a040  body=57  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer; const state:
   String; distance: Float) */

void __stdcall SetGameObjectOnStateDistanceToPointByHandle(int gohandle,char *state,float distance)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 100,state);
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x54) = distance;
  }
  return;
}


// --- SetGameObjectOnStateEndCyclesReachedByHandle  @00649e98  body=38  c=0/3 ---
//   callees: FUN_0086f3f8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateEndCyclesReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0086f3f8(*(undefined4 *)(iVar2 + 0xd4),state);
  }
  return;
}


// --- SetGameObjectOnStateEndFrameReachedByHandle  @006496d4  body=32  c=0/3 ---
//   callees: FUN_007d05a4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStateEndFrameReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d05a4(iVar2,state);
  }
  return;
}


// --- SetGameObjectOnStateEndPointReachedByHandle  @0064992c  body=38  c=0/3 ---
//   callees: FUN_007d2070, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStateEndPointReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d2070(*(undefined4 *)(iVar2 + 0xcc),state);
  }
  return;
}


// --- SetGameObjectOnStateFBEndCyclesReachedByHandle  @0064c634  body=38  c=0/3 ---
//   callees: FUN_0086f448, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateFBEndCyclesReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0086f448(*(undefined4 *)(iVar2 + 0xd4),state);
  }
  return;
}


// --- SetGameObjectOnStateFollowTargetMoveAway  @00647c50  body=47  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectOnStateFollowTargetMoveAway(gohandle: Integer; const aevent:
   String) */

void __stdcall SetGameObjectOnStateFollowTargetMoveAway(int gohandle,char *aevent)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 0x154,aevent);
  }
  return;
}


// --- SetGameObjectOnStateFrameChangedByHandle  @00649618  body=32  c=0/3 ---
//   callees: FUN_007d0570, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateFrameChangedByHandle(gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStateFrameChangedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d0570(iVar2,state);
  }
  return;
}


// --- SetGameObjectOnStateObservationTargetReachedByHandle  @0064ad78  body=47  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer;
   const state: String) */

void __stdcall SetGameObjectOnStateObservationTargetReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 0x98,state);
  }
  return;
}


// --- SetGameObjectOnStatePointChangedByHandle  @00649850  body=45  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectOnStatePointChangedByHandle(gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStatePointChangedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 0x58,state);
  }
  return;
}


// --- SetGameObjectOnStateStartCyclesReachedByHandle  @00649f6c  body=38  c=0/3 ---
//   callees: FUN_0086f420, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateStartCyclesReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0086f420(*(undefined4 *)(iVar2 + 0xd4),state);
  }
  return;
}


// --- SetGameObjectOnStateStartFrameReachedByHandle  @00649790  body=32  c=0/3 ---
//   callees: FUN_007d05d8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateStartFrameReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d05d8(iVar2,state);
  }
  return;
}


// --- SetGameObjectOnStateStartPointReachedByHandle  @00649a00  body=45  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateStartPointReachedByHandle(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    _System_LStrAsg(*(int *)(iVar2 + 0xcc) + 0x60,state);
  }
  return;
}


