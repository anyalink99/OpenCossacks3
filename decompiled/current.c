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
  undefined *puVar1;
  char **in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(puVar1 + 0x50) + 8) == 0) {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  else {
    puVar1 = GetDMScriptRoot();
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(*(int *)(puVar1 + 0x50) + 8) + 8));
  }
  return (char *)in_stack_00000004;
}


// --- CurrentStateOwner  @006c3100  body=34  c=0/2 ---
//   callees: FUN_008647a0, GetDMScriptRoot


/* DWS-native: function CurrentStateOwner(): Integer */

int __stdcall CurrentStateOwner(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(puVar1 + 0x50) + 8) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_008647a0(*(undefined4 *)(*(int *)(puVar1 + 0x50) + 8));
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
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return (uint)*(byte *)(*(int *)(puVar1 + 0x4c) + 0x198);
}


// --- GetCurrentHDRIndex  @006af940  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetCurrentHDRIndex: Integer */

int __stdcall GetCurrentHDRIndex(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  return *(int *)(*(int *)(*(int *)(puVar1 + 0x148) + 0x68) + 8);
}


// --- GetCurrentMapFileName  @006ac3a4  body=80  c=0/4 ---
//   callees: FUN_0047cf44, FUN_00846868, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetCurrentMapFileName(): String */

char * __stdcall GetCurrentMapFileName(void)

{
  undefined *puVar1;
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
  puVar1 = GetDMScriptRoot();
  FUN_00846868(pcVar2,*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x7c),in_stack_00000004);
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
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  *arayx = *(float *)(*(int *)(puVar1 + 0x4c) + 0xc4);
  puVar1 = GetDMScriptRoot();
  *(undefined4 *)arayy = *(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0xcc);
  puVar1 = GetDMScriptRoot();
  *(float *)arayz = -*(float *)(*(int *)(puVar1 + 0x4c) + 200);
  return;
}


// --- GetCurrentPHDRIndex  @006af984  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetCurrentPHDRIndex: Integer */

int __stdcall GetCurrentPHDRIndex(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  return *(int *)(*(int *)(*(int *)(puVar1 + 0x148) + 0x68) + 8);
}


// --- GetCurrentPlayerName  @00694e68  body=55  c=0/5 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetPlayer, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetCurrentPlayerName(): String */

char * __stdcall GetCurrentPlayerName(void)

{
  char cVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetPlayer();
  if (cVar1 == '\0') {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  else {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0xc));
  }
  return (char *)in_stack_00000004;
}


// --- GetCurrentResolutionMode  @006aede4  body=21  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentResolutionMode: Integer */

int __stdcall GetCurrentResolutionMode(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x54) + 0x30) + 0xf8);
}


// --- GetCurrentStateFileName  @006c538c  body=87  c=0/3 ---
//   callees: FUN_00864888, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetCurrentStateFileName: String */

char * __stdcall GetCurrentStateFileName(void)

{
  char cVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(puVar2 + 0x50) + 8) != 0) {
    puVar2 = GetDMScriptRoot();
    cVar1 = FUN_00864888(*(undefined4 *)(*(int *)(puVar2 + 0x50) + 8));
    if (cVar1 != '\0') {
      puVar2 = GetDMScriptRoot();
      _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(*(int *)(puVar2 + 0x50) + 8) + 0x14));
      return (char *)in_stack_00000004;
    }
  }
  puVar2 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar2 + 0x50) + 0x20));
  return (char *)in_stack_00000004;
}


// --- GetCurrentStateHandle  @006c5344  body=12  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentStateHandle: Integer */

int __stdcall GetCurrentStateHandle(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(puVar1 + 0x50) + 8);
}


// --- GetCurrentStateIndex  @006c5380  body=12  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentStateIndex: Integer */

int __stdcall GetCurrentStateIndex(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(puVar1 + 0x50) + 0xc);
}


// --- GetCurrentStateIsUsedFile  @006c5400  body=34  c=0/2 ---
//   callees: FUN_00864888, GetDMScriptRoot


/* DWS-native: function GetCurrentStateIsUsedFile: Boolean */

bool __stdcall GetCurrentStateIsUsedFile(void)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(puVar2 + 0x50) + 8) != 0) {
    puVar2 = GetDMScriptRoot();
    uVar1 = FUN_00864888(*(undefined4 *)(*(int *)(puVar2 + 0x50) + 8));
    return (bool)uVar1;
  }
  return false;
}


// --- GetCurrentStateMachineFileName  @006c53e4  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetCurrentStateMachineFileName: String */

char * __stdcall GetCurrentStateMachineFileName(void)

{
  undefined *puVar1;
  char **in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(puVar1 + 0x50) + 0x20));
  return (char *)in_stack_00000004;
}


// --- GetCurrentStateMachineHandle  @006c3fd4  body=9  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentStateMachineHandle(): Integer */

int __stdcall GetCurrentStateMachineHandle(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return *(int *)(puVar1 + 0x50);
}


// --- GetCurrentStateName  @006c5350  body=47  c=0/3 ---
//   callees: FUN_00863b2c, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetCurrentStateName: String */

char * __stdcall GetCurrentStateName(void)

{
  undefined *puVar1;
  char *pcVar2;
  char **in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x50) == 0) {
    pcVar2 = _System_LStrClr(in_stack_00000004);
  }
  else {
    puVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00863b2c(*(undefined4 *)(puVar1 + 0x50),in_stack_00000004);
  }
  return pcVar2;
}


// --- GetCurrentStateUsedFileName  @006c5424  body=56  c=0/3 ---
//   callees: GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetCurrentStateUsedFileName: String */

char * __stdcall GetCurrentStateUsedFileName(void)

{
  undefined *puVar1;
  char **in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(puVar1 + 0x50) + 8) == 0) {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  else {
    puVar1 = GetDMScriptRoot();
    _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(*(int *)(puVar1 + 0x50) + 8) + 0x14));
  }
  return (char *)in_stack_00000004;
}


// --- GetCurrentTime  @006ac754  body=35  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentTime(): Float */

float __stdcall GetCurrentTime(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) != 0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = *(undefined **)(*(int *)(puVar1 + 0x4c) + 0x70);
  }
  return (float)puVar1;
}


// --- GetCurrentWaterIndex  @00603c34  body=34  c=0/2 ---
//   callees: FUN_00851c50, GetDMScriptRoot


/* DWS-native: function GetCurrentWaterIndex : Integer */

int __stdcall GetCurrentWaterIndex(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_00851c50(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x28));
    return iVar2;
  }
  return 0;
}


// --- GetCurrentWaterName  @00603bd4  body=53  c=0/3 ---
//   callees: FUN_00851c0c, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetCurrentWaterName : String */

char * __stdcall GetCurrentWaterName(void)

{
  undefined *puVar1;
  char *pcVar2;
  char **in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) == 0) {
    pcVar2 = _System_LStrClr(in_stack_00000004);
  }
  else {
    puVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00851c0c(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x28),
                                  in_stack_00000004);
  }
  return pcVar2;
}


// --- GetCurrentWaterOffset  @006039a4  body=29  c=0/2 ---
//   callees: FUN_00851cb8, GetDMScriptRoot


/* DWS-native: function GetCurrentWaterOffset : Float */

float __stdcall GetCurrentWaterOffset(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00851cb8(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x28));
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
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(puVar1 + 0x4c) + 0x198) = (undefined1)val;
  return;
}


// --- SetCurrentHDRIndex  @006af918  body=37  c=0/3 ---
//   callees: FUN_005d61b0, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetCurrentHDRIndex(hdrindex: Integer) */

void __stdcall SetCurrentHDRIndex(int hdrindex)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  FUN_005d61b0(*(undefined4 *)(*(int *)(puVar1 + 0x148) + 0x68),hdrindex);
  return;
}


// --- SetCurrentPHDRIndex  @006af95c  body=37  c=0/3 ---
//   callees: FUN_005d61b0, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetCurrentPHDRIndex(phdrindex: Integer) */

void __stdcall SetCurrentPHDRIndex(int phdrindex)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  FUN_005d61b0(*(undefined4 *)(*(int *)(puVar1 + 0x148) + 0x68),phdrindex);
  return;
}


// --- SetCurrentScenarioIndex  @006acb60  body=42  c=0/3 ---
//   callees: FUN_007a4bbc, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetCurrentScenarioIndex(index: Integer) */

void __stdcall SetCurrentScenarioIndex(int index)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    FUN_007a4bbc(*(undefined4 *)(puVar1 + 0x44),index);
  }
  return;
}


// --- SetCurrentScenarioName  @006acb34  body=42  c=0/3 ---
//   callees: FUN_007a4c00, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetCurrentScenarioName(const name: String) */

void __stdcall SetCurrentScenarioName(char *name)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    FUN_007a4c00(*(undefined4 *)(puVar1 + 0x44),name);
  }
  return;
}


// --- SetCurrentWaterIndex  @00603c0c  body=40  c=0/2 ---
//   callees: FUN_00851c5c, GetDMScriptRoot


/* DWS-native: procedure SetCurrentWaterIndex(const index : Integer) */

void __stdcall SetCurrentWaterIndex(int index)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) != 0) {
    puVar1 = GetDMScriptRoot();
    FUN_00851c5c(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x28),index);
  }
  return;
}


// --- SetCurrentWaterName  @00603bac  body=40  c=0/2 ---
//   callees: FUN_00851c34, GetDMScriptRoot


/* DWS-native: procedure SetCurrentWaterName(const name : String) */

void __stdcall SetCurrentWaterName(char *name)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) != 0) {
    puVar1 = GetDMScriptRoot();
    FUN_00851c34(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x28),name);
  }
  return;
}


