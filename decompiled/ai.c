// =============================================================== //
// Bucket: ai
// Functions: 78
// =============================================================== //
//
// Table of contents:
//   AIRegionDoClearObjects                                       @ 006a9f90  body=55, c=0/4
//   AIRegionDoClearObjectsByHandle                               @ 006af200  body=29, c=0/3
//   AIRegionDoScanObjects                                        @ 006a9f44  body=76, c=0/5
//   AIRegionDoScanObjectsByHandle                                @ 006af14c  body=50, c=0/4
//   AIRegionDoScanObjectsExtByHandle                             @ 006af180  body=52, c=0/4
//   AIRegionDoUpdateObject                                       @ 006af1b4  body=76, c=0/6
//   AIRegionFromParserStruct                                     @ 006af3d4  body=25, c=0/3
//   AIRegionLoadFromTextFile                                     @ 006af3b8  body=25, c=0/3
//   AIRegionSaveToTextFile                                       @ 006af39c  body=25, c=0/3
//   AIRegionToParserStruct                                       @ 006af3f0  body=25, c=0/3
//   CreateAIRegion                                               @ 006af038  body=42, c=0/4
//   DeleteAIRegionByHandle                                       @ 006af348  body=55, c=0/5
//   DeleteAIRegionByIndex                                        @ 006af380  body=28, c=0/3
//   GetAIRegionCountOfGameObjects                                @ 006a9e48  body=59, c=0/4
//   GetAIRegionCountOfGameObjectsByHandle                        @ 006af0fc  body=33, c=0/3
//   GetAIRegionCountOfGroups                                     @ 006aa014  body=59, c=0/4
//   GetAIRegionCountOfGroupsByHandle                             @ 006af0a4  body=33, c=0/3
//   GetAIRegionCustomNameByIndex                                 @ 006a9ee4  body=93, c=0/6
//   GetAIRegionEnabled                                           @ 006a9dd4  body=57, c=0/3
//   GetAIRegionEnabledByHandle                                   @ 006af064  body=31, c=0/2
//   GetAIRegionExecuteAsFuncByHandle                             @ 006af6c0  body=31, c=0/2
//   GetAIRegionExtends                                           @ 006aa33c  body=109, c=0/3
//   GetAIRegionExtendsByHandle                                   @ 006af2b0  body=83, c=0/2
//   GetAIRegionGOHandleByGOIndexByHandle                         @ 006af120  body=42, c=0/3
//   GetAIRegionGRHandleByGroupIndex                              @ 006aa110  body=75, c=0/5
//   GetAIRegionGRHandleByGroupIndexByHandle                      @ 006af0c8  body=49, c=0/4
//   GetAIRegionGroupExists                                       @ 006aa224  body=62, c=0/4
//   GetAIRegionGroupExists2                                      @ 006aa264  body=65, c=0/4
//   GetAIRegionGroupIndex                                        @ 006aa2a8  body=66, c=0/4
//   GetAIRegionGroupNameByGroupIndex                             @ 006aa0b0  body=94, c=0/6
//   GetAIRegionHandleByIndex                                     @ 006aeff8  body=28, c=0/3
//   GetAIRegionHandleByName                                      @ 006aefdc  body=28, c=0/3
//   GetAIRegionIndexByHandle                                     @ 006af014  body=34, c=0/3
//   GetAIRegionIntervalByHandle                                  @ 006af4e8  body=31, c=0/2
//   GetAIRegionManagerEnabled                                    @ 006a9268  body=31, c=0/2
//   GetAIRegionNameByHandle                                      @ 006aefa8  body=52, c=0/4
//   GetAIRegionNameByIndex                                       @ 006a9d84  body=78, c=0/5
//   GetAIRegionNotifyStateName                                   @ 006aa2ec  body=78, c=0/5
//   GetAIRegionNotifyStateNameByHandle                           @ 006af220  body=52, c=0/4
//   GetAIRegionObjectExists                                      @ 006aa15c  body=62, c=0/4
//   GetAIRegionObjectExists2                                     @ 006aa19c  body=65, c=0/4
//   GetAIRegionObjectIndex                                       @ 006aa1e0  body=66, c=0/4
//   GetAIRegionOnDecludeByHandle                                 @ 006af610  body=52, c=0/4
//   GetAIRegionOnIncludeByHandle                                 @ 006af5bc  body=52, c=0/4
//   GetAIRegionOnNotifyByHandle                                  @ 006af664  body=52, c=0/4
//   GetAIRegionOnProgressByHandle                                @ 006af494  body=51, c=0/4
//   GetAIRegionPlayerNameByGroupIndex                            @ 006aa050  body=93, c=0/6
//   GetAIRegionPlayerNameByIndex                                 @ 006a9e84  body=93, c=0/6
//   GetAIRegionScanModeByHandle                                  @ 006af57c  body=32, c=0/2
//   GetAIRegionScanObjectsByHandle                               @ 006af454  body=31, c=0/2
//   GetAIRegionScanPlayerByHandle                                @ 006af528  body=31, c=0/2
//   GetAIRegionStateMachineHandle                                @ 006af40c  body=31, c=0/2
//   GetAIRegionStateMachineHandleByName                          @ 006af42c  body=39, c=0/3
//   GetAIRegionUseCollisionByHandle                              @ 006af700  body=31, c=0/2
//   GetAIRegionUseInitializedByHandle                            @ 006af780  body=31, c=0/2
//   GetAIRegionUsePlayableObjByHandle                            @ 006af7c0  body=31, c=0/2
//   GetAIRegionUseScanPlayerByHandle                             @ 006af740  body=31, c=0/2
//   GetAIRegionUseVisibleByHandle                                @ 006af800  body=31, c=0/2
//   SetAIRegionEnabled                                           @ 006a9e10  body=56, c=0/3
//   SetAIRegionEnabledByHandle                                   @ 006af084  body=30, c=0/2
//   SetAIRegionExecuteAsFuncByHandle                             @ 006af6e0  body=30, c=0/2
//   SetAIRegionExtendsByHandle                                   @ 006af304  body=68, c=0/6
//   SetAIRegionIntervalByHandle                                  @ 006af508  body=30, c=0/2
//   SetAIRegionManager                                           @ 006a9288  body=37, c=0/2
//   SetAIRegionNameByHandle                                      @ 006aef4c  body=78, c=0/5
//   SetAIRegionNotifyStateNameByHandle                           @ 006af254  body=78, c=0/5
//   SetAIRegionOnDecludeByHandle                                 @ 006af644  body=32, c=0/3
//   SetAIRegionOnIncludeByHandle                                 @ 006af5f0  body=32, c=0/3
//   SetAIRegionOnNotifyByHandle                                  @ 006af698  body=39, c=0/3
//   SetAIRegionOnProgressByHandle                                @ 006af4c8  body=32, c=0/3
//   SetAIRegionScanModeByHandle                                  @ 006af59c  body=30, c=0/2
//   SetAIRegionScanObjectsByHandle                               @ 006af474  body=30, c=0/2
//   SetAIRegionScanPlayerByHandle                                @ 006af548  body=50, c=0/4
//   SetAIRegionUseCollisionByHandle                              @ 006af720  body=30, c=0/2
//   SetAIRegionUseInitializedByHandle                            @ 006af7a0  body=30, c=0/2
//   SetAIRegionUsePlayableObjByHandle                            @ 006af7e0  body=30, c=0/2
//   SetAIRegionUseScanPlayerByHandle                             @ 006af760  body=30, c=0/2
//   SetAIRegionUseVisibleByHandle                                @ 006af820  body=30, c=0/2
//
// =============================================================== //

// --- AIRegionDoClearObjects  @006a9f90  body=55  c=0/4 ---
//   callees: FUN_00767fdc, FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: procedure AIRegionDoClearObjects(const name: String) */

void __stdcall AIRegionDoClearObjects(char *name)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),name);
  }
  if (iVar1 != 0) {
    FUN_00767fdc();
  }
  return;
}


// --- AIRegionDoClearObjectsByHandle  @006af200  body=29  c=0/3 ---
//   callees: FUN_00767fdc, GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure AIRegionDoClearObjectsByHandle(const reghnd: Integer) */

void __stdcall AIRegionDoClearObjectsByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    FUN_00767fdc();
  }
  return;
}


// --- AIRegionDoScanObjects  @006a9f44  body=76  c=0/5 ---
//   callees: FUN_00767ff0, FUN_00768824, FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function AIRegionDoScanObjects(const name: String): Integer */

int __stdcall AIRegionDoScanObjects(char *name)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),name);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    FUN_00768824(iVar1,1,0);
    iVar1 = FUN_00767ff0(iVar1);
  }
  return iVar1;
}


// --- AIRegionDoScanObjectsByHandle  @006af14c  body=50  c=0/4 ---
//   callees: FUN_00767ff0, FUN_00768824, GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function AIRegionDoScanObjectsByHandle(const reghnd: Integer): Integer */

int __stdcall AIRegionDoScanObjectsByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    FUN_00768824(iVar2,1,0);
    iVar2 = FUN_00767ff0(iVar2);
  }
  return iVar2;
}


// --- AIRegionDoScanObjectsExtByHandle  @006af180  body=52  c=0/4 ---
//   callees: FUN_00767ff0, FUN_00768824, GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function AIRegionDoScanObjectsExtByHandle(const reghnd: Integer; const clear, notify:
   boolean): Integer */

int __stdcall AIRegionDoScanObjectsExtByHandle(int reghnd,bool clear,bool notify)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    FUN_00768824(iVar2,clear,notify);
    iVar2 = FUN_00767ff0(iVar2);
  }
  return iVar2;
}


// --- AIRegionDoUpdateObject  @006af1b4  body=76  c=0/6 ---
//   callees: FUN_0076857c, FUN_007693ac, GetAIRegionManager, GetDMScriptRoot, ValidateAIRegionHandle, ValidateGameObjectHandle


/* DWS-native: procedure AIRegionDoUpdateObject(const reghnd, gohnd: Integer; const notify: boolean)
    */

void __stdcall AIRegionDoUpdateObject(int reghnd,int gohnd,bool notify)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined3 in_stack_0000000d;
  
  uVar1 = GetDMScriptRoot();
  uVar1 = ValidateGameObjectHandle(uVar1,gohnd);
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateAIRegionHandle(uVar2,reghnd);
  if (iVar3 == 0) {
    GetDMScriptRoot();
    uVar2 = GetAIRegionManager();
    FUN_007693ac(uVar2,uVar1,_notify);
  }
  else {
    FUN_0076857c(iVar3,uVar1,_notify);
  }
  return;
}


// --- AIRegionFromParserStruct  @006af3d4  body=25  c=0/3 ---
//   callees: FUN_00769228, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: procedure AIRegionFromParserStruct(const parser: Integer) */

void __stdcall AIRegionFromParserStruct(int parser)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = GetAIRegionManager();
  FUN_00769228(uVar1,parser);
  return;
}


// --- AIRegionLoadFromTextFile  @006af3b8  body=25  c=0/3 ---
//   callees: FUN_007691d0, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: procedure AIRegionLoadFromTextFile(const filename: String) */

void __stdcall AIRegionLoadFromTextFile(char *filename)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = GetAIRegionManager();
  FUN_007691d0(uVar1,filename);
  return;
}


// --- AIRegionSaveToTextFile  @006af39c  body=25  c=0/3 ---
//   callees: FUN_00769188, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: procedure AIRegionSaveToTextFile(const filename: String) */

void __stdcall AIRegionSaveToTextFile(char *filename)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = GetAIRegionManager();
  FUN_00769188(uVar1,filename);
  return;
}


// --- AIRegionToParserStruct  @006af3f0  body=25  c=0/3 ---
//   callees: FUN_00769284, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: procedure AIRegionToParserStruct(const parser: Integer) */

void __stdcall AIRegionToParserStruct(int parser)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = GetAIRegionManager();
  FUN_00769284(uVar1,parser);
  return;
}


// --- CreateAIRegion  @006af038  body=42  c=0/4 ---
//   callees: FUN_00768dec, GetAIRegionManager, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function CreateAIRegion(const name: String): Integer */

int __stdcall CreateAIRegion(char *name)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  iVar1 = FUN_00768dec(*(undefined4 *)(iVar1 + 0x34));
  _System_LStrAsg(iVar1 + 0xc,name);
  return iVar1;
}


// --- DeleteAIRegionByHandle  @006af348  body=55  c=0/5 ---
//   callees: FUN_00425a7c, FUN_004260dc, GetAIRegionManager, GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure DeleteAIRegionByHandle(const reghnd: Integer) */

void __stdcall DeleteAIRegionByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    uVar1 = FUN_00425a7c(iVar2);
    GetDMScriptRoot();
    iVar2 = GetAIRegionManager();
    FUN_004260dc(*(undefined4 *)(iVar2 + 0x34),uVar1);
  }
  return;
}


// --- DeleteAIRegionByIndex  @006af380  body=28  c=0/3 ---
//   callees: FUN_004260dc, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: procedure DeleteAIRegionByIndex(const airegind: Integer) */

void __stdcall DeleteAIRegionByIndex(int airegind)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  FUN_004260dc(*(undefined4 *)(iVar1 + 0x34),airegind);
  return;
}


// --- GetAIRegionCountOfGameObjects  @006a9e48  body=59  c=0/4 ---
//   callees: FUN_00767ff0, FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetAIRegionCountOfGameObjects(const name: String): Integer */

int __stdcall GetAIRegionCountOfGameObjects(char *name)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),name);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00767ff0();
  }
  return iVar1;
}


// --- GetAIRegionCountOfGameObjectsByHandle  @006af0fc  body=33  c=0/3 ---
//   callees: FUN_00767ff0, GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionCountOfGameObjectsByHandle(const reghnd: Integer): Integer */

int __stdcall GetAIRegionCountOfGameObjectsByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00767ff0();
  }
  return iVar2;
}


// --- GetAIRegionCountOfGroups  @006aa014  body=59  c=0/4 ---
//   callees: FUN_007680cc, FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetAIRegionCountOfGroups(const name: String): Integer */

int __stdcall GetAIRegionCountOfGroups(char *name)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),name);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_007680cc();
  }
  return iVar1;
}


// --- GetAIRegionCountOfGroupsByHandle  @006af0a4  body=33  c=0/3 ---
//   callees: FUN_007680cc, GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionCountOfGroupsByHandle(const reghnd: Integer): Integer */

int __stdcall GetAIRegionCountOfGroupsByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007680cc();
  }
  return iVar2;
}


// --- GetAIRegionCustomNameByIndex  @006a9ee4  body=93  c=0/6 ---
//   callees: FUN_00766ce0, FUN_00768e04, FUN_007c7d48, GetAIRegionManager, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetAIRegionCustomNameByIndex(const name: String; index: Integer): String */

char * __stdcall GetAIRegionCustomNameByIndex(char *name,int index)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),index);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00766ce0(iVar1,in_stack_0000000c);
  }
  if (iVar1 == 0) {
    pcVar2 = (char *)_System_LStrClr(name);
  }
  else {
    pcVar2 = (char *)FUN_007c7d48(iVar1,name);
  }
  return pcVar2;
}


// --- GetAIRegionEnabled  @006a9dd4  body=57  c=0/3 ---
//   callees: FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetAIRegionEnabled(const name: String): Boolean */

bool __stdcall GetAIRegionEnabled(char *name)

{
  undefined1 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  iVar2 = GetAIRegionManager();
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetAIRegionManager();
    iVar2 = FUN_00768e04(*(undefined4 *)(iVar2 + 0x34),name);
  }
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar2 + 0x10);
  }
  return (bool)uVar1;
}


// --- GetAIRegionEnabledByHandle  @006af064  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionEnabledByHandle(const reghnd: Integer): Boolean */

bool __stdcall GetAIRegionEnabledByHandle(int reghnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateAIRegionHandle(uVar2,reghnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x10);
  }
  return (bool)uVar1;
}


// --- GetAIRegionExecuteAsFuncByHandle  @006af6c0  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionExecuteAsFuncByHandle(const reghnd: Integer): Boolean */

bool __stdcall GetAIRegionExecuteAsFuncByHandle(int reghnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateAIRegionHandle(uVar2,reghnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x6c);
  }
  return (bool)uVar1;
}


// --- GetAIRegionExtends  @006aa33c  body=109  c=0/3 ---
//   callees: FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: procedure GetAIRegionExtends(const name: String; var minx, miny, maxx, maxy: Float)
    */

void __stdcall GetAIRegionExtends(char *name,float *minx,float miny,float maxx,float maxy)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),name);
  }
  if (iVar1 == 0) {
    *minx = 0.0;
    *(undefined4 *)miny = 0;
    *(undefined4 *)maxx = 0;
    *(undefined4 *)maxy = 0;
  }
  else {
    *minx = *(float *)(iVar1 + 0x14);
    *(undefined4 *)miny = *(undefined4 *)(iVar1 + 0x18);
    *(undefined4 *)maxx = *(undefined4 *)(iVar1 + 0x1c);
    *(undefined4 *)maxy = *(undefined4 *)(iVar1 + 0x20);
  }
  return;
}


// --- GetAIRegionExtendsByHandle  @006af2b0  body=83  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure GetAIRegionExtendsByHandle(const reghnd: Integer; var minx, miny, maxx,
   maxy: Float) */

void __stdcall GetAIRegionExtendsByHandle(int reghnd,float *minx,float miny,float maxx,float maxy)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 == 0) {
    *minx = 0.0;
    *(undefined4 *)miny = 0;
    *(undefined4 *)maxx = 0;
    *(undefined4 *)maxy = 0;
  }
  else {
    *minx = *(float *)(iVar2 + 0x14);
    *(undefined4 *)miny = *(undefined4 *)(iVar2 + 0x18);
    *(undefined4 *)maxx = *(undefined4 *)(iVar2 + 0x1c);
    *(undefined4 *)maxy = *(undefined4 *)(iVar2 + 0x20);
  }
  return;
}


// --- GetAIRegionGOHandleByGOIndexByHandle  @006af120  body=42  c=0/3 ---
//   callees: FUN_00766ce0, GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionGOHandleByGOIndexByHandle(const reghnd, index: Integer): Integer
    */

int __stdcall GetAIRegionGOHandleByGOIndexByHandle(int reghnd,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00766ce0(iVar2,index);
  }
  return iVar2;
}


// --- GetAIRegionGRHandleByGroupIndex  @006aa110  body=75  c=0/5 ---
//   callees: FUN_00766cfc, FUN_00768e04, FUN_007b03c0, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetAIRegionGRHandleByGroupIndex(const name: String; groupindex: Integer):
   Integer */

int __stdcall GetAIRegionGRHandleByGroupIndex(char *name,int groupindex)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),name);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00766cfc(iVar1,groupindex);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_007b03c0();
  }
  return iVar1;
}


// --- GetAIRegionGRHandleByGroupIndexByHandle  @006af0c8  body=49  c=0/4 ---
//   callees: FUN_00766cfc, FUN_007b03c0, GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionGRHandleByGroupIndexByHandle(const reghnd: Integer; groupindex:
   Integer): Integer */

int __stdcall GetAIRegionGRHandleByGroupIndexByHandle(int reghnd,int groupindex)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00766cfc(iVar2,groupindex);
  }
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b03c0();
  }
  return iVar2;
}


// --- GetAIRegionGroupExists  @006aa224  body=62  c=0/4 ---
//   callees: FUN_00768c08, FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetAIRegionGroupExists(const name: String; const playername: String):
   Boolean */

bool __stdcall GetAIRegionGroupExists(char *name,char *playername)

{
  undefined1 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  iVar2 = GetAIRegionManager();
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetAIRegionManager();
    iVar2 = FUN_00768e04(*(undefined4 *)(iVar2 + 0x34),name);
  }
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_00768c08(iVar2,playername);
  }
  return (bool)uVar1;
}


// --- GetAIRegionGroupExists2  @006aa264  body=65  c=0/4 ---
//   callees: FUN_00768c20, FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetAIRegionGroupExists2(const name: String; const playername: String; const
   groupname: String): Boolean */

bool __stdcall GetAIRegionGroupExists2(char *name,char *playername,char *groupname)

{
  undefined1 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  iVar2 = GetAIRegionManager();
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetAIRegionManager();
    iVar2 = FUN_00768e04(*(undefined4 *)(iVar2 + 0x34),name);
  }
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_00768c20(iVar2,playername,groupname);
  }
  return (bool)uVar1;
}


// --- GetAIRegionGroupIndex  @006aa2a8  body=66  c=0/4 ---
//   callees: FUN_00768c6c, FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetAIRegionGroupIndex(const name: String; const playername: String; const
   groupname: String): Integer */

int __stdcall GetAIRegionGroupIndex(char *name,char *playername,char *groupname)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),name);
  }
  if (iVar1 == 0) {
    iVar1 = -1;
  }
  else {
    iVar1 = FUN_00768c6c(iVar1,playername,groupname);
  }
  return iVar1;
}


// --- GetAIRegionGroupNameByGroupIndex  @006aa0b0  body=94  c=0/6 ---
//   callees: FUN_00766cfc, FUN_00768e04, GetAIRegionManager, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetAIRegionGroupNameByGroupIndex(const name: String; groupindex: Integer):
   String */

char * __stdcall GetAIRegionGroupNameByGroupIndex(char *name,int groupindex)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),groupindex);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00766cfc(iVar1,in_stack_0000000c);
  }
  if (iVar1 == 0) {
    pcVar2 = (char *)_System_LStrClr(name);
  }
  else {
    pcVar2 = (char *)_System_LStrAsg(name,*(undefined4 *)(iVar1 + 0xc));
  }
  return pcVar2;
}


// --- GetAIRegionHandleByIndex  @006aeff8  body=28  c=0/3 ---
//   callees: FUN_00768d30, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetAIRegionHandleByIndex(const index: Integer): Integer */

int __stdcall GetAIRegionHandleByIndex(int index)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  iVar1 = FUN_00768d30(*(undefined4 *)(iVar1 + 0x34),index);
  return iVar1;
}


// --- GetAIRegionHandleByName  @006aefdc  body=28  c=0/3 ---
//   callees: FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetAIRegionHandleByName(const name: String): Integer */

int __stdcall GetAIRegionHandleByName(char *name)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),name);
  return iVar1;
}


// --- GetAIRegionIndexByHandle  @006af014  body=34  c=0/3 ---
//   callees: FUN_00425a7c, GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionIndexByHandle(const reghnd: Integer): Integer */

int __stdcall GetAIRegionIndexByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_00425a7c();
  }
  return iVar2;
}


// --- GetAIRegionIntervalByHandle  @006af4e8  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionIntervalByHandle(const reghnd: Integer): Integer */

int __stdcall GetAIRegionIntervalByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x48);
  }
  return iVar2;
}


// --- GetAIRegionManagerEnabled  @006a9268  body=31  c=0/2 ---
//   callees: GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetAIRegionManagerEnabled(): Boolean */

bool __stdcall GetAIRegionManagerEnabled(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    return (bool)*(undefined1 *)(iVar1 + 0x30);
  }
  return false;
}


// --- GetAIRegionNameByHandle  @006aefa8  body=52  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetAIRegionNameByHandle(const reghnd: Integer): String */

char * __stdcall GetAIRegionNameByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(reghnd);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(reghnd,*(undefined4 *)(iVar2 + 0xc));
  }
  return pcVar3;
}


// --- GetAIRegionNameByIndex  @006a9d84  body=78  c=0/5 ---
//   callees: FUN_00768d30, GetAIRegionManager, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetAIRegionNameByIndex(index: Integer): String */

char * __stdcall GetAIRegionNameByIndex(int index)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768d30(*(undefined4 *)(iVar1 + 0x34),in_stack_00000008);
  }
  if (iVar1 == 0) {
    pcVar2 = (char *)_System_LStrClr(index);
  }
  else {
    pcVar2 = (char *)_System_LStrAsg(index,*(undefined4 *)(iVar1 + 0xc));
  }
  return pcVar2;
}


// --- GetAIRegionNotifyStateName  @006aa2ec  body=78  c=0/5 ---
//   callees: FUN_00768e04, GetAIRegionManager, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetAIRegionNotifyStateName(const name: String):String */

char * __stdcall GetAIRegionNotifyStateName(char *name)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),in_stack_00000008);
  }
  if (iVar1 == 0) {
    pcVar2 = (char *)_System_LStrClr(name);
  }
  else {
    pcVar2 = (char *)_System_LStrAsg(name,*(undefined4 *)(iVar1 + 0x60));
  }
  return pcVar2;
}


// --- GetAIRegionNotifyStateNameByHandle  @006af220  body=52  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetAIRegionNotifyStateNameByHandle(const reghnd: Integer): String */

char * __stdcall GetAIRegionNotifyStateNameByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(reghnd);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(reghnd,*(undefined4 *)(iVar2 + 0x60));
  }
  return pcVar3;
}


// --- GetAIRegionObjectExists  @006aa15c  body=62  c=0/4 ---
//   callees: FUN_00768ab4, FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetAIRegionObjectExists(const name: String; const playername: String):
   Boolean */

bool __stdcall GetAIRegionObjectExists(char *name,char *playername)

{
  undefined1 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  iVar2 = GetAIRegionManager();
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetAIRegionManager();
    iVar2 = FUN_00768e04(*(undefined4 *)(iVar2 + 0x34),name);
  }
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_00768ab4(iVar2,playername);
  }
  return (bool)uVar1;
}


// --- GetAIRegionObjectExists2  @006aa19c  body=65  c=0/4 ---
//   callees: FUN_00768acc, FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetAIRegionObjectExists2(const name: String; const playername: String; const
   basename: String): Boolean */

bool __stdcall GetAIRegionObjectExists2(char *name,char *playername,char *basename)

{
  undefined1 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  iVar2 = GetAIRegionManager();
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetAIRegionManager();
    iVar2 = FUN_00768e04(*(undefined4 *)(iVar2 + 0x34),name);
  }
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_00768acc(iVar2,playername,basename);
  }
  return (bool)uVar1;
}


// --- GetAIRegionObjectIndex  @006aa1e0  body=66  c=0/4 ---
//   callees: FUN_00768b18, FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetAIRegionObjectIndex(const name: String; const playername: String; const
   basename: String): Integer */

int __stdcall GetAIRegionObjectIndex(char *name,char *playername,char *basename)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),name);
  }
  if (iVar1 == 0) {
    iVar1 = -1;
  }
  else {
    iVar1 = FUN_00768b18(iVar1,playername,basename);
  }
  return iVar1;
}


// --- GetAIRegionOnDecludeByHandle  @006af610  body=52  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetAIRegionOnDecludeByHandle(const reghnd: Integer): String */

char * __stdcall GetAIRegionOnDecludeByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(reghnd);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(reghnd,*(undefined4 *)(iVar2 + 0x5c));
  }
  return pcVar3;
}


// --- GetAIRegionOnIncludeByHandle  @006af5bc  body=52  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetAIRegionOnIncludeByHandle(const reghnd: Integer): String */

char * __stdcall GetAIRegionOnIncludeByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(reghnd);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(reghnd,*(undefined4 *)(iVar2 + 0x58));
  }
  return pcVar3;
}


// --- GetAIRegionOnNotifyByHandle  @006af664  body=52  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetAIRegionOnNotifyByHandle(const reghnd: Integer): String */

char * __stdcall GetAIRegionOnNotifyByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(reghnd);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(reghnd,*(undefined4 *)(iVar2 + 0x60));
  }
  return pcVar3;
}


// --- GetAIRegionOnProgressByHandle  @006af494  body=51  c=0/4 ---
//   callees: FUN_00766d6c, GetDMScriptRoot, ValidateAIRegionHandle, _System_LStrClr


/* DWS-native: function GetAIRegionOnProgressByHandle(const reghnd: Integer): String */

char * __stdcall GetAIRegionOnProgressByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(reghnd);
  }
  else {
    pcVar3 = (char *)FUN_00766d6c(iVar2,reghnd);
  }
  return pcVar3;
}


// --- GetAIRegionPlayerNameByGroupIndex  @006aa050  body=93  c=0/6 ---
//   callees: FUN_00766cfc, FUN_00768e04, FUN_007b04a4, GetAIRegionManager, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetAIRegionPlayerNameByGroupIndex(const name: String; groupindex: Integer):
   String */

char * __stdcall GetAIRegionPlayerNameByGroupIndex(char *name,int groupindex)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),groupindex);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00766cfc(iVar1,in_stack_0000000c);
  }
  if (iVar1 == 0) {
    pcVar2 = (char *)_System_LStrClr(name);
  }
  else {
    pcVar2 = (char *)FUN_007b04a4(iVar1,name);
  }
  return pcVar2;
}


// --- GetAIRegionPlayerNameByIndex  @006a9e84  body=93  c=0/6 ---
//   callees: FUN_00766ce0, FUN_00768e04, FUN_007c7e58, GetAIRegionManager, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetAIRegionPlayerNameByIndex(const name: String; index: Integer): String */

char * __stdcall GetAIRegionPlayerNameByIndex(char *name,int index)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),index);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00766ce0(iVar1,in_stack_0000000c);
  }
  if (iVar1 == 0) {
    pcVar2 = (char *)_System_LStrClr(name);
  }
  else {
    pcVar2 = (char *)FUN_007c7e58(iVar1,name);
  }
  return pcVar2;
}


// --- GetAIRegionScanModeByHandle  @006af57c  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionScanModeByHandle(const reghnd: Integer): Integer */

int __stdcall GetAIRegionScanModeByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = (uint)*(byte *)(iVar2 + 0x6d);
  }
  return uVar3;
}


// --- GetAIRegionScanObjectsByHandle  @006af454  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionScanObjectsByHandle(const reghnd: Integer): Boolean */

bool __stdcall GetAIRegionScanObjectsByHandle(int reghnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateAIRegionHandle(uVar2,reghnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x44);
  }
  return (bool)uVar1;
}


// --- GetAIRegionScanPlayerByHandle  @006af528  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionScanPlayerByHandle(const reghnd: Integer): Integer */

int __stdcall GetAIRegionScanPlayerByHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x50);
  }
  return iVar2;
}


// --- GetAIRegionStateMachineHandle  @006af40c  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionStateMachineHandle(const reghnd: Integer): Integer */

int __stdcall GetAIRegionStateMachineHandle(int reghnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x40);
  }
  return iVar2;
}


// --- GetAIRegionStateMachineHandleByName  @006af42c  body=39  c=0/3 ---
//   callees: FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function GetAIRegionStateMachineHandleByName(const regname: String): Integer */

int __stdcall GetAIRegionStateMachineHandleByName(char *regname)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),regname);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(iVar1 + 0x40);
  }
  return iVar1;
}


// --- GetAIRegionUseCollisionByHandle  @006af700  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionUseCollisionByHandle(const reghnd: Integer): Boolean */

bool __stdcall GetAIRegionUseCollisionByHandle(int reghnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateAIRegionHandle(uVar2,reghnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x6e);
  }
  return (bool)uVar1;
}


// --- GetAIRegionUseInitializedByHandle  @006af780  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionUseInitializedByHandle(const reghnd: Integer): Boolean */

bool __stdcall GetAIRegionUseInitializedByHandle(int reghnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateAIRegionHandle(uVar2,reghnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x70);
  }
  return (bool)uVar1;
}


// --- GetAIRegionUsePlayableObjByHandle  @006af7c0  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionUsePlayableObjByHandle(const reghnd: Integer): Boolean */

bool __stdcall GetAIRegionUsePlayableObjByHandle(int reghnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateAIRegionHandle(uVar2,reghnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x71);
  }
  return (bool)uVar1;
}


// --- GetAIRegionUseScanPlayerByHandle  @006af740  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionUseScanPlayerByHandle(const reghnd: Integer): Boolean */

bool __stdcall GetAIRegionUseScanPlayerByHandle(int reghnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateAIRegionHandle(uVar2,reghnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x6f);
  }
  return (bool)uVar1;
}


// --- GetAIRegionUseVisibleByHandle  @006af800  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: function GetAIRegionUseVisibleByHandle(const reghnd: Integer): Boolean */

bool __stdcall GetAIRegionUseVisibleByHandle(int reghnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateAIRegionHandle(uVar2,reghnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x72);
  }
  return (bool)uVar1;
}


// --- SetAIRegionEnabled  @006a9e10  body=56  c=0/3 ---
//   callees: FUN_00768e04, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: procedure SetAIRegionEnabled(const name: String; enabled: Boolean) */

void __stdcall SetAIRegionEnabled(char *name,bool enabled)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00768e04(*(undefined4 *)(iVar1 + 0x34),name);
  }
  if (iVar1 != 0) {
    *(bool *)(iVar1 + 0x10) = enabled;
  }
  return;
}


// --- SetAIRegionEnabledByHandle  @006af084  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionEnabledByHandle(const reghnd: Integer; enabled: Boolean) */

void __stdcall SetAIRegionEnabledByHandle(int reghnd,bool enabled)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x10) = enabled;
  }
  return;
}


// --- SetAIRegionExecuteAsFuncByHandle  @006af6e0  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionExecuteAsFuncByHandle(const reghnd: Integer; const execasfunc:
   Boolean) */

void __stdcall SetAIRegionExecuteAsFuncByHandle(int reghnd,bool execasfunc)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x6c) = execasfunc;
  }
  return;
}


// --- SetAIRegionExtendsByHandle  @006af304  body=68  c=0/6 ---
//   callees: FUN_00767e24, FUN_00767e44, FUN_00767e64, FUN_00767e84, GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionExtendsByHandle(const reghnd: Integer; minx, miny, maxx, maxy:
   Float) */

void __stdcall SetAIRegionExtendsByHandle(int reghnd,float minx,float miny,float maxx,float maxy)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    FUN_00767e64(iVar2);
    FUN_00767e84(iVar2);
    FUN_00767e24(iVar2);
    FUN_00767e44(iVar2);
  }
  return;
}


// --- SetAIRegionIntervalByHandle  @006af508  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionIntervalByHandle(const reghnd, interval: Integer) */

void __stdcall SetAIRegionIntervalByHandle(int reghnd,int interval)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x48) = interval;
  }
  return;
}


// --- SetAIRegionManager  @006a9288  body=37  c=0/2 ---
//   callees: GetAIRegionManager, GetDMScriptRoot


/* DWS-native: procedure SetAIRegionManager(enabled: Boolean) */

void __stdcall SetAIRegionManager(bool enabled)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    *(bool *)(iVar1 + 0x30) = enabled;
  }
  return;
}


// --- SetAIRegionNameByHandle  @006aef4c  body=78  c=0/5 ---
//   callees: FUN_004058b0, GetDMScriptRoot, ValidateAIRegionHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetAIRegionNameByHandle(const reghnd: Integer; name: String) */

void __stdcall SetAIRegionNameByHandle(int reghnd,char *name)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6aef58;
  FUN_004058b0(name);
  puStack_10 = &LAB_006aef9a;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateAIRegionHandle(uVar2,reghnd);
  if (iVar3 != 0) {
    _System_LStrAsg(iVar3 + 0xc,name);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006aefa1;
  puStack_10 = (undefined1 *)0x6aef99;
  _System_LStrClr(&name,uStack_14,puVar1);
  return;
}


// --- SetAIRegionNotifyStateNameByHandle  @006af254  body=78  c=0/5 ---
//   callees: FUN_004058b0, GetDMScriptRoot, ValidateAIRegionHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetAIRegionNotifyStateNameByHandle(const reghnd: Integer; state: String) */

void __stdcall SetAIRegionNotifyStateNameByHandle(int reghnd,char *state)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6af260;
  FUN_004058b0(state);
  puStack_10 = &LAB_006af2a2;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateAIRegionHandle(uVar2,reghnd);
  if (iVar3 != 0) {
    _System_LStrAsg(iVar3 + 0x60,state);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006af2a9;
  puStack_10 = (undefined1 *)0x6af2a1;
  _System_LStrClr(&state,uStack_14,puVar1);
  return;
}


// --- SetAIRegionOnDecludeByHandle  @006af644  body=32  c=0/3 ---
//   callees: FUN_00767df0, GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionOnDecludeByHandle(const reghnd: Integer; const ondeclude:
   String) */

void __stdcall SetAIRegionOnDecludeByHandle(int reghnd,char *ondeclude)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    FUN_00767df0(iVar2,ondeclude);
  }
  return;
}


// --- SetAIRegionOnIncludeByHandle  @006af5f0  body=32  c=0/3 ---
//   callees: FUN_00767dbc, GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionOnIncludeByHandle(const reghnd: Integer; const oninclude:
   String) */

void __stdcall SetAIRegionOnIncludeByHandle(int reghnd,char *oninclude)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    FUN_00767dbc(iVar2,oninclude);
  }
  return;
}


// --- SetAIRegionOnNotifyByHandle  @006af698  body=39  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle, _System_LStrAsg


/* DWS-native: procedure SetAIRegionOnNotifyByHandle(const reghnd: Integer; const onnotify: String)
    */

void __stdcall SetAIRegionOnNotifyByHandle(int reghnd,char *onnotify)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    _System_LStrAsg(iVar2 + 0x60,onnotify);
  }
  return;
}


// --- SetAIRegionOnProgressByHandle  @006af4c8  body=32  c=0/3 ---
//   callees: FUN_00766d80, GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionOnProgressByHandle(const reghnd: Integer; const onprogress:
   String) */

void __stdcall SetAIRegionOnProgressByHandle(int reghnd,char *onprogress)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    FUN_00766d80(iVar2,onprogress);
  }
  return;
}


// --- SetAIRegionScanModeByHandle  @006af59c  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionScanModeByHandle(const reghnd, scanmode: Integer) */

void __stdcall SetAIRegionScanModeByHandle(int reghnd,int scanmode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    *(undefined1 *)(iVar2 + 0x6d) = (undefined1)scanmode;
  }
  return;
}


// --- SetAIRegionScanObjectsByHandle  @006af474  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionScanObjectsByHandle(const reghnd: Integer; const scanobj:
   Boolean) */

void __stdcall SetAIRegionScanObjectsByHandle(int reghnd,bool scanobj)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x44) = scanobj;
  }
  return;
}


// --- SetAIRegionScanPlayerByHandle  @006af548  body=50  c=0/4 ---
//   callees: FUN_00706180, FUN_00766dc8, GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionScanPlayerByHandle(const reghnd, plhnd: Integer) */

void __stdcall SetAIRegionScanPlayerByHandle(int reghnd,int plhnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    uVar1 = GetDMScriptRoot();
    uVar1 = FUN_00706180(uVar1,plhnd);
    FUN_00766dc8(iVar2,uVar1);
  }
  return;
}


// --- SetAIRegionUseCollisionByHandle  @006af720  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionUseCollisionByHandle(const reghnd: Integer; const val: Boolean)
    */

void __stdcall SetAIRegionUseCollisionByHandle(int reghnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x6e) = val;
  }
  return;
}


// --- SetAIRegionUseInitializedByHandle  @006af7a0  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionUseInitializedByHandle(const reghnd: Integer; const val:
   Boolean) */

void __stdcall SetAIRegionUseInitializedByHandle(int reghnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x70) = val;
  }
  return;
}


// --- SetAIRegionUsePlayableObjByHandle  @006af7e0  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionUsePlayableObjByHandle(const reghnd: Integer; const val:
   Boolean) */

void __stdcall SetAIRegionUsePlayableObjByHandle(int reghnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x71) = val;
  }
  return;
}


// --- SetAIRegionUseScanPlayerByHandle  @006af760  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionUseScanPlayerByHandle(const reghnd: Integer; const val: Boolean)
    */

void __stdcall SetAIRegionUseScanPlayerByHandle(int reghnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x6f) = val;
  }
  return;
}


// --- SetAIRegionUseVisibleByHandle  @006af820  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateAIRegionHandle


/* DWS-native: procedure SetAIRegionUseVisibleByHandle(const reghnd: Integer; const val: Boolean) */

void __stdcall SetAIRegionUseVisibleByHandle(int reghnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(uVar1,reghnd);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x72) = val;
  }
  return;
}


