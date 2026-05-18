// =============================================================== //
// Bucket: current
// Functions: 33
// =============================================================== //
//
// Table of contents:
//   CurrentState                                                 @ 006c3124  body=56, c=0/3
//   CurrentStateOwner                                            @ 006c3100  body=34, c=0/2
//   GetCurrentAIRegionHandle                                     @ 006aef28  body=33, c=0/2
//   GetCurrentAIRegionIncludeEvent                               @ 006a92ec  body=33, c=0/2
//   GetCurrentAIRegionName                                       @ 006a92b0  body=60, c=0/4
//   GetCurrentColorTableIndex                                    @ 00603978  body=20, c=0/2
//   GetCurrentGameMapType                                        @ 006ae9bc  body=16, c=0/1
//   GetCurrentHDRIndex                                           @ 006af940  body=26, c=0/2
//   GetCurrentMapFileName                                        @ 006ac3a4  body=80, c=0/4
//   GetCurrentMouseWorldCoord                                    @ 006787e4  body=67, c=0/1
//   GetCurrentPHDRIndex                                          @ 006af984  body=26, c=0/2
//   GetCurrentPlayerName                                         @ 00694e68  body=55, c=0/5
//   GetCurrentResolutionMode                                     @ 006aede4  body=21, c=0/1
//   GetCurrentStateFileName                                      @ 006c538c  body=87, c=0/3
//   GetCurrentStateHandle                                        @ 006c5344  body=12, c=0/1
//   GetCurrentStateIndex                                         @ 006c5380  body=12, c=0/1
//   GetCurrentStateIsUsedFile                                    @ 006c5400  body=34, c=0/2
//   GetCurrentStateMachineFileName                               @ 006c53e4  body=26, c=0/2
//   GetCurrentStateMachineHandle                                 @ 006c3fd4  body=9, c=0/1
//   GetCurrentStateName                                          @ 006c5350  body=47, c=0/3
//   GetCurrentStateUsedFileName                                  @ 006c5424  body=56, c=0/3
//   GetCurrentTime                                               @ 006ac754  body=35, c=0/1
//   GetCurrentWaterIndex                                         @ 00603c34  body=34, c=0/2
//   GetCurrentWaterName                                          @ 00603bd4  body=53, c=0/3
//   GetCurrentWaterOffset                                        @ 006039a4  body=29, c=0/2
//   SetCurrentColorTableIndex                                    @ 00603958  body=31, c=0/3
//   SetCurrentGameMapType                                        @ 006ae9cc  body=24, c=0/1
//   SetCurrentHDRIndex                                           @ 006af918  body=37, c=0/3
//   SetCurrentPHDRIndex                                          @ 006af95c  body=37, c=0/3
//   SetCurrentScenarioIndex                                      @ 006acb60  body=42, c=0/3
//   SetCurrentScenarioName                                       @ 006acb34  body=42, c=0/3
//   SetCurrentWaterIndex                                         @ 00603c0c  body=40, c=0/2
//   SetCurrentWaterName                                          @ 00603bac  body=40, c=0/2
//
// =============================================================== //

// --- CurrentState  @006c3124  body=56  c=0/3 ---
//   callees: GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function CurrentState(): String */

char * __stdcall CurrentState(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(pDVar1->exec_context + 8) == 0) {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(pDVar1->exec_context + 8) + 8));
  }
  return (char *)in_stack_00000004;
}


// --- CurrentStateOwner  @006c3100  body=34  c=0/2 ---
//   callees: FUN_008647a0, GetDMScriptRoot


/* DWS-native: function CurrentStateOwner(): Integer */

int __stdcall CurrentStateOwner(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(pDVar1->exec_context + 8) != 0) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_008647a0(*(undefined4 *)(pDVar1->exec_context + 8));
    return iVar2;
  }
  return 0;
}


// --- GetCurrentAIRegionHandle  @006aef28  body=33  c=0/2 ---
//   callees: GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetCurrentAIRegionHandle: Integer) */

int __stdcall GetCurrentAIRegionHandle(void)

{
  undefined *puVar1;
  
  GetDMScriptRoot();
  puVar1 = GetAIRegionManager();
  if (*(int *)(puVar1 + 0x44) != 0) {
    GetDMScriptRoot();
    puVar1 = GetAIRegionManager();
    return *(int *)(puVar1 + 0x44);
  }
  return 0;
}


// --- GetCurrentAIRegionIncludeEvent  @006a92ec  body=33  c=0/2 ---
//   callees: GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetCurrentAIRegionIncludeEvent:Boolean */

bool __stdcall GetCurrentAIRegionIncludeEvent(void)

{
  undefined *puVar1;
  
  GetDMScriptRoot();
  puVar1 = GetAIRegionManager();
  if (*(int *)(puVar1 + 0x44) != 0) {
    GetDMScriptRoot();
    puVar1 = GetAIRegionManager();
    return (bool)puVar1[0x48];
  }
  return false;
}


// --- GetCurrentAIRegionName  @006a92b0  body=60  c=0/4 ---
//   callees: GetAIRegionManager, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetCurrentAIRegionName:String */

char * __stdcall GetCurrentAIRegionName(void)

{
  undefined *puVar1;
  char **in_stack_00000004;
  
  GetDMScriptRoot();
  puVar1 = GetAIRegionManager();
  if (*(int *)(puVar1 + 0x44) == 0) {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    puVar1 = GetAIRegionManager();
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar1 + 0x44) + 0xc));
  }
  return (char *)in_stack_00000004;
}


// --- GetCurrentColorTableIndex  @00603978  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetCurrentColorTableIndex : Integer */

int __stdcall GetCurrentColorTableIndex(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  return *(int *)(*(int *)(iVar1 + 0xa8) + 0x40);
}


// --- GetCurrentGameMapType  @006ae9bc  body=16  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentGameMapType: Integer */

int __stdcall GetCurrentGameMapType(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (uint)(byte)pDVar1->submanager->field_0x198;
}


// --- GetCurrentHDRIndex  @006af940  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetCurrentHDRIndex: Integer */

int __stdcall GetCurrentHDRIndex(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return *(int *)(*(int *)(*(int *)(puVar2 + 0x148) + 0x68) + 8);
}


// --- GetCurrentMapFileName  @006ac3a4  body=80  c=0/4 ---
//   callees: FUN_0047cf44, FUN_00846868, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetCurrentMapFileName(): String */

char * __stdcall GetCurrentMapFileName(void)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000004;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_006ac3f4;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_0047cf44(*(undefined4 *)PTR_DAT_008fc6ac,&local_8);
  pcVar2 = local_8;
  pDVar1 = GetDMScriptRoot();
  FUN_00846868(pcVar2,*(undefined4 *)&pDVar1->submanager->field_0x7c,in_stack_00000004);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006ac3fb;
  puStack_10 = (undefined1 *)0x6ac3f3;
  pcVar2 = _System_LStrClr(&local_8);
  return pcVar2;
}


// --- GetCurrentMouseWorldCoord  @006787e4  body=67  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure GetCurrentMouseWorldCoord(var arayx, arayy, arayz: Float) */

void __stdcall GetCurrentMouseWorldCoord(float *arayx,float arayy,float arayz)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *arayx = *(float *)&pDVar1->submanager->field_0xc4;
  pDVar1 = GetDMScriptRoot();
  *(undefined4 *)arayy = *(undefined4 *)&pDVar1->submanager->field_0xcc;
  pDVar1 = GetDMScriptRoot();
  *(float *)arayz = -*(float *)&pDVar1->submanager->field_0xc8;
  return;
}


// --- GetCurrentPHDRIndex  @006af984  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetCurrentPHDRIndex: Integer */

int __stdcall GetCurrentPHDRIndex(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return *(int *)(*(int *)(*(int *)(puVar2 + 0x148) + 0x68) + 8);
}


// --- GetCurrentPlayerName  @00694e68  body=55  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetPlayer, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetCurrentPlayerName(): String */

char * __stdcall GetCurrentPlayerName(void)

{
  char cVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  char **in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetPlayer();
  if (cVar1 == '\0') {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  else {
    root = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget((undefined *)root);
    _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0xc));
  }
  return (char *)in_stack_00000004;
}


// --- GetCurrentResolutionMode  @006aede4  body=21  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentResolutionMode: Integer */

int __stdcall GetCurrentResolutionMode(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)&pDVar1->submanager->field_0x54 + 0x30) + 0xf8);
}


// --- GetCurrentStateFileName  @006c538c  body=87  c=0/3 ---
//   callees: FUN_00864888, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetCurrentStateFileName: String */

char * __stdcall GetCurrentStateFileName(void)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  char **in_stack_00000004;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(pDVar2->exec_context + 8) != 0) {
    pDVar2 = GetDMScriptRoot();
    cVar1 = FUN_00864888(*(undefined4 *)(pDVar2->exec_context + 8));
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(pDVar2->exec_context + 8) + 0x14));
      return (char *)in_stack_00000004;
    }
  }
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)(pDVar2->exec_context + 0x20));
  return (char *)in_stack_00000004;
}


// --- GetCurrentStateHandle  @006c5344  body=12  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentStateHandle: Integer */

int __stdcall GetCurrentStateHandle(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)(pDVar1->exec_context + 8);
}


// --- GetCurrentStateIndex  @006c5380  body=12  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentStateIndex: Integer */

int __stdcall GetCurrentStateIndex(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)(pDVar1->exec_context + 0xc);
}


// --- GetCurrentStateIsUsedFile  @006c5400  body=34  c=0/2 ---
//   callees: FUN_00864888, GetDMScriptRoot


/* DWS-native: function GetCurrentStateIsUsedFile: Boolean */

bool __stdcall GetCurrentStateIsUsedFile(void)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(pDVar2->exec_context + 8) != 0) {
    pDVar2 = GetDMScriptRoot();
    uVar1 = FUN_00864888(*(undefined4 *)(pDVar2->exec_context + 8));
    return (bool)uVar1;
  }
  return false;
}


// --- GetCurrentStateMachineFileName  @006c53e4  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetCurrentStateMachineFileName: String */

char * __stdcall GetCurrentStateMachineFileName(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)(pDVar1->exec_context + 0x20));
  return (char *)in_stack_00000004;
}


// --- GetCurrentStateMachineHandle  @006c3fd4  body=9  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentStateMachineHandle(): Integer */

int __stdcall GetCurrentStateMachineHandle(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (int)pDVar1->exec_context;
}


// --- GetCurrentStateName  @006c5350  body=47  c=0/3 ---
//   callees: FUN_00863b2c, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetCurrentStateName: String */

char * __stdcall GetCurrentStateName(void)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->exec_context == (undefined *)0x0) {
    pcVar2 = _System_LStrClr(in_stack_00000004);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00863b2c(pDVar1->exec_context,in_stack_00000004);
  }
  return pcVar2;
}


// --- GetCurrentStateUsedFileName  @006c5424  body=56  c=0/3 ---
//   callees: GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetCurrentStateUsedFileName: String */

char * __stdcall GetCurrentStateUsedFileName(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(pDVar1->exec_context + 8) == 0) {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(pDVar1->exec_context + 8) + 0x14));
  }
  return (char *)in_stack_00000004;
}


// --- GetCurrentTime  @006ac754  body=35  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentTime(): Float */

float __stdcall GetCurrentTime(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    pDVar1 = (DMScriptRoot *)pDVar1->submanager->cadencer;
  }
  return (float)pDVar1;
}


// --- GetCurrentWaterIndex  @00603c34  body=34  c=0/2 ---
//   callees: FUN_00851c50, GetDMScriptRoot


/* DWS-native: function GetCurrentWaterIndex : Integer */

int __stdcall GetCurrentWaterIndex(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_00851c50(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x28));
    return iVar2;
  }
  return 0;
}


// --- GetCurrentWaterName  @00603bd4  body=53  c=0/3 ---
//   callees: FUN_00851c0c, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetCurrentWaterName : String */

char * __stdcall GetCurrentWaterName(void)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    pcVar2 = _System_LStrClr(in_stack_00000004);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00851c0c(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x28),
                                  in_stack_00000004);
  }
  return pcVar2;
}


// --- GetCurrentWaterOffset  @006039a4  body=29  c=0/2 ---
//   callees: FUN_00851cb8, GetDMScriptRoot


/* DWS-native: function GetCurrentWaterOffset : Float */

float __stdcall GetCurrentWaterOffset(void)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00851cb8(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x28));
  return fVar2;
}


// --- SetCurrentColorTableIndex  @00603958  body=31  c=0/3 ---
//   callees: FUN_005883e4, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetCurrentColorTableIndex(index : Integer) */

void __stdcall SetCurrentColorTableIndex(int index)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  FUN_005883e4(*(undefined4 *)(iVar1 + 0xa8),index);
  return;
}


// --- SetCurrentGameMapType  @006ae9cc  body=24  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetCurrentGameMapType(const val: Integer) */

void __stdcall SetCurrentGameMapType(int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  pDVar1->submanager->field_0x198 = (undefined1)val;
  return;
}


// --- SetCurrentHDRIndex  @006af918  body=37  c=0/3 ---
//   callees: FUN_005d61b0, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetCurrentHDRIndex(hdrindex: Integer) */

void __stdcall SetCurrentHDRIndex(int hdrindex)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_005d61b0(*(undefined4 *)(*(int *)(puVar2 + 0x148) + 0x68),hdrindex);
  return;
}


// --- SetCurrentPHDRIndex  @006af95c  body=37  c=0/3 ---
//   callees: FUN_005d61b0, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetCurrentPHDRIndex(phdrindex: Integer) */

void __stdcall SetCurrentPHDRIndex(int phdrindex)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_005d61b0(*(undefined4 *)(*(int *)(puVar2 + 0x148) + 0x68),phdrindex);
  return;
}


// --- SetCurrentScenarioIndex  @006acb60  body=42  c=0/3 ---
//   callees: FUN_007a4bbc, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetCurrentScenarioIndex(index: Integer) */

void __stdcall SetCurrentScenarioIndex(int index)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 != (undefined *)0x0) {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    FUN_007a4bbc(*(undefined4 *)(puVar2 + 0x44),index);
  }
  return;
}


// --- SetCurrentScenarioName  @006acb34  body=42  c=0/3 ---
//   callees: FUN_007a4c00, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetCurrentScenarioName(const name: String) */

void __stdcall SetCurrentScenarioName(char *name)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 != (undefined *)0x0) {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    FUN_007a4c00(*(undefined4 *)(puVar2 + 0x44),name);
  }
  return;
}


// --- SetCurrentWaterIndex  @00603c0c  body=40  c=0/2 ---
//   callees: FUN_00851c5c, GetDMScriptRoot


/* DWS-native: procedure SetCurrentWaterIndex(const index : Integer) */

void __stdcall SetCurrentWaterIndex(int index)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_00851c5c(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x28),index);
  }
  return;
}


// --- SetCurrentWaterName  @00603bac  body=40  c=0/2 ---
//   callees: FUN_00851c34, GetDMScriptRoot


/* DWS-native: procedure SetCurrentWaterName(const name : String) */

void __stdcall SetCurrentWaterName(char *name)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_00851c34(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x28),name);
  }
  return;
}


