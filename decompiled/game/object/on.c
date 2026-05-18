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
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  pcVar2 = (char *)0x0;
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xcc + 0xe0));
    pcVar2 = (char *)gohandle;
  }
  return pcVar2;
}


// --- GetGameObjectOnStateCollectingPointReachedByHandle  @0064ccc0  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer):
   String */

char * __stdcall GetGameObjectOnStateCollectingPointReachedByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xcc + 0x74));
  }
  return (char *)gohandle;
}


// --- GetGameObjectOnStateDestroyByHandle  @00655a34  body=72  c=0/5 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr, _TGameObject_IsSyncContextValid


/* DWS-native: function GetGameObjectOnStateDestroyByHandle(const gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateDestroyByHandle(int gohandle)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  char *pcVar3;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if ((pTVar2 != (TGameObject *)0x0) &&
     (cVar1 = _TGameObject_IsSyncContextValid(pTVar2), cVar1 != '\0')) {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)(pTVar2->sync_wrapper + 0x28) + 0x18));
    return (char *)gohandle;
  }
  pcVar3 = _System_LStrClr((char **)gohandle);
  return pcVar3;
}


// --- GetGameObjectOnStateDirectionReachedByHandle  @0064a704  body=61  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateDirectionReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateDirectionReachedByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xcc + 0x98));
  }
  return (char *)gohandle;
}


// --- GetGameObjectOnStateDistanceToPointByHandle  @0064a004  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateDistanceToPointByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xcc + 100));
  }
  return (char *)gohandle;
}


// --- GetGameObjectOnStateEndCyclesReachedByHandle  @00649e5c  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateEndCyclesReachedByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xd4 + 0x20));
  }
  return (char *)gohandle;
}


// --- GetGameObjectOnStateEndFrameReachedByHandle  @0064969c  body=55  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateEndFrameReachedByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)&pTVar1->field_0x12c);
  }
  return (char *)gohandle;
}


// --- GetGameObjectOnStateEndPointReachedByHandle  @006498f0  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateEndPointReachedByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xcc + 0x5c));
  }
  return (char *)gohandle;
}


// --- GetGameObjectOnStateFBEndCyclesReachedByHandle  @0064c65c  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateFBEndCyclesReachedByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xd4 + 0x34));
  }
  return (char *)gohandle;
}


// --- GetGameObjectOnStateFrameChangedByHandle  @006495e0  body=55  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateFrameChangedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateFrameChangedByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)&pTVar1->field_0x128);
  }
  return (char *)gohandle;
}


// --- GetGameObjectOnStateObservationTargetReachedByHandle  @0064ada8  body=48  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: function GetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer):
   String */

char * __stdcall GetGameObjectOnStateObservationTargetReachedByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  pcVar2 = (char *)0x0;
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xcc + 0x98));
    pcVar2 = (char *)gohandle;
  }
  return pcVar2;
}


// --- GetGameObjectOnStatePointChangedByHandle  @00649814  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStatePointChangedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStatePointChangedByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xcc + 0x58));
  }
  return (char *)gohandle;
}


// --- GetGameObjectOnStateStartCyclesReachedByHandle  @00649f30  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateStartCyclesReachedByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xd4 + 0x24));
  }
  return (char *)gohandle;
}


// --- GetGameObjectOnStateStartFrameReachedByHandle  @00649758  body=55  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateStartFrameReachedByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)&pTVar1->field_0x130);
  }
  return (char *)gohandle;
}


// --- GetGameObjectOnStateStartPointReachedByHandle  @006499c4  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectOnStateStartPointReachedByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xcc + 0x60));
  }
  return (char *)gohandle;
}


// --- SetGameObjectOnStateArrowTargetReachedByHandle  @0064a7a8  body=47  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectOnStateArrowTargetReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateArrowTargetReachedByHandle(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)(*(int *)&pTVar1->field_0xcc + 0xe0),state);
  }
  return;
}


// --- SetGameObjectOnStateCollectingPointReachedByHandle  @0064ccfc  body=38  c=0/3 ---
//   callees: FUN_007d208c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateCollectingPointReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateCollectingPointReachedByHandle(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d208c(*(undefined4 *)&pTVar1->field_0xcc,state);
  }
  return;
}


// --- SetGameObjectOnStateDestroyByHandle  @00655a7c  body=59  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _TGameObject_IsSyncContextValid


/* DWS-native: procedure SetGameObjectOnStateDestroyByHandle(const gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStateDestroyByHandle(int gohandle,char *state)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    cVar1 = _TGameObject_IsSyncContextValid(pTVar2);
    if (cVar1 != '\0') {
      _System_LStrAsg((char **)(*(int *)(pTVar2->sync_wrapper + 0x28) + 0x18),state);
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
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)(*(int *)&pTVar1->field_0xcc + 0x98),state);
  }
  return;
}


// --- SetGameObjectOnStateDistanceToPointByHandle  @0064a040  body=57  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectOnStateDistanceToPointByHandle(gohandle: Integer; const state:
   String; distance: Float) */

void __stdcall SetGameObjectOnStateDistanceToPointByHandle(int gohandle,char *state,float distance)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)(*(int *)&pTVar1->field_0xcc + 100),state);
    *(float *)(*(int *)&pTVar1->field_0xcc + 0x54) = distance;
  }
  return;
}


// --- SetGameObjectOnStateEndCyclesReachedByHandle  @00649e98  body=38  c=0/3 ---
//   callees: FUN_0086f3f8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateEndCyclesReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateEndCyclesReachedByHandle(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_0086f3f8(*(undefined4 *)&pTVar1->field_0xd4,state);
  }
  return;
}


// --- SetGameObjectOnStateEndFrameReachedByHandle  @006496d4  body=32  c=0/3 ---
//   callees: FUN_007d05a4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateEndFrameReachedByHandle(gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStateEndFrameReachedByHandle(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d05a4(pTVar1,state);
  }
  return;
}


// --- SetGameObjectOnStateEndPointReachedByHandle  @0064992c  body=38  c=0/3 ---
//   callees: FUN_007d2070, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateEndPointReachedByHandle(gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStateEndPointReachedByHandle(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d2070(*(undefined4 *)&pTVar1->field_0xcc,state);
  }
  return;
}


// --- SetGameObjectOnStateFBEndCyclesReachedByHandle  @0064c634  body=38  c=0/3 ---
//   callees: FUN_0086f448, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateFBEndCyclesReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateFBEndCyclesReachedByHandle(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_0086f448(*(undefined4 *)&pTVar1->field_0xd4,state);
  }
  return;
}


// --- SetGameObjectOnStateFollowTargetMoveAway  @00647c50  body=47  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectOnStateFollowTargetMoveAway(gohandle: Integer; const aevent:
   String) */

void __stdcall SetGameObjectOnStateFollowTargetMoveAway(int gohandle,char *aevent)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)(*(int *)&pTVar1->field_0xcc + 0x154),aevent);
  }
  return;
}


// --- SetGameObjectOnStateFrameChangedByHandle  @00649618  body=32  c=0/3 ---
//   callees: FUN_007d0570, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateFrameChangedByHandle(gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStateFrameChangedByHandle(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d0570(pTVar1,state);
  }
  return;
}


// --- SetGameObjectOnStateObservationTargetReachedByHandle  @0064ad78  body=47  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectOnStateObservationTargetReachedByHandle(gohandle: Integer;
   const state: String) */

void __stdcall SetGameObjectOnStateObservationTargetReachedByHandle(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)(*(int *)&pTVar1->field_0xcc + 0x98),state);
  }
  return;
}


// --- SetGameObjectOnStatePointChangedByHandle  @00649850  body=45  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectOnStatePointChangedByHandle(gohandle: Integer; const state:
   String) */

void __stdcall SetGameObjectOnStatePointChangedByHandle(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)(*(int *)&pTVar1->field_0xcc + 0x58),state);
  }
  return;
}


// --- SetGameObjectOnStateStartCyclesReachedByHandle  @00649f6c  body=38  c=0/3 ---
//   callees: FUN_0086f420, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateStartCyclesReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateStartCyclesReachedByHandle(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_0086f420(*(undefined4 *)&pTVar1->field_0xd4,state);
  }
  return;
}


// --- SetGameObjectOnStateStartFrameReachedByHandle  @00649790  body=32  c=0/3 ---
//   callees: FUN_007d05d8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectOnStateStartFrameReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateStartFrameReachedByHandle(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d05d8(pTVar1,state);
  }
  return;
}


// --- SetGameObjectOnStateStartPointReachedByHandle  @00649a00  body=45  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectOnStateStartPointReachedByHandle(gohandle: Integer; const
   state: String) */

void __stdcall SetGameObjectOnStateStartPointReachedByHandle(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)(*(int *)&pTVar1->field_0xcc + 0x60),state);
  }
  return;
}


