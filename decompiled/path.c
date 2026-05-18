// =============================================================== //
// Bucket: path
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   PathDataThreadCount                                          @ 0068b1a4  body=20, c=0/2
//   PathDataThreadDeltaPriority                                  @ 0068b0c4  body=29, c=0/2
//   PathDataThreadDynamicPriority                                @ 0068b0e4  body=29, c=0/2
//   PathDataThreadMaxPriority                                    @ 0068b144  body=29, c=0/2
//   PathDataThreadMinPriority                                    @ 0068b124  body=29, c=0/2
//   PathDataThreadResume                                         @ 0068b074  body=20, c=0/2
//   PathDataThreadSafeClean                                      @ 0068b0b0  body=20, c=0/2
//   PathDataThreadSleepLength                                    @ 0068b164  body=29, c=0/2
//   PathDataThreadSleepStep                                      @ 0068b184  body=29, c=0/2
//   PathDataThreadStaticPriority                                 @ 0068b104  body=29, c=0/2
//   PathDataThreadSuspend                                        @ 0068b088  body=20, c=0/2
//   PathDataThreadSuspended                                      @ 0068b09c  body=20, c=0/2
//   PathDataThreadTerminate                                      @ 0068b060  body=20, c=0/2
//
// =============================================================== //

// --- PathDataThreadCount  @0068b1a4  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, _PathThread_GetCount


/* DWS-native: function PathDataThreadCount : Integer */

int __stdcall PathDataThreadCount(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = _PathThread_GetCount(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4));
  return iVar2;
}


// --- PathDataThreadDeltaPriority  @0068b0c4  body=29  c=0/2 ---
//   callees: FUN_007d75c8, GetDMScriptRoot


/* DWS-native: procedure PathDataThreadDeltaPriority(const val : Integer) */

void __stdcall PathDataThreadDeltaPriority(int val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_007d75c8(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4),val);
  return;
}


// --- PathDataThreadDynamicPriority  @0068b0e4  body=29  c=0/2 ---
//   callees: FUN_007d75d4, GetDMScriptRoot


/* DWS-native: procedure PathDataThreadDynamicPriority(const val : Boolean) */

void __stdcall PathDataThreadDynamicPriority(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_007d75d4(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4),val);
  return;
}


// --- PathDataThreadMaxPriority  @0068b144  body=29  c=0/2 ---
//   callees: FUN_007d75f8, GetDMScriptRoot


/* DWS-native: procedure PathDataThreadMaxPriority(const val : Integer) */

void __stdcall PathDataThreadMaxPriority(int val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_007d75f8(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4),val);
  return;
}


// --- PathDataThreadMinPriority  @0068b124  body=29  c=0/2 ---
//   callees: FUN_007d75ec, GetDMScriptRoot


/* DWS-native: procedure PathDataThreadMinPriority(const val : Integer) */

void __stdcall PathDataThreadMinPriority(int val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_007d75ec(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4),val);
  return;
}


// --- PathDataThreadResume  @0068b074  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, _PathThread_Resume


/* DWS-native: procedure PathDataThreadResume */

void __stdcall PathDataThreadResume(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  _PathThread_Resume(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4));
  return;
}


// --- PathDataThreadSafeClean  @0068b0b0  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, _PathThread_Clean


/* DWS-native: procedure PathDataThreadSafeClean */

void __stdcall PathDataThreadSafeClean(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  _PathThread_Clean(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4));
  return;
}


// --- PathDataThreadSleepLength  @0068b164  body=29  c=0/2 ---
//   callees: FUN_007d7604, GetDMScriptRoot


/* DWS-native: procedure PathDataThreadSleepLength(const val : Integer) */

void __stdcall PathDataThreadSleepLength(int val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_007d7604(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4),val);
  return;
}


// --- PathDataThreadSleepStep  @0068b184  body=29  c=0/2 ---
//   callees: FUN_007d7610, GetDMScriptRoot


/* DWS-native: procedure PathDataThreadSleepStep(const val : Integer) */

void __stdcall PathDataThreadSleepStep(int val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_007d7610(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4),val);
  return;
}


// --- PathDataThreadStaticPriority  @0068b104  body=29  c=0/2 ---
//   callees: FUN_007d75e0, GetDMScriptRoot


/* DWS-native: procedure PathDataThreadStaticPriority(const val : Integer) */

void __stdcall PathDataThreadStaticPriority(int val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_007d75e0(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4),val);
  return;
}


// --- PathDataThreadSuspend  @0068b088  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, _PathThread_Suspend


/* DWS-native: procedure PathDataThreadSuspend */

void __stdcall PathDataThreadSuspend(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  _PathThread_Suspend(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4));
  return;
}


// --- PathDataThreadSuspended  @0068b09c  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, _PathThread_IsSuspended


/* DWS-native: function PathDataThreadSuspended : Boolean */

bool __stdcall PathDataThreadSuspended(void)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  uVar1 = _PathThread_IsSuspended(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x5c) + 4));
  return (bool)uVar1;
}


// --- PathDataThreadTerminate  @0068b060  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, _PathThread_Terminate


/* DWS-native: procedure PathDataThreadTerminate */

void __stdcall PathDataThreadTerminate(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  _PathThread_Terminate(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4));
  return;
}


