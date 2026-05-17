// =============================================================== //
// Bucket: gui/delay
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   GUIDelayClearElements                                        @ 006741a8  body=19, c=0/3
//   GUIDelayExecuteState                                         @ 0067c950  body=33, c=0/3
//   GUIDelayTimeExecAdd                                          @ 0067dcac  body=34, c=0/3
//   GUIDelayTimeExecClear                                        @ 0067dcf0  body=28, c=0/3
//   GUIDelayTimeExecCount                                        @ 0067dd0c  body=19, c=0/3
//   GUIDelayTimeExecDelete                                       @ 0067dcd0  body=31, c=0/3
//   GUIDelayTimeExecEvaluate                                     @ 0067dd3c  body=28, c=0/3
//   GUIDelayTimeExecFind                                         @ 0067dd20  body=28, c=0/3
//   GUIDelayTimeExecGet                                          @ 0067dd6c  body=74, c=0/5
//   GUIDelayTimeExecNextIndex                                    @ 0067dd58  body=19, c=0/3
//   GetGUIDelayExecuteState                                      @ 0067c974  body=28, c=0/3
//   GetGUIDelayExecuteTime                                       @ 0067c990  body=28, c=0/3
//
// =============================================================== //

// --- GUIDelayClearElements  @006741a8  body=19  c=0/3 ---
//   callees: FUN_00710248, FUN_0076fd50, GetDMScriptRoot


/* DWS-native: procedure GUIDelayClearElements() */

void __stdcall GUIDelayClearElements(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0076fd50();
  return;
}


// --- GUIDelayExecuteState  @0067c950  body=33  c=0/3 ---
//   callees: FUN_00710248, FUN_00770ff8, GetDMScriptRoot


/* DWS-native: procedure GUIDelayExecuteState(const state: String; const time: Float) */

void __stdcall GUIDelayExecuteState(char *state,float time)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00770ff8(uVar2,state,0,time);
  return;
}


// --- GUIDelayTimeExecAdd  @0067dcac  body=34  c=0/3 ---
//   callees: FUN_00710248, FUN_00770ff8, GetDMScriptRoot


/* DWS-native: function GUIDelayTimeExecAdd(const state: String; const time: Float; const uniq:
   Boolean): Integer */

int __stdcall GUIDelayTimeExecAdd(char *state,float time,bool uniq)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00770ff8(uVar2,state,uniq,time);
  return iVar1;
}


// --- GUIDelayTimeExecClear  @0067dcf0  body=28  c=0/3 ---
//   callees: FUN_00710248, FUN_00771098, GetDMScriptRoot


/* DWS-native: procedure GUIDelayTimeExecClear(const evaluate: Boolean) */

void __stdcall GUIDelayTimeExecClear(bool evaluate)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00771098(uVar2,evaluate);
  return;
}


// --- GUIDelayTimeExecCount  @0067dd0c  body=19  c=0/3 ---
//   callees: FUN_00710248, FUN_007710b4, GetDMScriptRoot


/* DWS-native: function GUIDelayTimeExecCount: Integer */

int __stdcall GUIDelayTimeExecCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_007710b4();
  return iVar1;
}


// --- GUIDelayTimeExecDelete  @0067dcd0  body=31  c=0/3 ---
//   callees: FUN_00710248, FUN_00771064, GetDMScriptRoot


/* DWS-native: procedure GUIDelayTimeExecDelete(const ind: Integer; const evaluate: Boolean) */

void __stdcall GUIDelayTimeExecDelete(int ind,bool evaluate)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00771064(uVar2,ind,evaluate);
  return;
}


// --- GUIDelayTimeExecEvaluate  @0067dd3c  body=28  c=0/3 ---
//   callees: FUN_00710248, FUN_0077110c, GetDMScriptRoot


/* DWS-native: procedure GUIDelayTimeExecEvaluate(const ind: Integer) */

void __stdcall GUIDelayTimeExecEvaluate(int ind)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0077110c(uVar2,ind);
  return;
}


// --- GUIDelayTimeExecFind  @0067dd20  body=28  c=0/3 ---
//   callees: FUN_00710248, FUN_007710c0, GetDMScriptRoot


/* DWS-native: function GUIDelayTimeExecFind(const state: String): Integer */

int __stdcall GUIDelayTimeExecFind(char *state)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_007710c0(uVar2,state);
  return iVar1;
}


// --- GUIDelayTimeExecGet  @0067dd6c  body=74  c=0/5 ---
//   callees: FUN_00405400, FUN_00405454, FUN_00710248, FUN_007712f0, GetDMScriptRoot


/* DWS-native: procedure GUIDelayTimeExecGet(const ind: Integer; var state: String; var time: Float)
    */

void __stdcall GUIDelayTimeExecGet(int ind,char **state,float *time)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_007712f0(uVar2,ind);
  if (iVar1 == 0) {
    FUN_00405400(state);
    *time = 0.0;
  }
  else {
    FUN_00405454(state,*(undefined4 *)(iVar1 + 8));
    *time = *(float *)(iVar1 + 4);
  }
  return;
}


// --- GUIDelayTimeExecNextIndex  @0067dd58  body=19  c=0/3 ---
//   callees: FUN_00710248, FUN_00771258, GetDMScriptRoot


/* DWS-native: function GUIDelayTimeExecNextIndex: Integer */

int __stdcall GUIDelayTimeExecNextIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00771258();
  return iVar1;
}


// --- GetGUIDelayExecuteState  @0067c974  body=28  c=0/3 ---
//   callees: FUN_00710248, FUN_007712ac, GetDMScriptRoot


/* DWS-native: function GetGUIDelayExecuteState: String */

char * __stdcall GetGUIDelayExecuteState(void)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar3 = (char *)FUN_007712ac(uVar2,in_stack_00000004);
  return pcVar3;
}


// --- GetGUIDelayExecuteTime  @0067c990  body=28  c=0/3 ---
//   callees: FUN_00710248, FUN_007712d4, GetDMScriptRoot


/* DWS-native: function GetGUIDelayExecuteTime: Float */

float __stdcall GetGUIDelayExecuteTime(void)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  fVar2 = (float)FUN_007712d4();
  return fVar2;
}


