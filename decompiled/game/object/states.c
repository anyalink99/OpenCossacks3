// =============================================================== //
// Bucket: game/object/states
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   GetGameObjectStatesTagByHandle                               @ 0064f044  body=34, c=0/2
//   GetGameObjectStatesTagForceUpdateByHandle                    @ 0064f0d8  body=38, c=0/2
//   GetGameObjectStatesTagUpdateRECByHandle                      @ 0064f360  body=38, c=0/2
//   GetGameObjectStatesTagUpdateSTAByHandle                      @ 0064f278  body=38, c=0/2
//   GetGameObjectStatesTagUpdateSTOByHandle                      @ 0064f190  body=38, c=0/2
//   GetGameObjectStatesTagUpdateSTPByHandle                      @ 0064f204  body=38, c=0/2
//   GetGameObjectStatesTagUpdateTSByHandle                       @ 0064f2ec  body=38, c=0/2
//   SetGameObjectStatesTagByHandle                               @ 0064efb4  body=32, c=0/3
//   SetGameObjectStatesTagDirectByHandle                         @ 0064effc  body=33, c=0/2
//   SetGameObjectStatesTagForceUpdateByHandle                    @ 0064f13c  body=45, c=0/2
//   SetGameObjectStatesTagUpdateRECByHandle                      @ 0064f388  body=72, c=0/2
//   SetGameObjectStatesTagUpdateSTAByHandle                      @ 0064f2a0  body=72, c=0/2
//   SetGameObjectStatesTagUpdateSTOByHandle                      @ 0064f1b8  body=72, c=0/2
//   SetGameObjectStatesTagUpdateSTPByHandle                      @ 0064f22c  body=72, c=0/2
//   SetGameObjectStatesTagUpdateTSByHandle                       @ 0064f314  body=72, c=0/2
//
// =============================================================== //

// --- GetGameObjectStatesTagByHandle  @0064f044  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStatesTagByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectStatesTagByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = pTVar1->states_tag;
  }
  return iVar2;
}


// --- GetGameObjectStatesTagForceUpdateByHandle  @0064f0d8  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectStatesTagForceUpdateByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  bool bVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    bVar2 = false;
  }
  else {
    bVar2 = (pTVar1->field_0x190 & 8) != 0;
  }
  return bVar2;
}


// --- GetGameObjectStatesTagUpdateRECByHandle  @0064f360  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectStatesTagUpdateRECByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  bool bVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 == (TGameObject *)0x0) {
    bVar2 = false;
  }
  else {
    bVar2 = (pTVar1->field_0x190 & 0x10) != 0;
  }
  return bVar2;
}


// --- GetGameObjectStatesTagUpdateSTAByHandle  @0064f278  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectStatesTagUpdateSTAByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  bool bVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 == (TGameObject *)0x0) {
    bVar2 = false;
  }
  else {
    bVar2 = (pTVar1->field_0x190 & 4) != 0;
  }
  return bVar2;
}


// --- GetGameObjectStatesTagUpdateSTOByHandle  @0064f190  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectStatesTagUpdateSTOByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  bool bVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 == (TGameObject *)0x0) {
    bVar2 = false;
  }
  else {
    bVar2 = (pTVar1->field_0x190 & 1) != 0;
  }
  return bVar2;
}


// --- GetGameObjectStatesTagUpdateSTPByHandle  @0064f204  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectStatesTagUpdateSTPByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  bool bVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 == (TGameObject *)0x0) {
    bVar2 = false;
  }
  else {
    bVar2 = (pTVar1->field_0x190 & 2) != 0;
  }
  return bVar2;
}


// --- GetGameObjectStatesTagUpdateTSByHandle  @0064f2ec  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectStatesTagUpdateTSByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  bool bVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 == (TGameObject *)0x0) {
    bVar2 = false;
  }
  else {
    bVar2 = (pTVar1->field_0x190 & 8) != 0;
  }
  return bVar2;
}


// --- SetGameObjectStatesTagByHandle  @0064efb4  body=32  c=0/3 ---
//   callees: FUN_007cee7c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStatesTagByHandle(gohandle: Integer; astatestag: Integer) */

void __stdcall SetGameObjectStatesTagByHandle(int gohandle,int astatestag)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007cee7c(pTVar1,astatestag);
  }
  return;
}


// --- SetGameObjectStatesTagDirectByHandle  @0064effc  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStatesTagDirectByHandle(gohnd, statestag: Integer) */

void __stdcall SetGameObjectStatesTagDirectByHandle(int gohnd,int statestag)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    pTVar1->states_tag = statestag;
  }
  return;
}


// --- SetGameObjectStatesTagForceUpdateByHandle  @0064f13c  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStatesTagForceUpdateByHandle(gohandle: Integer) */

void __stdcall SetGameObjectStatesTagForceUpdateByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    pTVar1->field_0x190 = pTVar1->field_0x190 | 8;
  }
  return;
}


// --- SetGameObjectStatesTagUpdateRECByHandle  @0064f388  body=72  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStatesTagUpdateRECByHandle(const gohnd: Integer; const val:
   Boolean) */

void __stdcall SetGameObjectStatesTagUpdateRECByHandle(int gohnd,bool val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    if (val) {
      pTVar1->field_0x190 = pTVar1->field_0x190 | 0x10;
    }
    else {
      pTVar1->field_0x190 = pTVar1->field_0x190 & 0xef;
    }
  }
  return;
}


// --- SetGameObjectStatesTagUpdateSTAByHandle  @0064f2a0  body=72  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStatesTagUpdateSTAByHandle(const gohnd: Integer; const val:
   Boolean) */

void __stdcall SetGameObjectStatesTagUpdateSTAByHandle(int gohnd,bool val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    if (val) {
      pTVar1->field_0x190 = pTVar1->field_0x190 | 4;
    }
    else {
      pTVar1->field_0x190 = pTVar1->field_0x190 & 0xfb;
    }
  }
  return;
}


// --- SetGameObjectStatesTagUpdateSTOByHandle  @0064f1b8  body=72  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStatesTagUpdateSTOByHandle(const gohnd: Integer; const val:
   Boolean) */

void __stdcall SetGameObjectStatesTagUpdateSTOByHandle(int gohnd,bool val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    if (val) {
      pTVar1->field_0x190 = pTVar1->field_0x190 | 1;
    }
    else {
      pTVar1->field_0x190 = pTVar1->field_0x190 & 0xfe;
    }
  }
  return;
}


// --- SetGameObjectStatesTagUpdateSTPByHandle  @0064f22c  body=72  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStatesTagUpdateSTPByHandle(const gohnd: Integer; const val:
   Boolean) */

void __stdcall SetGameObjectStatesTagUpdateSTPByHandle(int gohnd,bool val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    if (val) {
      pTVar1->field_0x190 = pTVar1->field_0x190 | 2;
    }
    else {
      pTVar1->field_0x190 = pTVar1->field_0x190 & 0xfd;
    }
  }
  return;
}


// --- SetGameObjectStatesTagUpdateTSByHandle  @0064f314  body=72  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStatesTagUpdateTSByHandle(const gohnd: Integer; const val:
   Boolean) */

void __stdcall SetGameObjectStatesTagUpdateTSByHandle(int gohnd,bool val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    if (val) {
      pTVar1->field_0x190 = pTVar1->field_0x190 | 8;
    }
    else {
      pTVar1->field_0x190 = pTVar1->field_0x190 & 0xf7;
    }
  }
  return;
}


