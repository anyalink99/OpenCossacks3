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
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar1 + 0x50) + 8) == 0) {
    pcVar2 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x50) + 8) + 8));
  }
  return pcVar2;
}


// --- CurrentStateOwner  @006c3100  body=34  c=0/2 ---
//   callees: FUN_008647a0, GetDMScriptRoot


/* DWS-native: function CurrentStateOwner(): Integer */

int __stdcall CurrentStateOwner(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar1 + 0x50) + 8) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_008647a0(*(undefined4 *)(*(int *)(iVar1 + 0x50) + 8));
    return iVar1;
  }
  return 0;
}


// --- GetCurrentAIRegionHandle  @006aef28  body=33  c=0/2 ---
//   callees: GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetCurrentAIRegionHandle: Integer) */

int __stdcall GetCurrentAIRegionHandle(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (*(int *)(iVar1 + 0x44) != 0) {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    return *(int *)(iVar1 + 0x44);
  }
  return 0;
}


// --- GetCurrentAIRegionIncludeEvent  @006a92ec  body=33  c=0/2 ---
//   callees: GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetCurrentAIRegionIncludeEvent:Boolean */

bool __stdcall GetCurrentAIRegionIncludeEvent(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (*(int *)(iVar1 + 0x44) != 0) {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    return (bool)*(undefined1 *)(iVar1 + 0x48);
  }
  return false;
}


// --- GetCurrentAIRegionName  @006a92b0  body=60  c=0/4 ---
//   callees: GetAIRegionManager, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetCurrentAIRegionName:String */

char * __stdcall GetCurrentAIRegionName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (*(int *)(iVar1 + 0x44) == 0) {
    pcVar2 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(*(int *)(iVar1 + 0x44) + 0xc)
                                    );
  }
  return pcVar2;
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
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (uint)*(byte *)(*(int *)(iVar1 + 0x4c) + 0x198);
}


// --- GetCurrentHDRIndex  @006af940  body=26  c=0/2 ---
//   callees: FUN_007101f0, GetDMScriptRoot


/* DWS-native: function GetCurrentHDRIndex: Integer */

int __stdcall GetCurrentHDRIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x148) + 0x68) + 8);
}


// --- GetCurrentMapFileName  @006ac3a4  body=80  c=0/4 ---
//   callees: FUN_0047cf44, FUN_00846868, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetCurrentMapFileName(): String */

char * __stdcall GetCurrentMapFileName(void)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000004;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_006ac3f4;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_0047cf44(*(undefined4 *)PTR_DAT_008fc6ac,&local_8);
  uVar2 = local_8;
  iVar3 = GetDMScriptRoot();
  FUN_00846868(uVar2,*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x7c),in_stack_00000004);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006ac3fb;
  puStack_10 = (undefined1 *)0x6ac3f3;
  pcVar4 = (char *)_System_LStrClr(&local_8,uStack_14,puVar1);
  return pcVar4;
}


// --- GetCurrentMouseWorldCoord  @006787e4  body=67  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure GetCurrentMouseWorldCoord(var arayx, arayy, arayz: Float) */

void __stdcall GetCurrentMouseWorldCoord(float *arayx,float arayy,float arayz)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *arayx = *(float *)(*(int *)(iVar1 + 0x4c) + 0xc4);
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)arayy = *(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0xcc);
  iVar1 = GetDMScriptRoot();
  *(float *)arayz = -*(float *)(*(int *)(iVar1 + 0x4c) + 200);
  return;
}


// --- GetCurrentPHDRIndex  @006af984  body=26  c=0/2 ---
//   callees: FUN_007101f0, GetDMScriptRoot


/* DWS-native: function GetCurrentPHDRIndex: Integer */

int __stdcall GetCurrentPHDRIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x148) + 0x68) + 8);
}


// --- GetCurrentPlayerName  @00694e68  body=55  c=0/5 ---
//   callees: FUN_00705d90, GetCurrentExecutionTarget, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetCurrentPlayerName(): String */

char * __stdcall GetCurrentPlayerName(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d90();
  if (cVar1 == '\0') {
    pcVar3 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetCurrentExecutionTarget();
    pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar2 + 0xc));
  }
  return pcVar3;
}


// --- GetCurrentResolutionMode  @006aede4  body=21  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentResolutionMode: Integer */

int __stdcall GetCurrentResolutionMode(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x54) + 0x30) + 0xf8);
}


// --- GetCurrentStateFileName  @006c538c  body=87  c=0/3 ---
//   callees: FUN_00864888, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetCurrentStateFileName: String */

char * __stdcall GetCurrentStateFileName(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar2 + 0x50) + 8) != 0) {
    iVar2 = GetDMScriptRoot();
    cVar1 = FUN_00864888(*(undefined4 *)(*(int *)(iVar2 + 0x50) + 8));
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,
                                       *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x50) + 8) + 0x14))
      ;
      return pcVar3;
    }
  }
  iVar2 = GetDMScriptRoot();
  pcVar3 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0x50) + 0x20))
  ;
  return pcVar3;
}


// --- GetCurrentStateHandle  @006c5344  body=12  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentStateHandle: Integer */

int __stdcall GetCurrentStateHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(iVar1 + 0x50) + 8);
}


// --- GetCurrentStateIndex  @006c5380  body=12  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentStateIndex: Integer */

int __stdcall GetCurrentStateIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(iVar1 + 0x50) + 0xc);
}


// --- GetCurrentStateIsUsedFile  @006c5400  body=34  c=0/2 ---
//   callees: FUN_00864888, GetDMScriptRoot


/* DWS-native: function GetCurrentStateIsUsedFile: Boolean */

bool __stdcall GetCurrentStateIsUsedFile(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar2 + 0x50) + 8) != 0) {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_00864888(*(undefined4 *)(*(int *)(iVar2 + 0x50) + 8));
    return (bool)uVar1;
  }
  return false;
}


// --- GetCurrentStateMachineFileName  @006c53e4  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetCurrentStateMachineFileName: String */

char * __stdcall GetCurrentStateMachineFileName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(*(int *)(iVar1 + 0x50) + 0x20))
  ;
  return pcVar2;
}


// --- GetCurrentStateMachineHandle  @006c3fd4  body=9  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentStateMachineHandle(): Integer */

int __stdcall GetCurrentStateMachineHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(iVar1 + 0x50);
}


// --- GetCurrentStateName  @006c5350  body=47  c=0/3 ---
//   callees: FUN_00863b2c, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetCurrentStateName: String */

char * __stdcall GetCurrentStateName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x50) == 0) {
    pcVar2 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00863b2c(*(undefined4 *)(iVar1 + 0x50),in_stack_00000004);
  }
  return pcVar2;
}


// --- GetCurrentStateUsedFileName  @006c5424  body=56  c=0/3 ---
//   callees: GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetCurrentStateUsedFileName: String */

char * __stdcall GetCurrentStateUsedFileName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar1 + 0x50) + 8) == 0) {
    pcVar2 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x50) + 8) + 0x14));
  }
  return pcVar2;
}


// --- GetCurrentTime  @006ac754  body=35  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCurrentTime(): Float */

float __stdcall GetCurrentTime(void)

{
  float fVar1;
  int iVar2;
  
  fVar1 = (float)GetDMScriptRoot();
  if (*(int *)((int)fVar1 + 0x4c) != 0) {
    iVar2 = GetDMScriptRoot();
    fVar1 = *(float *)(*(int *)(iVar2 + 0x4c) + 0x70);
  }
  return fVar1;
}


// --- GetCurrentWaterIndex  @00603c34  body=34  c=0/2 ---
//   callees: FUN_00851c50, GetDMScriptRoot


/* DWS-native: function GetCurrentWaterIndex : Integer */

int __stdcall GetCurrentWaterIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00851c50(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x28));
    return iVar1;
  }
  return 0;
}


// --- GetCurrentWaterName  @00603bd4  body=53  c=0/3 ---
//   callees: FUN_00851c0c, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetCurrentWaterName : String */

char * __stdcall GetCurrentWaterName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    pcVar2 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00851c0c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x28),
                                  in_stack_00000004);
  }
  return pcVar2;
}


// --- GetCurrentWaterOffset  @006039a4  body=29  c=0/2 ---
//   callees: FUN_00851cb8, GetDMScriptRoot


/* DWS-native: function GetCurrentWaterOffset : Float */

float __stdcall GetCurrentWaterOffset(void)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00851cb8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x28));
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
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0x198) = (undefined1)val;
  return;
}


// --- SetCurrentHDRIndex  @006af918  body=37  c=0/3 ---
//   callees: FUN_005d61b0, FUN_007101f0, GetDMScriptRoot


/* DWS-native: procedure SetCurrentHDRIndex(hdrindex: Integer) */

void __stdcall SetCurrentHDRIndex(int hdrindex)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_005d61b0(*(undefined4 *)(*(int *)(iVar1 + 0x148) + 0x68),hdrindex);
  return;
}


// --- SetCurrentPHDRIndex  @006af95c  body=37  c=0/3 ---
//   callees: FUN_005d61b0, FUN_007101f0, GetDMScriptRoot


/* DWS-native: procedure SetCurrentPHDRIndex(phdrindex: Integer) */

void __stdcall SetCurrentPHDRIndex(int phdrindex)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_005d61b0(*(undefined4 *)(*(int *)(iVar1 + 0x148) + 0x68),phdrindex);
  return;
}


// --- SetCurrentScenarioIndex  @006acb60  body=42  c=0/3 ---
//   callees: FUN_007a4bbc, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetCurrentScenarioIndex(index: Integer) */

void __stdcall SetCurrentScenarioIndex(int index)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    FUN_007a4bbc(*(undefined4 *)(iVar1 + 0x44),index);
  }
  return;
}


// --- SetCurrentScenarioName  @006acb34  body=42  c=0/3 ---
//   callees: FUN_007a4c00, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetCurrentScenarioName(const name: String) */

void __stdcall SetCurrentScenarioName(char *name)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    FUN_007a4c00(*(undefined4 *)(iVar1 + 0x44),name);
  }
  return;
}


// --- SetCurrentWaterIndex  @00603c0c  body=40  c=0/2 ---
//   callees: FUN_00851c5c, GetDMScriptRoot


/* DWS-native: procedure SetCurrentWaterIndex(const index : Integer) */

void __stdcall SetCurrentWaterIndex(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_00851c5c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x28),index);
  }
  return;
}


// --- SetCurrentWaterName  @00603bac  body=40  c=0/2 ---
//   callees: FUN_00851c34, GetDMScriptRoot


/* DWS-native: procedure SetCurrentWaterName(const name : String) */

void __stdcall SetCurrentWaterName(char *name)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_00851c34(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x28),name);
  }
  return;
}


