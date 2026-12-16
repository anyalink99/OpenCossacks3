// =============================================================== //
// Bucket: player/stretch
// Functions: 35
// =============================================================== //
//
// Table of contents:
//   AddPlayerStretchBrushGroupHandle                             @ 006950c8  body=66, c=0/4
//   ApplyPlayerStretchBrush                                      @ 00695168  body=75, c=0/5
//   ClearPlayerStretchBrushGroups                                @ 00695148  body=32, c=0/2
//   GetPlayerStretchBrushAdditiveMode                            @ 006954d4  body=34, c=0/2
//   GetPlayerStretchBrushCompleted                               @ 00695270  body=34, c=0/2
//   GetPlayerStretchBrushGroupCols                               @ 006952b8  body=37, c=0/2
//   GetPlayerStretchBrushGroupHandleByIndex                      @ 00695228  body=72, c=0/5
//   GetPlayerStretchBrushGroupRows                               @ 006952e0  body=36, c=0/3
//   GetPlayerStretchBrushGroupTargetAngle                        @ 00695304  body=45, c=0/2
//   GetPlayerStretchBrushGroupTargetPositionX                    @ 00695334  body=47, c=0/2
//   GetPlayerStretchBrushGroupTargetPositionY                    @ 00695364  body=47, c=0/2
//   GetPlayerStretchBrushGroupWallMode                           @ 0069548c  body=34, c=0/2
//   GetPlayerStretchBrushGroupsCount                             @ 00695294  body=36, c=0/3
//   GetPlayerStretchBrushRestrictLTPoint                         @ 00698578  body=60, c=0/2
//   GetPlayerStretchBrushRestrictMode                            @ 006984c4  body=34, c=0/2
//   GetPlayerStretchBrushRestrictRBPoint                         @ 006985b4  body=60, c=0/2
//   GetPlayerStretchBrushRowsCount                               @ 0069507c  body=36, c=0/3
//   GetPlayerStretchBrushUseOffset                               @ 006988c8  body=61, c=0/2
//   GetPlayerStretchLogicLinesGO                                 @ 0069929c  body=44, c=0/3
//   PlayerStretchBrushRayTrace                                   @ 006951f8  body=47, c=0/3
//   ProcessPlayerStretchBrushLogicLines                          @ 00695f74  body=200, c=0/6
//   SetPlayerStretchBrushAdditiveMode                            @ 006954b0  body=33, c=0/2
//   SetPlayerStretchBrushCompleted                               @ 006951d4  body=33, c=0/2
//   SetPlayerStretchBrushGroupCols                               @ 00695394  body=33, c=0/2
//   SetPlayerStretchBrushGroupHandle                             @ 0069510c  body=60, c=0/3
//   SetPlayerStretchBrushGroupTargetAngle                        @ 006953b8  body=96, c=0/3
//   SetPlayerStretchBrushGroupTargetPosition                     @ 0069541c  body=76, c=0/3
//   SetPlayerStretchBrushGroupWallMode                           @ 00695468  body=33, c=0/2
//   SetPlayerStretchBrushRestrictLTPoint                         @ 006984e8  body=70, c=0/3
//   SetPlayerStretchBrushRestrictMode                            @ 006984a0  body=33, c=0/2
//   SetPlayerStretchBrushRestrictRBPoint                         @ 00698530  body=70, c=0/3
//   SetPlayerStretchBrushRowPriority                             @ 006950a0  body=38, c=0/3
//   SetPlayerStretchBrushRowsCount                               @ 00695058  body=35, c=0/3
//   SetPlayerStretchBrushUseOffset                               @ 00698894  body=51, c=0/2
//   SetPlayerStretchLogicLinesGO                                 @ 006992c8  body=57, c=0/4
//
// =============================================================== //

// --- AddPlayerStretchBrushGroupHandle  @006950c8  body=66  c=0/4 ---
//   callees: FUN_0079b014, FUN_007b049c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure AddPlayerStretchBrushGroupHandle(grhandle: Integer) */

void __stdcall AddPlayerStretchBrushGroupHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = FUN_007b049c(puVar1);
    iVar2 = FUN_0079b014(*(undefined4 *)(iVar2 + 0x48),puVar1);
    if (iVar2 < 0) {
      iVar2 = FUN_007b049c(puVar1);
      (**(code **)(**(int **)(iVar2 + 0x48) + 8))(*(int **)(iVar2 + 0x48),puVar1);
    }
  }
  return;
}


// --- ApplyPlayerStretchBrush  @00695168  body=75  c=0/5 ---
//   callees: FUN_0079af38, FUN_0079af6c, FUN_007b50b8, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure ApplyPlayerStretchBrush(plhandle: Integer) */

void __stdcall ApplyPlayerStretchBrush(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if ((pTVar1 != (TPlayer *)0x0) && (*(char *)(*(int *)&pTVar1->field_0x48 + 8) != '\0')) {
    iVar2 = FUN_0079af6c(*(int *)&pTVar1->field_0x48);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        FUN_0079af38(*(undefined4 *)&pTVar1->field_0x48,iVar2);
        FUN_007b50b8();
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


// --- ClearPlayerStretchBrushGroups  @00695148  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure ClearPlayerStretchBrushGroups(plhandle: Integer) */

void __stdcall ClearPlayerStretchBrushGroups(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    (**(code **)(**(int **)&pTVar1->field_0x48 + 0x14))();
  }
  return;
}


// --- GetPlayerStretchBrushAdditiveMode  @006954d4  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerStretchBrushAdditiveMode(plhandle: Integer): Boolean */

bool __stdcall GetPlayerStretchBrushAdditiveMode(int plhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 == (TPlayer *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)&pTVar2->field_0x48 + 0x14);
  }
  return (bool)uVar1;
}


// --- GetPlayerStretchBrushCompleted  @00695270  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerStretchBrushCompleted(plhandle: Integer): Boolean */

bool __stdcall GetPlayerStretchBrushCompleted(int plhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 == (TPlayer *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)&pTVar2->field_0x48 + 8);
  }
  return (bool)uVar1;
}


// --- GetPlayerStretchBrushGroupCols  @006952b8  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetPlayerStretchBrushGroupCols(grhandle: Integer): Integer */

int __stdcall GetPlayerStretchBrushGroupCols(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 1;
  }
  else {
    iVar2 = *(int *)(puVar1 + 0xe4);
  }
  return iVar2;
}


// --- GetPlayerStretchBrushGroupHandleByIndex  @00695228  body=72  c=0/5 ---
//   callees: FUN_0079af38, FUN_0079af6c, GetDMScriptRoot, ValidatePlayerHandle, _GroupStruct_GetHandle


/* DWS-native: function GetPlayerStretchBrushGroupHandleByIndex(plhandle: Integer; index: Integer):
   Integer */

int __stdcall GetPlayerStretchBrushGroupHandleByIndex(int plhandle,int index)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (((pTVar1 != (TPlayer *)0x0) && (-1 < index)) &&
     (iVar2 = FUN_0079af6c(*(undefined4 *)&pTVar1->field_0x48), index < iVar2)) {
    FUN_0079af38(*(undefined4 *)&pTVar1->field_0x48,index);
    iVar2 = _GroupStruct_GetHandle();
    return iVar2;
  }
  return 0;
}


// --- GetPlayerStretchBrushGroupRows  @006952e0  body=36  c=0/3 ---
//   callees: FUN_007b4f2c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetPlayerStretchBrushGroupRows(grhandle: Integer): Integer */

int __stdcall GetPlayerStretchBrushGroupRows(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 1;
  }
  else {
    iVar2 = FUN_007b4f2c();
  }
  return iVar2;
}


// --- GetPlayerStretchBrushGroupTargetAngle  @00695304  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetPlayerStretchBrushGroupTargetAngle(grhandle: Integer): Float */

float __stdcall GetPlayerStretchBrushGroupTargetAngle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(puVar1 + 0xf4);
  }
  return fVar2;
}


// --- GetPlayerStretchBrushGroupTargetPositionX  @00695334  body=47  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetPlayerStretchBrushGroupTargetPositionX(grhandle: Integer): Float */

float __stdcall GetPlayerStretchBrushGroupTargetPositionX(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(puVar1 + 0xe8);
  }
  return fVar2;
}


// --- GetPlayerStretchBrushGroupTargetPositionY  @00695364  body=47  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetPlayerStretchBrushGroupTargetPositionY(grhandle: Integer): Float */

float __stdcall GetPlayerStretchBrushGroupTargetPositionY(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(puVar1 + 0xf0);
  }
  return fVar2;
}


// --- GetPlayerStretchBrushGroupWallMode  @0069548c  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetPlayerStretchBrushGroupWallMode(grhandle: Integer): Boolean */

bool __stdcall GetPlayerStretchBrushGroupWallMode(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0x1a0];
  }
  return (bool)uVar1;
}


// --- GetPlayerStretchBrushGroupsCount  @00695294  body=36  c=0/3 ---
//   callees: FUN_0079af6c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerStretchBrushGroupsCount(plhandle: Integer): Integer */

int __stdcall GetPlayerStretchBrushGroupsCount(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0079af6c(*(undefined4 *)&pTVar1->field_0x48);
  }
  return iVar2;
}


// --- GetPlayerStretchBrushRestrictLTPoint  @00698578  body=60  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure GetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; var ltpointx:
   Float; var ltpointy: Float) */

void __stdcall GetPlayerStretchBrushRestrictLTPoint(int plhandle,float *ltpointx,float *ltpointy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    *ltpointx = 0.0;
    *ltpointy = 0.0;
  }
  else {
    *ltpointx = *(float *)(*(int *)&pTVar1->field_0x48 + 0x18);
    *ltpointy = *(float *)(*(int *)&pTVar1->field_0x48 + 0x20);
  }
  return;
}


// --- GetPlayerStretchBrushRestrictMode  @006984c4  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerStretchBrushRestrictMode(plhandle: Integer): Boolean */

bool __stdcall GetPlayerStretchBrushRestrictMode(int plhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 == (TPlayer *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)&pTVar2->field_0x48 + 0x15);
  }
  return (bool)uVar1;
}


// --- GetPlayerStretchBrushRestrictRBPoint  @006985b4  body=60  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure GetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; var rbpointx:
   Float; var rbpointy: Float) */

void __stdcall GetPlayerStretchBrushRestrictRBPoint(int plhandle,float *rbpointx,float *rbpointy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    *rbpointx = 0.0;
    *rbpointy = 0.0;
  }
  else {
    *rbpointx = *(float *)(*(int *)&pTVar1->field_0x48 + 0x24);
    *rbpointy = *(float *)(*(int *)&pTVar1->field_0x48 + 0x2c);
  }
  return;
}


// --- GetPlayerStretchBrushRowsCount  @0069507c  body=36  c=0/3 ---
//   callees: FUN_0079afac, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerStretchBrushRowsCount(plhandle: Integer): Integer */

int __stdcall GetPlayerStretchBrushRowsCount(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0079afac(*(undefined4 *)&pTVar1->field_0x48);
  }
  return iVar2;
}


// --- GetPlayerStretchBrushUseOffset  @006988c8  body=61  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure GetPlayerStretchBrushUseOffset(plhandle: Integer; var useoffset: Boolean;
   var offsetx: Float; var offsety: Float; var offsetz: Float) */

void __stdcall
GetPlayerStretchBrushUseOffset
          (int plhandle,bool *useoffset,float *offsetx,float *offsety,float *offsetz)

{
  int iVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    iVar1 = *(int *)&pTVar2->field_0x48;
    *useoffset = *(bool *)(iVar1 + 0x30);
    *offsetx = *(float *)(iVar1 + 0x34);
    *offsety = *(float *)(iVar1 + 0x38);
    *offsetz = *(float *)(iVar1 + 0x3c);
  }
  return;
}


// --- GetPlayerStretchLogicLinesGO  @0069929c  body=44  c=0/3 ---
//   callees: GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle


/* DWS-native: function GetPlayerStretchLogicLinesGO(plhandle: Integer): Integer */

int __stdcall GetPlayerStretchLogicLinesGO(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  TGameSubManager *submanager;
  undefined *puVar2;
  int iVar3;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar3 = 0;
  }
  else {
    submanager = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(submanager);
    iVar3 = *(int *)(*(int *)(puVar2 + 0x48) + 0x4c);
  }
  return iVar3;
}


// --- PlayerStretchBrushRayTrace  @006951f8  body=47  c=0/3 ---
//   callees: FUN_0073fc60, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure PlayerStretchBrushRayTrace(plhandle: Integer) */

void __stdcall PlayerStretchBrushRayTrace(int plhandle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0073fc60(*(undefined4 *)&pDVar1->submanager->field_0x68,*(undefined4 *)&pTVar2->field_0x48);
  }
  return;
}


// --- ProcessPlayerStretchBrushLogicLines  @00695f74  body=200  c=0/6 ---
//   callees: FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Vector_Init3Reversed


/* DWS-native: function ProcessPlayerStretchBrushLogicLines(plhandle: Integer; fromx: Float; fromy:
   Float; tox: Float; toy: Float): Boolean */

bool __stdcall
ProcessPlayerStretchBrushLogicLines(int plhandle,float fromx,float fromy,float tox,float toy)

{
  int *piVar1;
  undefined1 uVar2;
  DMScriptRoot *root;
  TPlayer *pTVar3;
  TGameSubManager *submanager;
  undefined *puVar4;
  int local_10;
  int local_c;
  int local_8;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar3 == (TPlayer *)0x0) {
    uVar2 = 0;
  }
  else {
    submanager = (TGameSubManager *)GetDMScriptRoot();
    puVar4 = GetPlayersCollection(submanager);
    piVar1 = *(int **)(puVar4 + 0x48);
    FUN_0079b1e0(*(undefined4 *)&pTVar3->field_0x48);
    FUN_0079b24c(*(undefined4 *)&pTVar3->field_0x48);
    FUN_0079b1e0(*(undefined4 *)&pTVar3->field_0x48);
    FUN_0079b24c(*(undefined4 *)&pTVar3->field_0x48);
    _Vector_Init3Reversed(&local_10);
    piVar1[8] = local_10;
    piVar1[9] = local_c;
    piVar1[10] = local_8;
    _Vector_Init3Reversed(&local_10);
    piVar1[0xb] = local_10;
    piVar1[0xc] = local_c;
    piVar1[0xd] = local_8;
    (**(code **)(*piVar1 + 4))(piVar1,*(undefined4 *)&pTVar3->field_0x48);
    uVar2 = *(undefined1 *)(*(int *)&pTVar3->field_0x48 + 8);
  }
  return (bool)uVar2;
}


// --- SetPlayerStretchBrushAdditiveMode  @006954b0  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerStretchBrushAdditiveMode(plhandle: Integer; aval: Boolean) */

void __stdcall SetPlayerStretchBrushAdditiveMode(int plhandle,bool aval)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    *(bool *)(*(int *)&pTVar1->field_0x48 + 0x14) = aval;
  }
  return;
}


// --- SetPlayerStretchBrushCompleted  @006951d4  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerStretchBrushCompleted(plhandle: Integer; value: Boolean) */

void __stdcall SetPlayerStretchBrushCompleted(int plhandle,bool value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    *(bool *)(*(int *)&pTVar1->field_0x48 + 8) = value;
  }
  return;
}


// --- SetPlayerStretchBrushGroupCols  @00695394  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetPlayerStretchBrushGroupCols(grhandle: Integer; cols: Integer) */

void __stdcall SetPlayerStretchBrushGroupCols(int grhandle,int cols)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(int *)(puVar1 + 0xe4) = cols;
  }
  return;
}


// --- SetPlayerStretchBrushGroupHandle  @0069510c  body=60  c=0/3 ---
//   callees: FUN_007b049c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetPlayerStretchBrushGroupHandle(grhandle: Integer) */

void __stdcall SetPlayerStretchBrushGroupHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    iVar2 = FUN_007b049c(puVar1);
    (**(code **)(**(int **)(iVar2 + 0x48) + 0x14))();
    iVar2 = FUN_007b049c(puVar1);
    (**(code **)(**(int **)(iVar2 + 0x48) + 8))(*(int **)(iVar2 + 0x48),puVar1);
  }
  return;
}


// --- SetPlayerStretchBrushGroupTargetAngle  @006953b8  body=96  c=0/3 ---
//   callees: FUN_00510464, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetPlayerStretchBrushGroupTargetAngle(grhandle: Integer; angle: Float) */

void __stdcall SetPlayerStretchBrushGroupTargetAngle(int grhandle,float angle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(float *)(puVar1 + 0xf4) = angle;
    FUN_00510464(&local_10);
    *(undefined4 *)(puVar1 + 0xf8) = local_10;
    *(undefined4 *)(puVar1 + 0xfc) = local_c;
    *(undefined4 *)(puVar1 + 0x100) = local_8;
  }
  return;
}


// --- SetPlayerStretchBrushGroupTargetPosition  @0069541c  body=76  c=0/3 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle, _Vector_Init3Reversed


/* DWS-native: procedure SetPlayerStretchBrushGroupTargetPosition(grhandle: Integer; x: Float; z:
   Float) */

void __stdcall SetPlayerStretchBrushGroupTargetPosition(int grhandle,float x,float z)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    _Vector_Init3Reversed(&local_10);
    *(undefined4 *)(puVar1 + 0xe8) = local_10;
    *(undefined4 *)(puVar1 + 0xec) = local_c;
    *(undefined4 *)(puVar1 + 0xf0) = local_8;
  }
  return;
}


// --- SetPlayerStretchBrushGroupWallMode  @00695468  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetPlayerStretchBrushGroupWallMode(grhandle: Integer; aval: Boolean) */

void __stdcall SetPlayerStretchBrushGroupWallMode(int grhandle,bool aval)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0x1a0] = aval;
  }
  return;
}


// --- SetPlayerStretchBrushRestrictLTPoint  @006984e8  body=70  c=0/3 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle, _Vector_Init3Reversed_Alt


/* DWS-native: procedure SetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; ltpointx, ltpointy:
   Float) */

void __stdcall SetPlayerStretchBrushRestrictLTPoint(int plhandle,float ltpointx,float ltpointy)

{
  int iVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    _Vector_Init3Reversed_Alt(&local_10);
    iVar1 = *(int *)&pTVar2->field_0x48;
    *(undefined4 *)(iVar1 + 0x18) = local_10;
    *(undefined4 *)(iVar1 + 0x1c) = local_c;
    *(undefined4 *)(iVar1 + 0x20) = local_8;
  }
  return;
}


// --- SetPlayerStretchBrushRestrictMode  @006984a0  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerStretchBrushRestrictMode(plhandle: Integer; value: Boolean) */

void __stdcall SetPlayerStretchBrushRestrictMode(int plhandle,bool value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    *(bool *)(*(int *)&pTVar1->field_0x48 + 0x15) = value;
  }
  return;
}


// --- SetPlayerStretchBrushRestrictRBPoint  @00698530  body=70  c=0/3 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle, _Vector_Init3Reversed_Alt


/* DWS-native: procedure SetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; rbpointx, rbpointy:
   Float) */

void __stdcall SetPlayerStretchBrushRestrictRBPoint(int plhandle,float rbpointx,float rbpointy)

{
  int iVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    _Vector_Init3Reversed_Alt(&local_10);
    iVar1 = *(int *)&pTVar2->field_0x48;
    *(undefined4 *)(iVar1 + 0x24) = local_10;
    *(undefined4 *)(iVar1 + 0x28) = local_c;
    *(undefined4 *)(iVar1 + 0x2c) = local_8;
  }
  return;
}


// --- SetPlayerStretchBrushRowPriority  @006950a0  body=38  c=0/3 ---
//   callees: FUN_0079aff4, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerStretchBrushRowPriority(plhandle: Integer; row: Integer; priority:
   Integer) */

void __stdcall SetPlayerStretchBrushRowPriority(int plhandle,int row,int priority)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_0079aff4(*(undefined4 *)&pTVar1->field_0x48,row,priority);
  }
  return;
}


// --- SetPlayerStretchBrushRowsCount  @00695058  body=35  c=0/3 ---
//   callees: FUN_0079afbc, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerStretchBrushRowsCount(plhandle: Integer; count: Integer) */

void __stdcall SetPlayerStretchBrushRowsCount(int plhandle,int count)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_0079afbc(*(undefined4 *)&pTVar1->field_0x48,count);
  }
  return;
}


// --- SetPlayerStretchBrushUseOffset  @00698894  body=51  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerStretchBrushUseOffset(plhandle: Integer; useoffset: Boolean;
   offsetx, offsety, offsetz: Float) */

void __stdcall
SetPlayerStretchBrushUseOffset
          (int plhandle,bool useoffset,float offsetx,float offsety,float offsetz)

{
  int iVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    iVar1 = *(int *)&pTVar2->field_0x48;
    *(bool *)(iVar1 + 0x30) = useoffset;
    *(float *)(iVar1 + 0x34) = offsetx;
    *(float *)(iVar1 + 0x38) = offsety;
    *(float *)(iVar1 + 0x3c) = offsetz;
  }
  return;
}


// --- SetPlayerStretchLogicLinesGO  @006992c8  body=57  c=0/4 ---
//   callees: GetDMScriptRoot, GetPlayersCollection, ValidateGameObjectHandle, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerStretchLogicLinesGO(plhandle: Integer; gohandle: Integer) */

void __stdcall SetPlayerStretchLogicLinesGO(int plhandle,int gohandle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  TGameObject *pTVar3;
  TGameSubManager *submanager;
  undefined *puVar4;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    pDVar1 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
    submanager = (TGameSubManager *)GetDMScriptRoot();
    puVar4 = GetPlayersCollection(submanager);
    *(TGameObject **)(*(int *)(puVar4 + 0x48) + 0x4c) = pTVar3;
  }
  return;
}


