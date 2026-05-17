// =============================================================== //
// Bucket: game/object/states
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   GetGameObjectStatesTagByHandle                               @ 0064f044  body=34, callers=0
//   GetGameObjectStatesTagForceUpdateByHandle                    @ 0064f0d8  body=38, callers=0
//   GetGameObjectStatesTagUpdateRECByHandle                      @ 0064f360  body=38, callers=0
//   GetGameObjectStatesTagUpdateSTAByHandle                      @ 0064f278  body=38, callers=0
//   GetGameObjectStatesTagUpdateSTOByHandle                      @ 0064f190  body=38, callers=0
//   GetGameObjectStatesTagUpdateSTPByHandle                      @ 0064f204  body=38, callers=0
//   GetGameObjectStatesTagUpdateTSByHandle                       @ 0064f2ec  body=38, callers=0
//   SetGameObjectStatesTagByHandle                               @ 0064efb4  body=32, callers=0
//   SetGameObjectStatesTagDirectByHandle                         @ 0064effc  body=33, callers=0
//   SetGameObjectStatesTagForceUpdateByHandle                    @ 0064f13c  body=45, callers=0
//   SetGameObjectStatesTagUpdateRECByHandle                      @ 0064f388  body=72, callers=0
//   SetGameObjectStatesTagUpdateSTAByHandle                      @ 0064f2a0  body=72, callers=0
//   SetGameObjectStatesTagUpdateSTOByHandle                      @ 0064f1b8  body=72, callers=0
//   SetGameObjectStatesTagUpdateSTPByHandle                      @ 0064f22c  body=72, callers=0
//   SetGameObjectStatesTagUpdateTSByHandle                       @ 0064f314  body=72, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0064f044
// name:      GetGameObjectStatesTagByHandle
// signature: DWS-native: function GetGameObjectStatesTagByHandle(gohandle: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStatesTagByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectStatesTagByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x188);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064f0d8
// name:      GetGameObjectStatesTagForceUpdateByHandle
// signature: DWS-native: function GetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer): Boolean
// body_size: 38
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectStatesTagForceUpdateByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  bool bVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    bVar3 = false;
  }
  else {
    bVar3 = (*(byte *)(iVar2 + 400) & 8) != 0;
  }
  return bVar3;
}


// ====================================================================== //
// addr:      0064f360
// name:      GetGameObjectStatesTagUpdateRECByHandle
// signature: DWS-native: function GetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer): Boolean
// body_size: 38
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectStatesTagUpdateRECByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  bool bVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    bVar3 = false;
  }
  else {
    bVar3 = (*(byte *)(iVar2 + 400) & 0x10) != 0;
  }
  return bVar3;
}


// ====================================================================== //
// addr:      0064f278
// name:      GetGameObjectStatesTagUpdateSTAByHandle
// signature: DWS-native: function GetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer): Boolean
// body_size: 38
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectStatesTagUpdateSTAByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  bool bVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    bVar3 = false;
  }
  else {
    bVar3 = (*(byte *)(iVar2 + 400) & 4) != 0;
  }
  return bVar3;
}


// ====================================================================== //
// addr:      0064f190
// name:      GetGameObjectStatesTagUpdateSTOByHandle
// signature: DWS-native: function GetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer): Boolean
// body_size: 38
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectStatesTagUpdateSTOByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  bool bVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    bVar3 = false;
  }
  else {
    bVar3 = (*(byte *)(iVar2 + 400) & 1) != 0;
  }
  return bVar3;
}


// ====================================================================== //
// addr:      0064f204
// name:      GetGameObjectStatesTagUpdateSTPByHandle
// signature: DWS-native: function GetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer): Boolean
// body_size: 38
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectStatesTagUpdateSTPByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  bool bVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    bVar3 = false;
  }
  else {
    bVar3 = (*(byte *)(iVar2 + 400) & 2) != 0;
  }
  return bVar3;
}


// ====================================================================== //
// addr:      0064f2ec
// name:      GetGameObjectStatesTagUpdateTSByHandle
// signature: DWS-native: function GetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer): Boolean
// body_size: 38
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectStatesTagUpdateTSByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  bool bVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    bVar3 = false;
  }
  else {
    bVar3 = (*(byte *)(iVar2 + 400) & 8) != 0;
  }
  return bVar3;
}


// ====================================================================== //
// addr:      0064efb4
// name:      SetGameObjectStatesTagByHandle
// signature: DWS-native: procedure SetGameObjectStatesTagByHandle(gohandle: Integer; astatestag: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cee7c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectStatesTagByHandle(gohandle: Integer; astatestag: Integer) */

void __stdcall SetGameObjectStatesTagByHandle(int gohandle,int astatestag)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007cee7c(iVar2,astatestag);
  }
  return;
}


// ====================================================================== //
// addr:      0064effc
// name:      SetGameObjectStatesTagDirectByHandle
// signature: DWS-native: procedure SetGameObjectStatesTagDirectByHandle(gohnd, statestag: Integer)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectStatesTagDirectByHandle(gohnd, statestag: Integer) */

void __stdcall SetGameObjectStatesTagDirectByHandle(int gohnd,int statestag)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x188) = statestag;
  }
  return;
}


// ====================================================================== //
// addr:      0064f13c
// name:      SetGameObjectStatesTagForceUpdateByHandle
// signature: DWS-native: procedure SetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer) */

void __stdcall SetGameObjectStatesTagForceUpdateByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(byte *)(iVar2 + 400) = *(byte *)(iVar2 + 400) | 8;
  }
  return;
}


// ====================================================================== //
// addr:      0064f388
// name:      SetGameObjectStatesTagUpdateRECByHandle
// signature: DWS-native: procedure SetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer; const val: Boolean)
// body_size: 72
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer; const val:
   Boolean) */

void __stdcall SetGameObjectStatesTagUpdateRECByHandle(int gohnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    if (val) {
      *(byte *)(iVar2 + 400) = *(byte *)(iVar2 + 400) | 0x10;
    }
    else {
      *(byte *)(iVar2 + 400) = *(byte *)(iVar2 + 400) & 0xef;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064f2a0
// name:      SetGameObjectStatesTagUpdateSTAByHandle
// signature: DWS-native: procedure SetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer; const val: Boolean)
// body_size: 72
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer; const val:
   Boolean) */

void __stdcall SetGameObjectStatesTagUpdateSTAByHandle(int gohnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    if (val) {
      *(byte *)(iVar2 + 400) = *(byte *)(iVar2 + 400) | 4;
    }
    else {
      *(byte *)(iVar2 + 400) = *(byte *)(iVar2 + 400) & 0xfb;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064f1b8
// name:      SetGameObjectStatesTagUpdateSTOByHandle
// signature: DWS-native: procedure SetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer; const val: Boolean)
// body_size: 72
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer; const val:
   Boolean) */

void __stdcall SetGameObjectStatesTagUpdateSTOByHandle(int gohnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    if (val) {
      *(byte *)(iVar2 + 400) = *(byte *)(iVar2 + 400) | 1;
    }
    else {
      *(byte *)(iVar2 + 400) = *(byte *)(iVar2 + 400) & 0xfe;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064f22c
// name:      SetGameObjectStatesTagUpdateSTPByHandle
// signature: DWS-native: procedure SetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer; const val: Boolean)
// body_size: 72
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer; const val:
   Boolean) */

void __stdcall SetGameObjectStatesTagUpdateSTPByHandle(int gohnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    if (val) {
      *(byte *)(iVar2 + 400) = *(byte *)(iVar2 + 400) | 2;
    }
    else {
      *(byte *)(iVar2 + 400) = *(byte *)(iVar2 + 400) & 0xfd;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064f314
// name:      SetGameObjectStatesTagUpdateTSByHandle
// signature: DWS-native: procedure SetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer; const val: Boolean)
// body_size: 72
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer; const val:
   Boolean) */

void __stdcall SetGameObjectStatesTagUpdateTSByHandle(int gohnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    if (val) {
      *(byte *)(iVar2 + 400) = *(byte *)(iVar2 + 400) | 8;
    }
    else {
      *(byte *)(iVar2 + 400) = *(byte *)(iVar2 + 400) & 0xf7;
    }
  }
  return;
}


