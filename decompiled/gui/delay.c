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
//   callees: FUN_0076fd50, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIDelayClearElements() */

void __stdcall GUIDelayClearElements(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_0076fd50();
  return;
}


// --- GUIDelayExecuteState  @0067c950  body=33  c=0/3 ---
//   callees: FUN_00770ff8, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIDelayExecuteState(const state: String; const time: Float) */

void __stdcall GUIDelayExecuteState(char *state,float time)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_00770ff8(puVar1,state,0,time);
  return;
}


// --- GUIDelayTimeExecAdd  @0067dcac  body=34  c=0/3 ---
//   callees: FUN_00770ff8, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIDelayTimeExecAdd(const state: String; const time: Float; const uniq:
   Boolean): Integer */

int __stdcall GUIDelayTimeExecAdd(char *state,float time,bool uniq)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_00770ff8(puVar1,state,uniq,time);
  return iVar2;
}


// --- GUIDelayTimeExecClear  @0067dcf0  body=28  c=0/3 ---
//   callees: FUN_00771098, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIDelayTimeExecClear(const evaluate: Boolean) */

void __stdcall GUIDelayTimeExecClear(bool evaluate)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_00771098(puVar1,evaluate);
  return;
}


// --- GUIDelayTimeExecCount  @0067dd0c  body=19  c=0/3 ---
//   callees: FUN_007710b4, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIDelayTimeExecCount: Integer */

int __stdcall GUIDelayTimeExecCount(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_007710b4();
  return iVar2;
}


// --- GUIDelayTimeExecDelete  @0067dcd0  body=31  c=0/3 ---
//   callees: FUN_00771064, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIDelayTimeExecDelete(const ind: Integer; const evaluate: Boolean) */

void __stdcall GUIDelayTimeExecDelete(int ind,bool evaluate)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_00771064(puVar1,ind,evaluate);
  return;
}


// --- GUIDelayTimeExecEvaluate  @0067dd3c  body=28  c=0/3 ---
//   callees: FUN_0077110c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIDelayTimeExecEvaluate(const ind: Integer) */

void __stdcall GUIDelayTimeExecEvaluate(int ind)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_0077110c(puVar1,ind);
  return;
}


// --- GUIDelayTimeExecFind  @0067dd20  body=28  c=0/3 ---
//   callees: FUN_007710c0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIDelayTimeExecFind(const state: String): Integer */

int __stdcall GUIDelayTimeExecFind(char *state)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_007710c0(puVar1,state);
  return iVar2;
}


// --- GUIDelayTimeExecGet  @0067dd6c  body=74  c=0/5 ---
//   callees: FUN_007712f0, GetDMScriptRoot, GetGUIRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure GUIDelayTimeExecGet(const ind: Integer; var state: String; var time: Float)
    */

void __stdcall GUIDelayTimeExecGet(int ind,char **state,float *time)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_007712f0(puVar1,ind);
  if (iVar2 == 0) {
    _System_LStrClr(state);
    *time = 0.0;
  }
  else {
    _System_LStrAsg(state,*(char **)(iVar2 + 8));
    *time = *(float *)(iVar2 + 4);
  }
  return;
}


// --- GUIDelayTimeExecNextIndex  @0067dd58  body=19  c=0/3 ---
//   callees: FUN_00771258, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIDelayTimeExecNextIndex: Integer */

int __stdcall GUIDelayTimeExecNextIndex(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_00771258();
  return iVar2;
}


// --- GetGUIDelayExecuteState  @0067c974  body=28  c=0/3 ---
//   callees: FUN_007712ac, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIDelayExecuteState: String */

char * __stdcall GetGUIDelayExecuteState(void)

{
  undefined *puVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  pcVar2 = (char *)FUN_007712ac(puVar1,in_stack_00000004);
  return pcVar2;
}


// --- GetGUIDelayExecuteTime  @0067c990  body=28  c=0/3 ---
//   callees: FUN_007712d4, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIDelayExecuteTime: Float */

float __stdcall GetGUIDelayExecuteTime(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  fVar2 = (float)FUN_007712d4();
  return fVar2;
}


