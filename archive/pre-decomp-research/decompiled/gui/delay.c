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
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_0076fd50();
  return;
}


// --- GUIDelayExecuteState  @0067c950  body=33  c=0/3 ---
//   callees: FUN_00770ff8, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIDelayExecuteState(const state: String; const time: Float) */

void __stdcall GUIDelayExecuteState(char *state,float time)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00770ff8(puVar2,state,0,time);
  return;
}


// --- GUIDelayTimeExecAdd  @0067dcac  body=34  c=0/3 ---
//   callees: FUN_00770ff8, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIDelayTimeExecAdd(const state: String; const time: Float; const uniq:
   Boolean): Integer */

int __stdcall GUIDelayTimeExecAdd(char *state,float time,bool uniq)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_00770ff8(puVar2,state,uniq,time);
  return iVar3;
}


// --- GUIDelayTimeExecClear  @0067dcf0  body=28  c=0/3 ---
//   callees: FUN_00771098, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIDelayTimeExecClear(const evaluate: Boolean) */

void __stdcall GUIDelayTimeExecClear(bool evaluate)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00771098(puVar2,evaluate);
  return;
}


// --- GUIDelayTimeExecCount  @0067dd0c  body=19  c=0/3 ---
//   callees: FUN_007710b4, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIDelayTimeExecCount: Integer */

int __stdcall GUIDelayTimeExecCount(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  iVar2 = FUN_007710b4();
  return iVar2;
}


// --- GUIDelayTimeExecDelete  @0067dcd0  body=31  c=0/3 ---
//   callees: FUN_00771064, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIDelayTimeExecDelete(const ind: Integer; const evaluate: Boolean) */

void __stdcall GUIDelayTimeExecDelete(int ind,bool evaluate)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00771064(puVar2,ind,evaluate);
  return;
}


// --- GUIDelayTimeExecEvaluate  @0067dd3c  body=28  c=0/3 ---
//   callees: FUN_0077110c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIDelayTimeExecEvaluate(const ind: Integer) */

void __stdcall GUIDelayTimeExecEvaluate(int ind)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_0077110c(puVar2,ind);
  return;
}


// --- GUIDelayTimeExecFind  @0067dd20  body=28  c=0/3 ---
//   callees: FUN_007710c0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIDelayTimeExecFind(const state: String): Integer */

int __stdcall GUIDelayTimeExecFind(char *state)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_007710c0(puVar2,state);
  return iVar3;
}


// --- GUIDelayTimeExecGet  @0067dd6c  body=74  c=0/5 ---
//   callees: FUN_007712f0, GetDMScriptRoot, GetGUIRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure GUIDelayTimeExecGet(const ind: Integer; var state: String; var time: Float)
    */

void __stdcall GUIDelayTimeExecGet(int ind,char **state,float *time)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_007712f0(puVar2,ind);
  if (iVar3 == 0) {
    _System_LStrClr(state);
    *time = 0.0;
  }
  else {
    _System_LStrAsg(state,*(char **)(iVar3 + 8));
    *time = *(float *)(iVar3 + 4);
  }
  return;
}


// --- GUIDelayTimeExecNextIndex  @0067dd58  body=19  c=0/3 ---
//   callees: FUN_00771258, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIDelayTimeExecNextIndex: Integer */

int __stdcall GUIDelayTimeExecNextIndex(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  iVar2 = FUN_00771258();
  return iVar2;
}


// --- GetGUIDelayExecuteState  @0067c974  body=28  c=0/3 ---
//   callees: FUN_007712ac, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIDelayExecuteState: String */

char * __stdcall GetGUIDelayExecuteState(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  pcVar3 = (char *)FUN_007712ac(puVar2,in_stack_00000004);
  return pcVar3;
}


// --- GetGUIDelayExecuteTime  @0067c990  body=28  c=0/3 ---
//   callees: FUN_007712d4, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIDelayExecuteTime: Float */

float __stdcall GetGUIDelayExecuteTime(void)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  fVar2 = (float)FUN_007712d4();
  return fVar2;
}


