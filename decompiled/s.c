// =============================================================== //
// Bucket: s
// Functions: 44
// =============================================================== //
//
// Table of contents:
//   GetSLogicFrmMaxWidth                                         @ 00698908  body=25, c=0/2
//   GetSLogicTestLineDistance                                    @ 006989c4  body=452, c=0/14
//   SLogicFrmPointGetPath                                        @ 0069943c  body=250, c=0/7
//   SLogicFrmRotateGetAlignDefDirection                          @ 006997bc  body=34, c=0/2
//   SLogicFrmRotateGetAlignPosition                              @ 00699770  body=34, c=0/2
//   SLogicFrmRotateGetBlockRadius                                @ 00699808  body=46, c=0/2
//   SLogicFrmRotateGetDeltaAngle                                 @ 006998b8  body=46, c=0/2
//   SLogicFrmRotateGetDirection                                  @ 00699910  body=104, c=0/2
//   SLogicFrmRotateGetFindFreePosition                           @ 00699978  body=34, c=0/2
//   SLogicFrmRotateGetMaxGroupsAngle                             @ 00699b2c  body=49, c=0/2
//   SLogicFrmRotateGetMaxGroupsDist                              @ 00699acc  body=49, c=0/2
//   SLogicFrmRotateGetMaxWidth                                   @ 00699a74  body=46, c=0/2
//   SLogicFrmRotateGetPosition                                   @ 00699708  body=104, c=0/2
//   SLogicFrmRotateGetReactionRadius                             @ 006995e8  body=46, c=0/2
//   SLogicFrmRotateGetRowShift                                   @ 00699a1c  body=46, c=0/2
//   SLogicFrmRotateGetSamplingDirRadius                          @ 00699860  body=46, c=0/2
//   SLogicFrmRotateGetShift                                      @ 006999c4  body=46, c=0/2
//   SLogicFrmRotateGetStaticDir                                  @ 00699be0  body=37, c=0/2
//   SLogicFrmRotateGetStretchRadius                              @ 00699640  body=46, c=0/2
//   SLogicFrmRotateGetStretchResult                              @ 006996e4  body=34, c=0/2
//   SLogicFrmRotateGetUseLinesFormation                          @ 00699c80  body=34, c=0/2
//   SLogicFrmRotateGetUsePointFormation                          @ 00699c34  body=34, c=0/2
//   SLogicFrmRotateGetUseReflect                                 @ 00699b8c  body=37, c=0/2
//   SLogicFrmRotateGetUseStretchRadius                           @ 00699698  body=34, c=0/2
//   SLogicFrmRotateSetAlignDefDirection                          @ 006997e0  body=40, c=0/2
//   SLogicFrmRotateSetAlignPosition                              @ 00699794  body=40, c=0/2
//   SLogicFrmRotateSetBlockRadius                                @ 00699838  body=40, c=0/2
//   SLogicFrmRotateSetDeltaAngle                                 @ 006998e8  body=40, c=0/2
//   SLogicFrmRotateSetFindFreePosition                           @ 0069999c  body=40, c=0/2
//   SLogicFrmRotateSetMaxGroupsAngle                             @ 00699b60  body=43, c=0/2
//   SLogicFrmRotateSetMaxGroupsDist                              @ 00699b00  body=43, c=0/2
//   SLogicFrmRotateSetMaxWidth                                   @ 00699aa4  body=40, c=0/2
//   SLogicFrmRotateSetReactionRadius                             @ 00699618  body=40, c=0/2
//   SLogicFrmRotateSetRowShift                                   @ 00699a4c  body=40, c=0/2
//   SLogicFrmRotateSetSamplingDirRadius                          @ 00699890  body=40, c=0/2
//   SLogicFrmRotateSetShift                                      @ 006999f4  body=40, c=0/2
//   SLogicFrmRotateSetStaticDir                                  @ 00699c08  body=43, c=0/2
//   SLogicFrmRotateSetStretchRadius                              @ 00699670  body=40, c=0/2
//   SLogicFrmRotateSetUseLinesFormation                          @ 00699ca4  body=40, c=0/2
//   SLogicFrmRotateSetUsePointFormation                          @ 00699c58  body=40, c=0/2
//   SLogicFrmRotateSetUseReflect                                 @ 00699bb4  body=43, c=0/2
//   SLogicFrmRotateSetUseStretchRadius                           @ 006996bc  body=40, c=0/2
//   SLogicGetTrackPointByIndex                                   @ 00699560  body=135, c=0/4
//   SLogicGetTrackPointsCount                                    @ 00699538  body=39, c=0/2
//
// =============================================================== //

// --- GetSLogicFrmMaxWidth  @00698908  body=25  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetSLogicFrmMaxWidth: Float */

float __stdcall GetSLogicFrmMaxWidth(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  return *(float *)(*(int *)(puVar1 + 0x4c) + 0x3c);
}


// --- GetSLogicTestLineDistance  @006989c4  body=452  c=0/14 ---
//   callees: FUN_004a2144, FUN_004a2338, FUN_004a328c, FUN_004a359c, FUN_004a368c, FUN_004a6bec, FUN_005103e0, FUN_007d9374, ... +6 more


/* DWS-native: function GetSLogicTestLineDistance(vstartx, vstartz, vdirx, vdirz: Float): Float */

float __stdcall GetSLogicTestLineDistance(float vstartx,float vstartz,float vdirx,float vdirz)

{
  int iVar1;
  char cVar2;
  undefined *puVar3;
  float fVar4;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  undefined1 local_84 [12];
  undefined4 local_78;
  undefined4 local_74;
  undefined4 local_70;
  float local_6c;
  undefined4 local_68;
  undefined4 local_64;
  undefined4 local_60;
  undefined4 local_5c;
  undefined4 local_58;
  undefined4 local_54;
  undefined1 local_50 [12];
  undefined4 local_44;
  undefined4 local_40;
  undefined4 local_3c;
  undefined1 local_38 [12];
  undefined1 local_2c [12];
  undefined1 local_20 [12];
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  
  puVar3 = GetDMScriptRoot();
  puVar3 = GetPlayersCollection(puVar3);
  iVar1 = *(int *)(*(int *)(puVar3 + 0x50) + 0x38);
  if (*(int *)(iVar1 + 4) == 0) {
    puVar3 = GetDMScriptRoot();
    FUN_0084dbf4(iVar1,*(undefined4 *)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x5c) + 4));
    FUN_0085c838(*(undefined4 *)(iVar1 + 0xc),0,0,*(undefined4 *)(*(int *)(iVar1 + 4) + 4),
                 *(undefined4 *)(*(int *)(iVar1 + 4) + 8));
    *(undefined1 *)(*(int *)(iVar1 + 4) + 0x50) = 0;
  }
  GetDMScriptRoot();
  FUN_004a6bec();
  local_14 = (float)(in_ST0 * (float10)2.0);
  FUN_004a2144(local_20);
  FUN_004a2144(local_2c);
  FUN_004a328c(local_2c);
  FUN_0084b10c(iVar1,local_20,local_2c,&local_44,local_38,local_14);
  FUN_004a359c(local_2c);
  FUN_0084b10c(iVar1,local_20,local_2c,&local_5c,local_50,local_14);
  FUN_007d9374(*(undefined4 *)(iVar1 + 4),local_20,&local_10);
  cVar2 = FUN_0084a958(iVar1,local_10,local_c);
  if (cVar2 == '\0') {
    FUN_005103e0(local_20,&local_5c);
    local_6c = (float)in_ST1;
    FUN_005103e0(local_20,&local_44);
    if (in_ST2 <= (float10)local_6c) {
      local_68 = local_44;
      local_64 = local_40;
      local_60 = local_3c;
      FUN_004a359c(local_2c);
    }
    else {
      local_68 = local_5c;
      local_64 = local_58;
      local_60 = local_54;
    }
    FUN_004a368c(local_2c,local_84);
    FUN_004a2338(&local_68,local_84,&local_78);
    local_68 = local_78;
    local_64 = local_74;
    local_60 = local_70;
    FUN_0084b10c(iVar1,&local_68,local_2c,&local_44,local_38,local_14);
    fVar4 = (float)FUN_005103e0(&local_68,local_38);
  }
  else {
    fVar4 = (float)FUN_005103e0(local_38,local_50);
  }
  return fVar4;
}


// --- SLogicFrmPointGetPath  @0069943c  body=250  c=0/7 ---
//   callees: FUN_004a2144, FUN_007d9374, FUN_0085d154, FUN_0085ddf0, FUN_0085f800, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmPointGetPath(const startx, starty, endx, endy: Float): Boolean */

bool __stdcall SLogicFrmPointGetPath(float startx,float starty,float endx,float endy)

{
  int iVar1;
  undefined1 uVar2;
  undefined *puVar3;
  undefined1 *puVar4;
  undefined1 local_20 [12];
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puVar3 = GetDMScriptRoot();
  puVar3 = GetPlayersCollection(puVar3);
  if (puVar3 == (undefined *)0x0) {
    uVar2 = 0;
  }
  else {
    puVar3 = GetDMScriptRoot();
    puVar3 = GetPlayersCollection(puVar3);
    iVar1 = *(int *)(*(int *)(*(int *)(puVar3 + 0x74) + 0x38) + 0xc);
    FUN_004a2144(local_20);
    puVar4 = local_20;
    puVar3 = GetDMScriptRoot();
    FUN_007d9374(*(undefined4 *)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x5c) + 4),puVar4,&local_14);
    FUN_0085d154(iVar1,local_10,local_14,&local_c,&local_8,10);
    *(undefined4 *)(iVar1 + 0x10) = local_c;
    *(undefined4 *)(iVar1 + 0x14) = local_8;
    FUN_004a2144(local_20);
    puVar4 = local_20;
    puVar3 = GetDMScriptRoot();
    FUN_007d9374(*(undefined4 *)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x5c) + 4),puVar4,&local_14);
    FUN_0085d154(iVar1,local_10,local_14,&local_c,&local_8,10);
    *(undefined4 *)(iVar1 + 0x18) = local_c;
    *(undefined4 *)(iVar1 + 0x1c) = local_8;
    uVar2 = FUN_0085ddf0(iVar1);
    puVar3 = GetDMScriptRoot();
    FUN_0085f800(iVar1,*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x5c) + 4) + 0x24));
  }
  return (bool)uVar2;
}


// --- SLogicFrmRotateGetAlignDefDirection  @006997bc  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetAlignDefDirection: Boolean */

bool __stdcall SLogicFrmRotateGetAlignDefDirection(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x7c) + 0x59);
  }
  return false;
}


// --- SLogicFrmRotateGetAlignPosition  @00699770  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetAlignPosition: Boolean */

bool __stdcall SLogicFrmRotateGetAlignPosition(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x7c) + 0x58);
  }
  return false;
}


// --- SLogicFrmRotateGetBlockRadius  @00699808  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetBlockRadius: Float */

float __stdcall SLogicFrmRotateGetBlockRadius(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    fVar2 = *(float *)(*(int *)(puVar1 + 0x7c) + 0x5c);
  }
  return fVar2;
}


// --- SLogicFrmRotateGetDeltaAngle  @006998b8  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetDeltaAngle: Float */

float __stdcall SLogicFrmRotateGetDeltaAngle(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    fVar2 = *(float *)(*(int *)(puVar1 + 0x7c) + 0x70);
  }
  return fVar2;
}


// --- SLogicFrmRotateGetDirection  @00699910  body=104  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateGetDirection(var dirx: Float; var diry: Float; var dirz:
   Float) */

void __stdcall SLogicFrmRotateGetDirection(float *dirx,float *diry,float *dirz)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    *dirx = 0.0;
    *diry = 0.0;
    *dirz = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *dirx = *(float *)(*(int *)(puVar1 + 0x7c) + 0x10);
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *diry = *(float *)(*(int *)(puVar1 + 0x7c) + 0x14);
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *dirz = *(float *)(*(int *)(puVar1 + 0x7c) + 0x18);
  }
  return;
}


// --- SLogicFrmRotateGetFindFreePosition  @00699978  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetFindFreePosition: Boolean */

bool __stdcall SLogicFrmRotateGetFindFreePosition(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x7c) + 0x74);
  }
  return false;
}


// --- SLogicFrmRotateGetMaxGroupsAngle  @00699b2c  body=49  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetMaxGroupsAngle: Float */

float __stdcall SLogicFrmRotateGetMaxGroupsAngle(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    fVar2 = *(float *)(*(int *)(puVar1 + 0x7c) + 0x88);
  }
  return fVar2;
}


// --- SLogicFrmRotateGetMaxGroupsDist  @00699acc  body=49  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetMaxGroupsDist: Float */

float __stdcall SLogicFrmRotateGetMaxGroupsDist(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    fVar2 = *(float *)(*(int *)(puVar1 + 0x7c) + 0x84);
  }
  return fVar2;
}


// --- SLogicFrmRotateGetMaxWidth  @00699a74  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetMaxWidth: Float */

float __stdcall SLogicFrmRotateGetMaxWidth(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    fVar2 = *(float *)(*(int *)(puVar1 + 0x7c) + 0x3c);
  }
  return fVar2;
}


// --- SLogicFrmRotateGetPosition  @00699708  body=104  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateGetPosition(var posx: Float; var posy: Float; var posz:
   Float) */

void __stdcall SLogicFrmRotateGetPosition(float *posx,float *posy,float *posz)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    *posx = 0.0;
    *posy = 0.0;
    *posz = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *posx = *(float *)(*(int *)(puVar1 + 0x7c) + 0x28);
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *posy = *(float *)(*(int *)(puVar1 + 0x7c) + 0x2c);
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *posz = *(float *)(*(int *)(puVar1 + 0x7c) + 0x30);
  }
  return;
}


// --- SLogicFrmRotateGetReactionRadius  @006995e8  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetReactionRadius: Float */

float __stdcall SLogicFrmRotateGetReactionRadius(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    fVar2 = *(float *)(*(int *)(puVar1 + 0x7c) + 0x48);
  }
  return fVar2;
}


// --- SLogicFrmRotateGetRowShift  @00699a1c  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetRowShift: Float */

float __stdcall SLogicFrmRotateGetRowShift(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    fVar2 = *(float *)(*(int *)(puVar1 + 0x7c) + 0x7c);
  }
  return fVar2;
}


// --- SLogicFrmRotateGetSamplingDirRadius  @00699860  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetSamplingDirRadius: Float */

float __stdcall SLogicFrmRotateGetSamplingDirRadius(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    fVar2 = *(float *)(*(int *)(puVar1 + 0x7c) + 0x6c);
  }
  return fVar2;
}


// --- SLogicFrmRotateGetShift  @006999c4  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetShift: Float */

float __stdcall SLogicFrmRotateGetShift(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    fVar2 = *(float *)(*(int *)(puVar1 + 0x7c) + 0x78);
  }
  return fVar2;
}


// --- SLogicFrmRotateGetStaticDir  @00699be0  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetStaticDir: Boolean */

bool __stdcall SLogicFrmRotateGetStaticDir(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x7c) + 0x8d);
  }
  return false;
}


// --- SLogicFrmRotateGetStretchRadius  @00699640  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetStretchRadius: Float */

float __stdcall SLogicFrmRotateGetStretchRadius(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    fVar2 = *(float *)(*(int *)(puVar1 + 0x7c) + 0x4c);
  }
  return fVar2;
}


// --- SLogicFrmRotateGetStretchResult  @006996e4  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetStretchResult: Integer */

int __stdcall SLogicFrmRotateGetStretchResult(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    return *(int *)(*(int *)(puVar1 + 0x7c) + 0x54);
  }
  return 0;
}


// --- SLogicFrmRotateGetUseLinesFormation  @00699c80  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetUseLinesFormation: Boolean */

bool __stdcall SLogicFrmRotateGetUseLinesFormation(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x7c) + 0x76);
  }
  return false;
}


// --- SLogicFrmRotateGetUsePointFormation  @00699c34  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetUsePointFormation: Boolean */

bool __stdcall SLogicFrmRotateGetUsePointFormation(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x7c) + 0x75);
  }
  return false;
}


// --- SLogicFrmRotateGetUseReflect  @00699b8c  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetUseReflect: Boolean */

bool __stdcall SLogicFrmRotateGetUseReflect(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x7c) + 0x8c);
  }
  return false;
}


// --- SLogicFrmRotateGetUseStretchRadius  @00699698  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicFrmRotateGetUseStretchRadius: Boolean */

bool __stdcall SLogicFrmRotateGetUseStretchRadius(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x7c) + 0x50);
  }
  return false;
}


// --- SLogicFrmRotateSetAlignDefDirection  @006997e0  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetAlignDefDirection(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetAlignDefDirection(bool avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(bool *)(*(int *)(puVar1 + 0x7c) + 0x59) = avalue;
  }
  return;
}


// --- SLogicFrmRotateSetAlignPosition  @00699794  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetAlignPosition(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetAlignPosition(bool avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(bool *)(*(int *)(puVar1 + 0x7c) + 0x58) = avalue;
  }
  return;
}


// --- SLogicFrmRotateSetBlockRadius  @00699838  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetBlockRadius(aradius: Float) */

void __stdcall SLogicFrmRotateSetBlockRadius(float aradius)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(float *)(*(int *)(puVar1 + 0x7c) + 0x5c) = aradius;
  }
  return;
}


// --- SLogicFrmRotateSetDeltaAngle  @006998e8  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetDeltaAngle(angle: Float) */

void __stdcall SLogicFrmRotateSetDeltaAngle(float angle)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(float *)(*(int *)(puVar1 + 0x7c) + 0x70) = angle;
  }
  return;
}


// --- SLogicFrmRotateSetFindFreePosition  @0069999c  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetFindFreePosition(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetFindFreePosition(bool avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(bool *)(*(int *)(puVar1 + 0x7c) + 0x74) = avalue;
  }
  return;
}


// --- SLogicFrmRotateSetMaxGroupsAngle  @00699b60  body=43  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetMaxGroupsAngle(avalue: Float) */

void __stdcall SLogicFrmRotateSetMaxGroupsAngle(float avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(float *)(*(int *)(puVar1 + 0x7c) + 0x88) = avalue;
  }
  return;
}


// --- SLogicFrmRotateSetMaxGroupsDist  @00699b00  body=43  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetMaxGroupsDist(avalue: Float) */

void __stdcall SLogicFrmRotateSetMaxGroupsDist(float avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(float *)(*(int *)(puVar1 + 0x7c) + 0x84) = avalue;
  }
  return;
}


// --- SLogicFrmRotateSetMaxWidth  @00699aa4  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetMaxWidth(avalue: Float) */

void __stdcall SLogicFrmRotateSetMaxWidth(float avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(float *)(*(int *)(puVar1 + 0x7c) + 0x3c) = avalue;
  }
  return;
}


// --- SLogicFrmRotateSetReactionRadius  @00699618  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetReactionRadius(aradius: Float) */

void __stdcall SLogicFrmRotateSetReactionRadius(float aradius)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(float *)(*(int *)(puVar1 + 0x7c) + 0x48) = aradius;
  }
  return;
}


// --- SLogicFrmRotateSetRowShift  @00699a4c  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetRowShift(avalue: Float) */

void __stdcall SLogicFrmRotateSetRowShift(float avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(float *)(*(int *)(puVar1 + 0x7c) + 0x7c) = avalue;
  }
  return;
}


// --- SLogicFrmRotateSetSamplingDirRadius  @00699890  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetSamplingDirRadius(aradius: Float) */

void __stdcall SLogicFrmRotateSetSamplingDirRadius(float aradius)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(float *)(*(int *)(puVar1 + 0x7c) + 0x6c) = aradius;
  }
  return;
}


// --- SLogicFrmRotateSetShift  @006999f4  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetShift(avalue: Float) */

void __stdcall SLogicFrmRotateSetShift(float avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(float *)(*(int *)(puVar1 + 0x7c) + 0x78) = avalue;
  }
  return;
}


// --- SLogicFrmRotateSetStaticDir  @00699c08  body=43  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetStaticDir(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetStaticDir(bool avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(bool *)(*(int *)(puVar1 + 0x7c) + 0x8d) = avalue;
  }
  return;
}


// --- SLogicFrmRotateSetStretchRadius  @00699670  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetStretchRadius(aradius: Float) */

void __stdcall SLogicFrmRotateSetStretchRadius(float aradius)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(float *)(*(int *)(puVar1 + 0x7c) + 0x4c) = aradius;
  }
  return;
}


// --- SLogicFrmRotateSetUseLinesFormation  @00699ca4  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetUseLinesFormation(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetUseLinesFormation(bool avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(bool *)(*(int *)(puVar1 + 0x7c) + 0x76) = avalue;
  }
  return;
}


// --- SLogicFrmRotateSetUsePointFormation  @00699c58  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetUsePointFormation(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetUsePointFormation(bool avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(bool *)(*(int *)(puVar1 + 0x7c) + 0x75) = avalue;
  }
  return;
}


// --- SLogicFrmRotateSetUseReflect  @00699bb4  body=43  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetUseReflect(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetUseReflect(bool avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(bool *)(*(int *)(puVar1 + 0x7c) + 0x8c) = avalue;
  }
  return;
}


// --- SLogicFrmRotateSetUseStretchRadius  @006996bc  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicFrmRotateSetUseStretchRadius(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetUseStretchRadius(bool avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(bool *)(*(int *)(puVar1 + 0x7c) + 0x50) = avalue;
  }
  return;
}


// --- SLogicGetTrackPointByIndex  @00699560  body=135  c=0/4 ---
//   callees: FUN_004a6b30, FUN_004a9d98, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SLogicGetTrackPointByIndex(const ind: Integer; var posx, posy: Float) */

void __stdcall SLogicGetTrackPointByIndex(int ind,float *posx,float posy)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  float local_10 [2];
  undefined4 local_8;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = GetPlayersCollection(puVar2);
  if (puVar2 != (undefined *)0x0) {
    puVar2 = GetDMScriptRoot();
    GetPlayersCollection(puVar2);
    puVar2 = GetDMScriptRoot();
    iVar3 = *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x5c) + 4) + 0x24) + 8) +
            -1;
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      puVar2 = GetDMScriptRoot();
      FUN_004a9d98(*(undefined4 *)(*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x5c) + 4) + 0x24),
                   ind,local_10,iVar3);
      *posx = local_10[0];
      *(undefined4 *)posy = local_8;
    }
  }
  return;
}


// --- SLogicGetTrackPointsCount  @00699538  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function SLogicGetTrackPointsCount: Integer */

int __stdcall SLogicGetTrackPointsCount(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x24) + 8);
  }
  return -1;
}


