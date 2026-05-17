// =============================================================== //
// Bucket: path
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   PathDataThreadCount                                          @ 0068b1a4  body=20, callers=0
//   PathDataThreadDeltaPriority                                  @ 0068b0c4  body=29, callers=0
//   PathDataThreadDynamicPriority                                @ 0068b0e4  body=29, callers=0
//   PathDataThreadMaxPriority                                    @ 0068b144  body=29, callers=0
//   PathDataThreadMinPriority                                    @ 0068b124  body=29, callers=0
//   PathDataThreadResume                                         @ 0068b074  body=20, callers=0
//   PathDataThreadSafeClean                                      @ 0068b0b0  body=20, callers=0
//   PathDataThreadSleepLength                                    @ 0068b164  body=29, callers=0
//   PathDataThreadSleepStep                                      @ 0068b184  body=29, callers=0
//   PathDataThreadStaticPriority                                 @ 0068b104  body=29, callers=0
//   PathDataThreadSuspend                                        @ 0068b088  body=20, callers=0
//   PathDataThreadSuspended                                      @ 0068b09c  body=20, callers=0
//   PathDataThreadTerminate                                      @ 0068b060  body=20, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0068b1a4
// name:      PathDataThreadCount
// signature: DWS-native: function PathDataThreadCount : Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_007d761c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function PathDataThreadCount : Integer */

int __stdcall PathDataThreadCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007d761c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4));
  return iVar1;
}


// ====================================================================== //
// addr:      0068b0c4
// name:      PathDataThreadDeltaPriority
// signature: DWS-native: procedure PathDataThreadDeltaPriority(const val : Integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_007d75c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PathDataThreadDeltaPriority(const val : Integer) */

void __stdcall PathDataThreadDeltaPriority(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007d75c8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4),val);
  return;
}


// ====================================================================== //
// addr:      0068b0e4
// name:      PathDataThreadDynamicPriority
// signature: DWS-native: procedure PathDataThreadDynamicPriority(const val : Boolean)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_007d75d4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PathDataThreadDynamicPriority(const val : Boolean) */

void __stdcall PathDataThreadDynamicPriority(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007d75d4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4),val);
  return;
}


// ====================================================================== //
// addr:      0068b144
// name:      PathDataThreadMaxPriority
// signature: DWS-native: procedure PathDataThreadMaxPriority(const val : Integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_007d75f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PathDataThreadMaxPriority(const val : Integer) */

void __stdcall PathDataThreadMaxPriority(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007d75f8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4),val);
  return;
}


// ====================================================================== //
// addr:      0068b124
// name:      PathDataThreadMinPriority
// signature: DWS-native: procedure PathDataThreadMinPriority(const val : Integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_007d75ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PathDataThreadMinPriority(const val : Integer) */

void __stdcall PathDataThreadMinPriority(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007d75ec(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4),val);
  return;
}


// ====================================================================== //
// addr:      0068b074
// name:      PathDataThreadResume
// signature: DWS-native: procedure PathDataThreadResume
// body_size: 20
// callers (0): (none)
// callees (2): FUN_007d750c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PathDataThreadResume */

void __stdcall PathDataThreadResume(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007d750c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4));
  return;
}


// ====================================================================== //
// addr:      0068b0b0
// name:      PathDataThreadSafeClean
// signature: DWS-native: procedure PathDataThreadSafeClean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_007d75b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PathDataThreadSafeClean */

void __stdcall PathDataThreadSafeClean(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007d75b8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4));
  return;
}


// ====================================================================== //
// addr:      0068b164
// name:      PathDataThreadSleepLength
// signature: DWS-native: procedure PathDataThreadSleepLength(const val : Integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_007d7604, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PathDataThreadSleepLength(const val : Integer) */

void __stdcall PathDataThreadSleepLength(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007d7604(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4),val);
  return;
}


// ====================================================================== //
// addr:      0068b184
// name:      PathDataThreadSleepStep
// signature: DWS-native: procedure PathDataThreadSleepStep(const val : Integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_007d7610, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PathDataThreadSleepStep(const val : Integer) */

void __stdcall PathDataThreadSleepStep(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007d7610(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4),val);
  return;
}


// ====================================================================== //
// addr:      0068b104
// name:      PathDataThreadStaticPriority
// signature: DWS-native: procedure PathDataThreadStaticPriority(const val : Integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_007d75e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PathDataThreadStaticPriority(const val : Integer) */

void __stdcall PathDataThreadStaticPriority(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007d75e0(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4),val);
  return;
}


// ====================================================================== //
// addr:      0068b088
// name:      PathDataThreadSuspend
// signature: DWS-native: procedure PathDataThreadSuspend
// body_size: 20
// callers (0): (none)
// callees (2): FUN_007d74f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PathDataThreadSuspend */

void __stdcall PathDataThreadSuspend(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007d74f4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4));
  return;
}


// ====================================================================== //
// addr:      0068b09c
// name:      PathDataThreadSuspended
// signature: DWS-native: function PathDataThreadSuspended : Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_007d75a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function PathDataThreadSuspended : Boolean */

bool __stdcall PathDataThreadSuspended(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_007d75a8(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4));
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0068b060
// name:      PathDataThreadTerminate
// signature: DWS-native: procedure PathDataThreadTerminate
// body_size: 20
// callers (0): (none)
// callees (2): FUN_007d7598, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PathDataThreadTerminate */

void __stdcall PathDataThreadTerminate(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007d7598(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4));
  return;
}


