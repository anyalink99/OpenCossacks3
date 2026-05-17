// =============================================================== //
// Bucket: s
// Functions: 44
// =============================================================== //
//
// Table of contents:
//   GetSLogicFrmMaxWidth                                         @ 00698908  body=25, callers=0
//   GetSLogicTestLineDistance                                    @ 006989c4  body=452, callers=0
//   SLogicFrmPointGetPath                                        @ 0069943c  body=250, callers=0
//   SLogicFrmRotateGetAlignDefDirection                          @ 006997bc  body=34, callers=0
//   SLogicFrmRotateGetAlignPosition                              @ 00699770  body=34, callers=0
//   SLogicFrmRotateGetBlockRadius                                @ 00699808  body=46, callers=0
//   SLogicFrmRotateGetDeltaAngle                                 @ 006998b8  body=46, callers=0
//   SLogicFrmRotateGetDirection                                  @ 00699910  body=104, callers=0
//   SLogicFrmRotateGetFindFreePosition                           @ 00699978  body=34, callers=0
//   SLogicFrmRotateGetMaxGroupsAngle                             @ 00699b2c  body=49, callers=0
//   SLogicFrmRotateGetMaxGroupsDist                              @ 00699acc  body=49, callers=0
//   SLogicFrmRotateGetMaxWidth                                   @ 00699a74  body=46, callers=0
//   SLogicFrmRotateGetPosition                                   @ 00699708  body=104, callers=0
//   SLogicFrmRotateGetReactionRadius                             @ 006995e8  body=46, callers=0
//   SLogicFrmRotateGetRowShift                                   @ 00699a1c  body=46, callers=0
//   SLogicFrmRotateGetSamplingDirRadius                          @ 00699860  body=46, callers=0
//   SLogicFrmRotateGetShift                                      @ 006999c4  body=46, callers=0
//   SLogicFrmRotateGetStaticDir                                  @ 00699be0  body=37, callers=0
//   SLogicFrmRotateGetStretchRadius                              @ 00699640  body=46, callers=0
//   SLogicFrmRotateGetStretchResult                              @ 006996e4  body=34, callers=0
//   SLogicFrmRotateGetUseLinesFormation                          @ 00699c80  body=34, callers=0
//   SLogicFrmRotateGetUsePointFormation                          @ 00699c34  body=34, callers=0
//   SLogicFrmRotateGetUseReflect                                 @ 00699b8c  body=37, callers=0
//   SLogicFrmRotateGetUseStretchRadius                           @ 00699698  body=34, callers=0
//   SLogicFrmRotateSetAlignDefDirection                          @ 006997e0  body=40, callers=0
//   SLogicFrmRotateSetAlignPosition                              @ 00699794  body=40, callers=0
//   SLogicFrmRotateSetBlockRadius                                @ 00699838  body=40, callers=0
//   SLogicFrmRotateSetDeltaAngle                                 @ 006998e8  body=40, callers=0
//   SLogicFrmRotateSetFindFreePosition                           @ 0069999c  body=40, callers=0
//   SLogicFrmRotateSetMaxGroupsAngle                             @ 00699b60  body=43, callers=0
//   SLogicFrmRotateSetMaxGroupsDist                              @ 00699b00  body=43, callers=0
//   SLogicFrmRotateSetMaxWidth                                   @ 00699aa4  body=40, callers=0
//   SLogicFrmRotateSetReactionRadius                             @ 00699618  body=40, callers=0
//   SLogicFrmRotateSetRowShift                                   @ 00699a4c  body=40, callers=0
//   SLogicFrmRotateSetSamplingDirRadius                          @ 00699890  body=40, callers=0
//   SLogicFrmRotateSetShift                                      @ 006999f4  body=40, callers=0
//   SLogicFrmRotateSetStaticDir                                  @ 00699c08  body=43, callers=0
//   SLogicFrmRotateSetStretchRadius                              @ 00699670  body=40, callers=0
//   SLogicFrmRotateSetUseLinesFormation                          @ 00699ca4  body=40, callers=0
//   SLogicFrmRotateSetUsePointFormation                          @ 00699c58  body=40, callers=0
//   SLogicFrmRotateSetUseReflect                                 @ 00699bb4  body=43, callers=0
//   SLogicFrmRotateSetUseStretchRadius                           @ 006996bc  body=40, callers=0
//   SLogicGetTrackPointByIndex                                   @ 00699560  body=135, callers=0
//   SLogicGetTrackPointsCount                                    @ 00699538  body=39, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00698908
// name:      GetSLogicFrmMaxWidth
// signature: DWS-native: function GetSLogicFrmMaxWidth: Float
// body_size: 25
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetSLogicFrmMaxWidth: Float */

float __stdcall GetSLogicFrmMaxWidth(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  return *(float *)(*(int *)(iVar1 + 0x4c) + 0x3c);
}


// ====================================================================== //
// addr:      006989c4
// name:      GetSLogicTestLineDistance
// signature: DWS-native: function GetSLogicTestLineDistance(vstartx, vstartz, vdirx, vdirz: Float): Float
// body_size: 452
// callers (0): (none)
// callees (14): FUN_004a2144, FUN_004a2338, FUN_004a328c, FUN_004a359c, FUN_004a368c, FUN_004a6bec, FUN_005103e0, FUN_007d9374, ... +6 more
// ====================================================================== //


/* DWS-native: function GetSLogicTestLineDistance(vstartx, vstartz, vdirx, vdirz: Float): Float */

float __stdcall GetSLogicTestLineDistance(float vstartx,float vstartz,float vdirx,float vdirz)

{
  char cVar1;
  int iVar2;
  int iVar3;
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
  
  GetDMScriptRoot();
  iVar2 = GetPlayersCollection();
  iVar2 = *(int *)(*(int *)(iVar2 + 0x50) + 0x38);
  if (*(int *)(iVar2 + 4) == 0) {
    iVar3 = GetDMScriptRoot();
    FUN_0084dbf4(iVar2,*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4));
    FUN_0085c838(*(undefined4 *)(iVar2 + 0xc),0,0,*(undefined4 *)(*(int *)(iVar2 + 4) + 4),
                 *(undefined4 *)(*(int *)(iVar2 + 4) + 8));
    *(undefined1 *)(*(int *)(iVar2 + 4) + 0x50) = 0;
  }
  GetDMScriptRoot();
  FUN_004a6bec();
  local_14 = (float)(in_ST0 * (float10)2.0);
  FUN_004a2144(local_20);
  FUN_004a2144(local_2c);
  FUN_004a328c(local_2c);
  FUN_0084b10c(iVar2,local_20,local_2c,&local_44,local_38,local_14);
  FUN_004a359c(local_2c);
  FUN_0084b10c(iVar2,local_20,local_2c,&local_5c,local_50,local_14);
  FUN_007d9374(*(undefined4 *)(iVar2 + 4),local_20,&local_10);
  cVar1 = FUN_0084a958(iVar2,local_10,local_c);
  if (cVar1 == '\0') {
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
    FUN_0084b10c(iVar2,&local_68,local_2c,&local_44,local_38,local_14);
    fVar4 = (float)FUN_005103e0(&local_68,local_38);
  }
  else {
    fVar4 = (float)FUN_005103e0(local_38,local_50);
  }
  return fVar4;
}


// ====================================================================== //
// addr:      0069943c
// name:      SLogicFrmPointGetPath
// signature: DWS-native: function SLogicFrmPointGetPath(const startx, starty, endx, endy: Float): Boolean
// body_size: 250
// callers (0): (none)
// callees (7): FUN_004a2144, FUN_007d9374, FUN_0085d154, FUN_0085ddf0, FUN_0085f800, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmPointGetPath(const startx, starty, endx, endy: Float): Boolean */

bool __stdcall SLogicFrmPointGetPath(float startx,float starty,float endx,float endy)

{
  undefined1 uVar1;
  int iVar2;
  int iVar3;
  undefined1 *puVar4;
  undefined1 local_20 [12];
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  GetDMScriptRoot();
  iVar2 = GetPlayersCollection();
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    iVar2 = *(int *)(*(int *)(*(int *)(iVar2 + 0x74) + 0x38) + 0xc);
    FUN_004a2144(local_20);
    puVar4 = local_20;
    iVar3 = GetDMScriptRoot();
    FUN_007d9374(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4),puVar4,&local_14);
    FUN_0085d154(iVar2,local_10,local_14,&local_c,&local_8,10);
    *(undefined4 *)(iVar2 + 0x10) = local_c;
    *(undefined4 *)(iVar2 + 0x14) = local_8;
    FUN_004a2144(local_20);
    puVar4 = local_20;
    iVar3 = GetDMScriptRoot();
    FUN_007d9374(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4),puVar4,&local_14);
    FUN_0085d154(iVar2,local_10,local_14,&local_c,&local_8,10);
    *(undefined4 *)(iVar2 + 0x18) = local_c;
    *(undefined4 *)(iVar2 + 0x1c) = local_8;
    uVar1 = FUN_0085ddf0(iVar2);
    iVar3 = GetDMScriptRoot();
    FUN_0085f800(iVar2,*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 0x24)
                );
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006997bc
// name:      SLogicFrmRotateGetAlignDefDirection
// signature: DWS-native: function SLogicFrmRotateGetAlignDefDirection: Boolean
// body_size: 34
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetAlignDefDirection: Boolean */

bool __stdcall SLogicFrmRotateGetAlignDefDirection(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x7c) + 0x59);
  }
  return false;
}


// ====================================================================== //
// addr:      00699770
// name:      SLogicFrmRotateGetAlignPosition
// signature: DWS-native: function SLogicFrmRotateGetAlignPosition: Boolean
// body_size: 34
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetAlignPosition: Boolean */

bool __stdcall SLogicFrmRotateGetAlignPosition(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x7c) + 0x58);
  }
  return false;
}


// ====================================================================== //
// addr:      00699808
// name:      SLogicFrmRotateGetBlockRadius
// signature: DWS-native: function SLogicFrmRotateGetBlockRadius: Float
// body_size: 46
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetBlockRadius: Float */

float __stdcall SLogicFrmRotateGetBlockRadius(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    fVar2 = *(float *)(*(int *)(iVar1 + 0x7c) + 0x5c);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      006998b8
// name:      SLogicFrmRotateGetDeltaAngle
// signature: DWS-native: function SLogicFrmRotateGetDeltaAngle: Float
// body_size: 46
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetDeltaAngle: Float */

float __stdcall SLogicFrmRotateGetDeltaAngle(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    fVar2 = *(float *)(*(int *)(iVar1 + 0x7c) + 0x70);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00699910
// name:      SLogicFrmRotateGetDirection
// signature: DWS-native: procedure SLogicFrmRotateGetDirection(var dirx: Float; var diry: Float; var dirz: Float)
// body_size: 104
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateGetDirection(var dirx: Float; var diry: Float; var dirz:
   Float) */

void __stdcall SLogicFrmRotateGetDirection(float *dirx,float *diry,float *dirz)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    *dirx = 0.0;
    *diry = 0.0;
    *dirz = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *dirx = *(float *)(*(int *)(iVar1 + 0x7c) + 0x10);
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *diry = *(float *)(*(int *)(iVar1 + 0x7c) + 0x14);
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *dirz = *(float *)(*(int *)(iVar1 + 0x7c) + 0x18);
  }
  return;
}


// ====================================================================== //
// addr:      00699978
// name:      SLogicFrmRotateGetFindFreePosition
// signature: DWS-native: function SLogicFrmRotateGetFindFreePosition: Boolean
// body_size: 34
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetFindFreePosition: Boolean */

bool __stdcall SLogicFrmRotateGetFindFreePosition(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x7c) + 0x74);
  }
  return false;
}


// ====================================================================== //
// addr:      00699b2c
// name:      SLogicFrmRotateGetMaxGroupsAngle
// signature: DWS-native: function SLogicFrmRotateGetMaxGroupsAngle: Float
// body_size: 49
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetMaxGroupsAngle: Float */

float __stdcall SLogicFrmRotateGetMaxGroupsAngle(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    fVar2 = *(float *)(*(int *)(iVar1 + 0x7c) + 0x88);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00699acc
// name:      SLogicFrmRotateGetMaxGroupsDist
// signature: DWS-native: function SLogicFrmRotateGetMaxGroupsDist: Float
// body_size: 49
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetMaxGroupsDist: Float */

float __stdcall SLogicFrmRotateGetMaxGroupsDist(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    fVar2 = *(float *)(*(int *)(iVar1 + 0x7c) + 0x84);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00699a74
// name:      SLogicFrmRotateGetMaxWidth
// signature: DWS-native: function SLogicFrmRotateGetMaxWidth: Float
// body_size: 46
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetMaxWidth: Float */

float __stdcall SLogicFrmRotateGetMaxWidth(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    fVar2 = *(float *)(*(int *)(iVar1 + 0x7c) + 0x3c);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00699708
// name:      SLogicFrmRotateGetPosition
// signature: DWS-native: procedure SLogicFrmRotateGetPosition(var posx: Float; var posy: Float; var posz: Float)
// body_size: 104
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateGetPosition(var posx: Float; var posy: Float; var posz:
   Float) */

void __stdcall SLogicFrmRotateGetPosition(float *posx,float *posy,float *posz)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    *posx = 0.0;
    *posy = 0.0;
    *posz = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *posx = *(float *)(*(int *)(iVar1 + 0x7c) + 0x28);
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *posy = *(float *)(*(int *)(iVar1 + 0x7c) + 0x2c);
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *posz = *(float *)(*(int *)(iVar1 + 0x7c) + 0x30);
  }
  return;
}


// ====================================================================== //
// addr:      006995e8
// name:      SLogicFrmRotateGetReactionRadius
// signature: DWS-native: function SLogicFrmRotateGetReactionRadius: Float
// body_size: 46
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetReactionRadius: Float */

float __stdcall SLogicFrmRotateGetReactionRadius(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    fVar2 = *(float *)(*(int *)(iVar1 + 0x7c) + 0x48);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00699a1c
// name:      SLogicFrmRotateGetRowShift
// signature: DWS-native: function SLogicFrmRotateGetRowShift: Float
// body_size: 46
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetRowShift: Float */

float __stdcall SLogicFrmRotateGetRowShift(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    fVar2 = *(float *)(*(int *)(iVar1 + 0x7c) + 0x7c);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00699860
// name:      SLogicFrmRotateGetSamplingDirRadius
// signature: DWS-native: function SLogicFrmRotateGetSamplingDirRadius: Float
// body_size: 46
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetSamplingDirRadius: Float */

float __stdcall SLogicFrmRotateGetSamplingDirRadius(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    fVar2 = *(float *)(*(int *)(iVar1 + 0x7c) + 0x6c);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      006999c4
// name:      SLogicFrmRotateGetShift
// signature: DWS-native: function SLogicFrmRotateGetShift: Float
// body_size: 46
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetShift: Float */

float __stdcall SLogicFrmRotateGetShift(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    fVar2 = *(float *)(*(int *)(iVar1 + 0x7c) + 0x78);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00699be0
// name:      SLogicFrmRotateGetStaticDir
// signature: DWS-native: function SLogicFrmRotateGetStaticDir: Boolean
// body_size: 37
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetStaticDir: Boolean */

bool __stdcall SLogicFrmRotateGetStaticDir(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x7c) + 0x8d);
  }
  return false;
}


// ====================================================================== //
// addr:      00699640
// name:      SLogicFrmRotateGetStretchRadius
// signature: DWS-native: function SLogicFrmRotateGetStretchRadius: Float
// body_size: 46
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetStretchRadius: Float */

float __stdcall SLogicFrmRotateGetStretchRadius(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    fVar2 = *(float *)(*(int *)(iVar1 + 0x7c) + 0x4c);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      006996e4
// name:      SLogicFrmRotateGetStretchResult
// signature: DWS-native: function SLogicFrmRotateGetStretchResult: Integer
// body_size: 34
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetStretchResult: Integer */

int __stdcall SLogicFrmRotateGetStretchResult(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    return *(int *)(*(int *)(iVar1 + 0x7c) + 0x54);
  }
  return 0;
}


// ====================================================================== //
// addr:      00699c80
// name:      SLogicFrmRotateGetUseLinesFormation
// signature: DWS-native: function SLogicFrmRotateGetUseLinesFormation: Boolean
// body_size: 34
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetUseLinesFormation: Boolean */

bool __stdcall SLogicFrmRotateGetUseLinesFormation(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x7c) + 0x76);
  }
  return false;
}


// ====================================================================== //
// addr:      00699c34
// name:      SLogicFrmRotateGetUsePointFormation
// signature: DWS-native: function SLogicFrmRotateGetUsePointFormation: Boolean
// body_size: 34
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetUsePointFormation: Boolean */

bool __stdcall SLogicFrmRotateGetUsePointFormation(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x7c) + 0x75);
  }
  return false;
}


// ====================================================================== //
// addr:      00699b8c
// name:      SLogicFrmRotateGetUseReflect
// signature: DWS-native: function SLogicFrmRotateGetUseReflect: Boolean
// body_size: 37
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetUseReflect: Boolean */

bool __stdcall SLogicFrmRotateGetUseReflect(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x7c) + 0x8c);
  }
  return false;
}


// ====================================================================== //
// addr:      00699698
// name:      SLogicFrmRotateGetUseStretchRadius
// signature: DWS-native: function SLogicFrmRotateGetUseStretchRadius: Boolean
// body_size: 34
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicFrmRotateGetUseStretchRadius: Boolean */

bool __stdcall SLogicFrmRotateGetUseStretchRadius(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x7c) + 0x50);
  }
  return false;
}


// ====================================================================== //
// addr:      006997e0
// name:      SLogicFrmRotateSetAlignDefDirection
// signature: DWS-native: procedure SLogicFrmRotateSetAlignDefDirection(avalue: Boolean)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetAlignDefDirection(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetAlignDefDirection(bool avalue)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar1 + 0x7c) + 0x59) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00699794
// name:      SLogicFrmRotateSetAlignPosition
// signature: DWS-native: procedure SLogicFrmRotateSetAlignPosition(avalue: Boolean)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetAlignPosition(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetAlignPosition(bool avalue)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar1 + 0x7c) + 0x58) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00699838
// name:      SLogicFrmRotateSetBlockRadius
// signature: DWS-native: procedure SLogicFrmRotateSetBlockRadius(aradius: Float)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetBlockRadius(aradius: Float) */

void __stdcall SLogicFrmRotateSetBlockRadius(float aradius)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(float *)(*(int *)(iVar1 + 0x7c) + 0x5c) = aradius;
  }
  return;
}


// ====================================================================== //
// addr:      006998e8
// name:      SLogicFrmRotateSetDeltaAngle
// signature: DWS-native: procedure SLogicFrmRotateSetDeltaAngle(angle: Float)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetDeltaAngle(angle: Float) */

void __stdcall SLogicFrmRotateSetDeltaAngle(float angle)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(float *)(*(int *)(iVar1 + 0x7c) + 0x70) = angle;
  }
  return;
}


// ====================================================================== //
// addr:      0069999c
// name:      SLogicFrmRotateSetFindFreePosition
// signature: DWS-native: procedure SLogicFrmRotateSetFindFreePosition(avalue: Boolean)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetFindFreePosition(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetFindFreePosition(bool avalue)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar1 + 0x7c) + 0x74) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00699b60
// name:      SLogicFrmRotateSetMaxGroupsAngle
// signature: DWS-native: procedure SLogicFrmRotateSetMaxGroupsAngle(avalue: Float)
// body_size: 43
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetMaxGroupsAngle(avalue: Float) */

void __stdcall SLogicFrmRotateSetMaxGroupsAngle(float avalue)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(float *)(*(int *)(iVar1 + 0x7c) + 0x88) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00699b00
// name:      SLogicFrmRotateSetMaxGroupsDist
// signature: DWS-native: procedure SLogicFrmRotateSetMaxGroupsDist(avalue: Float)
// body_size: 43
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetMaxGroupsDist(avalue: Float) */

void __stdcall SLogicFrmRotateSetMaxGroupsDist(float avalue)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(float *)(*(int *)(iVar1 + 0x7c) + 0x84) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00699aa4
// name:      SLogicFrmRotateSetMaxWidth
// signature: DWS-native: procedure SLogicFrmRotateSetMaxWidth(avalue: Float)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetMaxWidth(avalue: Float) */

void __stdcall SLogicFrmRotateSetMaxWidth(float avalue)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(float *)(*(int *)(iVar1 + 0x7c) + 0x3c) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00699618
// name:      SLogicFrmRotateSetReactionRadius
// signature: DWS-native: procedure SLogicFrmRotateSetReactionRadius(aradius: Float)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetReactionRadius(aradius: Float) */

void __stdcall SLogicFrmRotateSetReactionRadius(float aradius)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(float *)(*(int *)(iVar1 + 0x7c) + 0x48) = aradius;
  }
  return;
}


// ====================================================================== //
// addr:      00699a4c
// name:      SLogicFrmRotateSetRowShift
// signature: DWS-native: procedure SLogicFrmRotateSetRowShift(avalue: Float)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetRowShift(avalue: Float) */

void __stdcall SLogicFrmRotateSetRowShift(float avalue)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(float *)(*(int *)(iVar1 + 0x7c) + 0x7c) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00699890
// name:      SLogicFrmRotateSetSamplingDirRadius
// signature: DWS-native: procedure SLogicFrmRotateSetSamplingDirRadius(aradius: Float)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetSamplingDirRadius(aradius: Float) */

void __stdcall SLogicFrmRotateSetSamplingDirRadius(float aradius)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(float *)(*(int *)(iVar1 + 0x7c) + 0x6c) = aradius;
  }
  return;
}


// ====================================================================== //
// addr:      006999f4
// name:      SLogicFrmRotateSetShift
// signature: DWS-native: procedure SLogicFrmRotateSetShift(avalue: Float)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetShift(avalue: Float) */

void __stdcall SLogicFrmRotateSetShift(float avalue)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(float *)(*(int *)(iVar1 + 0x7c) + 0x78) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00699c08
// name:      SLogicFrmRotateSetStaticDir
// signature: DWS-native: procedure SLogicFrmRotateSetStaticDir(avalue: Boolean)
// body_size: 43
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetStaticDir(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetStaticDir(bool avalue)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar1 + 0x7c) + 0x8d) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00699670
// name:      SLogicFrmRotateSetStretchRadius
// signature: DWS-native: procedure SLogicFrmRotateSetStretchRadius(aradius: Float)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetStretchRadius(aradius: Float) */

void __stdcall SLogicFrmRotateSetStretchRadius(float aradius)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(float *)(*(int *)(iVar1 + 0x7c) + 0x4c) = aradius;
  }
  return;
}


// ====================================================================== //
// addr:      00699ca4
// name:      SLogicFrmRotateSetUseLinesFormation
// signature: DWS-native: procedure SLogicFrmRotateSetUseLinesFormation(avalue: Boolean)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetUseLinesFormation(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetUseLinesFormation(bool avalue)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar1 + 0x7c) + 0x76) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00699c58
// name:      SLogicFrmRotateSetUsePointFormation
// signature: DWS-native: procedure SLogicFrmRotateSetUsePointFormation(avalue: Boolean)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetUsePointFormation(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetUsePointFormation(bool avalue)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar1 + 0x7c) + 0x75) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00699bb4
// name:      SLogicFrmRotateSetUseReflect
// signature: DWS-native: procedure SLogicFrmRotateSetUseReflect(avalue: Boolean)
// body_size: 43
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetUseReflect(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetUseReflect(bool avalue)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar1 + 0x7c) + 0x8c) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      006996bc
// name:      SLogicFrmRotateSetUseStretchRadius
// signature: DWS-native: procedure SLogicFrmRotateSetUseStretchRadius(avalue: Boolean)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicFrmRotateSetUseStretchRadius(avalue: Boolean) */

void __stdcall SLogicFrmRotateSetUseStretchRadius(bool avalue)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar1 + 0x7c) + 0x50) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00699560
// name:      SLogicGetTrackPointByIndex
// signature: DWS-native: procedure SLogicGetTrackPointByIndex(const ind: Integer; var posx, posy: Float)
// body_size: 135
// callers (0): (none)
// callees (4): FUN_004a6b30, FUN_004a9d98, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SLogicGetTrackPointByIndex(const ind: Integer; var posx, posy: Float) */

void __stdcall SLogicGetTrackPointByIndex(int ind,float *posx,float posy)

{
  char cVar1;
  int iVar2;
  int iVar3;
  float local_10 [2];
  undefined4 local_8;
  
  GetDMScriptRoot();
  iVar2 = GetPlayersCollection();
  if (iVar2 != 0) {
    GetDMScriptRoot();
    GetPlayersCollection();
    iVar2 = GetDMScriptRoot();
    iVar2 = *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x24) + 8) +
            -1;
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar3 = GetDMScriptRoot();
      FUN_004a9d98(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 0x24),ind
                   ,local_10,iVar2);
      *posx = local_10[0];
      *(undefined4 *)posy = local_8;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00699538
// name:      SLogicGetTrackPointsCount
// signature: DWS-native: function SLogicGetTrackPointsCount: Integer
// body_size: 39
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function SLogicGetTrackPointsCount: Integer */

int __stdcall SLogicGetTrackPointsCount(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x24) + 8);
  }
  return -1;
}


