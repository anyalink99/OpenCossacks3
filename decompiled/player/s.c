// =============================================================== //
// Bucket: player/s
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   ProcessPlayerSLogicFrmAntiCover                              @ 00695f38  body=59, callers=0
//   ProcessPlayerSLogicFrmClassicAttack                          @ 006955f0  body=245, callers=0
//   ProcessPlayerSLogicFrmClassicDefence                         @ 006954f8  body=245, callers=0
//   ProcessPlayerSLogicFrmDeepAttack                             @ 006957e0  body=245, callers=0
//   ProcessPlayerSLogicFrmDeepDefence                            @ 006956e8  body=245, callers=0
//   ProcessPlayerSLogicFrmLeftFlankAttack                        @ 00695bc0  body=245, callers=0
//   ProcessPlayerSLogicFrmLeftFlankDefence                       @ 00695ac8  body=245, callers=0
//   ProcessPlayerSLogicFrmLine                                   @ 00695cb8  body=245, callers=0
//   ProcessPlayerSLogicFrmPoint                                  @ 00695db0  body=245, callers=0
//   ProcessPlayerSLogicFrmPointDot                               @ 00695ea8  body=141, callers=0
//   ProcessPlayerSLogicFrmRightFlankAttack                       @ 006959d0  body=245, callers=0
//   ProcessPlayerSLogicFrmRightFlankDefence                      @ 006958d8  body=245, callers=0
//   ProcessPlayerSLogicFrmRotate                                 @ 0069603c  body=129, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00695f38
// name:      ProcessPlayerSLogicFrmAntiCover
// signature: DWS-native: function ProcessPlayerSLogicFrmAntiCover(plhandle: Integer): Boolean
// body_size: 59
// callers (0): (none)
// callees (3): FUN_00706180, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function ProcessPlayerSLogicFrmAntiCover(plhandle: Integer): Boolean */

bool __stdcall ProcessPlayerSLogicFrmAntiCover(int plhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    (**(code **)(**(int **)(iVar4 + 0x6c) + 4))
              (*(int **)(iVar4 + 0x6c),*(undefined4 *)(iVar3 + 0x48));
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 8);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006955f0
// name:      ProcessPlayerSLogicFrmClassicAttack
// signature: DWS-native: function ProcessPlayerSLogicFrmClassicAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean
// body_size: 245
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00706180, FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function ProcessPlayerSLogicFrmClassicAttack(plhandle: Integer; posx: Float; posy:
   Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmClassicAttack
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)(iVar3 + 0x48));
    FUN_0079b24c(*(undefined4 *)(iVar3 + 0x48));
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x50);
    *(undefined4 *)(iVar4 + 0x28) = local_10;
    *(undefined4 *)(iVar4 + 0x2c) = local_c;
    *(undefined4 *)(iVar4 + 0x30) = local_8;
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x50);
    *(undefined4 *)(iVar4 + 0x10) = local_10;
    *(undefined4 *)(iVar4 + 0x14) = local_c;
    *(undefined4 *)(iVar4 + 0x18) = local_8;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    uVar1 = *(undefined1 *)(*(int *)(iVar4 + 0x50) + 0x1c);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar4 + 0x50) + 0x1c) = usedirection;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    (**(code **)(**(int **)(iVar4 + 0x50) + 4))
              (*(int **)(iVar4 + 0x50),*(undefined4 *)(iVar3 + 0x48));
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(undefined1 *)(*(int *)(iVar4 + 0x50) + 0x1c) = uVar1;
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 8);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006954f8
// name:      ProcessPlayerSLogicFrmClassicDefence
// signature: DWS-native: function ProcessPlayerSLogicFrmClassicDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean
// body_size: 245
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00706180, FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function ProcessPlayerSLogicFrmClassicDefence(plhandle: Integer; posx: Float; posy:
   Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmClassicDefence
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)(iVar3 + 0x48));
    FUN_0079b24c(*(undefined4 *)(iVar3 + 0x48));
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x4c);
    *(undefined4 *)(iVar4 + 0x28) = local_10;
    *(undefined4 *)(iVar4 + 0x2c) = local_c;
    *(undefined4 *)(iVar4 + 0x30) = local_8;
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x4c);
    *(undefined4 *)(iVar4 + 0x10) = local_10;
    *(undefined4 *)(iVar4 + 0x14) = local_c;
    *(undefined4 *)(iVar4 + 0x18) = local_8;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    uVar1 = *(undefined1 *)(*(int *)(iVar4 + 0x4c) + 0x1c);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar4 + 0x4c) + 0x1c) = usedirection;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    (**(code **)(**(int **)(iVar4 + 0x4c) + 4))
              (*(int **)(iVar4 + 0x4c),*(undefined4 *)(iVar3 + 0x48));
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(undefined1 *)(*(int *)(iVar4 + 0x4c) + 0x1c) = uVar1;
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 8);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006957e0
// name:      ProcessPlayerSLogicFrmDeepAttack
// signature: DWS-native: function ProcessPlayerSLogicFrmDeepAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean
// body_size: 245
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00706180, FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function ProcessPlayerSLogicFrmDeepAttack(plhandle: Integer; posx: Float; posy:
   Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmDeepAttack
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)(iVar3 + 0x48));
    FUN_0079b24c(*(undefined4 *)(iVar3 + 0x48));
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x58);
    *(undefined4 *)(iVar4 + 0x28) = local_10;
    *(undefined4 *)(iVar4 + 0x2c) = local_c;
    *(undefined4 *)(iVar4 + 0x30) = local_8;
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x58);
    *(undefined4 *)(iVar4 + 0x10) = local_10;
    *(undefined4 *)(iVar4 + 0x14) = local_c;
    *(undefined4 *)(iVar4 + 0x18) = local_8;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    uVar1 = *(undefined1 *)(*(int *)(iVar4 + 0x58) + 0x1c);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar4 + 0x58) + 0x1c) = usedirection;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    (**(code **)(**(int **)(iVar4 + 0x58) + 4))
              (*(int **)(iVar4 + 0x58),*(undefined4 *)(iVar3 + 0x48));
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(undefined1 *)(*(int *)(iVar4 + 0x58) + 0x1c) = uVar1;
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 8);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006956e8
// name:      ProcessPlayerSLogicFrmDeepDefence
// signature: DWS-native: function ProcessPlayerSLogicFrmDeepDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean
// body_size: 245
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00706180, FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function ProcessPlayerSLogicFrmDeepDefence(plhandle: Integer; posx: Float; posy:
   Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmDeepDefence
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)(iVar3 + 0x48));
    FUN_0079b24c(*(undefined4 *)(iVar3 + 0x48));
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x54);
    *(undefined4 *)(iVar4 + 0x28) = local_10;
    *(undefined4 *)(iVar4 + 0x2c) = local_c;
    *(undefined4 *)(iVar4 + 0x30) = local_8;
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x54);
    *(undefined4 *)(iVar4 + 0x10) = local_10;
    *(undefined4 *)(iVar4 + 0x14) = local_c;
    *(undefined4 *)(iVar4 + 0x18) = local_8;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    uVar1 = *(undefined1 *)(*(int *)(iVar4 + 0x54) + 0x1c);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar4 + 0x54) + 0x1c) = usedirection;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    (**(code **)(**(int **)(iVar4 + 0x54) + 4))
              (*(int **)(iVar4 + 0x54),*(undefined4 *)(iVar3 + 0x48));
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(undefined1 *)(*(int *)(iVar4 + 0x54) + 0x1c) = uVar1;
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 8);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00695bc0
// name:      ProcessPlayerSLogicFrmLeftFlankAttack
// signature: DWS-native: function ProcessPlayerSLogicFrmLeftFlankAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean
// body_size: 245
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00706180, FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function ProcessPlayerSLogicFrmLeftFlankAttack(plhandle: Integer; posx: Float; posy:
   Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmLeftFlankAttack
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)(iVar3 + 0x48));
    FUN_0079b24c(*(undefined4 *)(iVar3 + 0x48));
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x68);
    *(undefined4 *)(iVar4 + 0x28) = local_10;
    *(undefined4 *)(iVar4 + 0x2c) = local_c;
    *(undefined4 *)(iVar4 + 0x30) = local_8;
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x68);
    *(undefined4 *)(iVar4 + 0x10) = local_10;
    *(undefined4 *)(iVar4 + 0x14) = local_c;
    *(undefined4 *)(iVar4 + 0x18) = local_8;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    uVar1 = *(undefined1 *)(*(int *)(iVar4 + 0x68) + 0x1c);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar4 + 0x68) + 0x1c) = usedirection;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    (**(code **)(**(int **)(iVar4 + 0x68) + 4))
              (*(int **)(iVar4 + 0x68),*(undefined4 *)(iVar3 + 0x48));
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(undefined1 *)(*(int *)(iVar4 + 0x68) + 0x1c) = uVar1;
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 8);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00695ac8
// name:      ProcessPlayerSLogicFrmLeftFlankDefence
// signature: DWS-native: function ProcessPlayerSLogicFrmLeftFlankDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean
// body_size: 245
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00706180, FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function ProcessPlayerSLogicFrmLeftFlankDefence(plhandle: Integer; posx: Float; posy:
   Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmLeftFlankDefence
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)(iVar3 + 0x48));
    FUN_0079b24c(*(undefined4 *)(iVar3 + 0x48));
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 100);
    *(undefined4 *)(iVar4 + 0x28) = local_10;
    *(undefined4 *)(iVar4 + 0x2c) = local_c;
    *(undefined4 *)(iVar4 + 0x30) = local_8;
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 100);
    *(undefined4 *)(iVar4 + 0x10) = local_10;
    *(undefined4 *)(iVar4 + 0x14) = local_c;
    *(undefined4 *)(iVar4 + 0x18) = local_8;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    uVar1 = *(undefined1 *)(*(int *)(iVar4 + 100) + 0x1c);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar4 + 100) + 0x1c) = usedirection;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    (**(code **)(**(int **)(iVar4 + 100) + 4))(*(int **)(iVar4 + 100),*(undefined4 *)(iVar3 + 0x48))
    ;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(undefined1 *)(*(int *)(iVar4 + 100) + 0x1c) = uVar1;
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 8);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00695cb8
// name:      ProcessPlayerSLogicFrmLine
// signature: DWS-native: function ProcessPlayerSLogicFrmLine(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean
// body_size: 245
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00706180, FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function ProcessPlayerSLogicFrmLine(plhandle: Integer; posx: Float; posy: Float;
   usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmLine
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)(iVar3 + 0x48));
    FUN_0079b24c(*(undefined4 *)(iVar3 + 0x48));
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x70);
    *(undefined4 *)(iVar4 + 0x28) = local_10;
    *(undefined4 *)(iVar4 + 0x2c) = local_c;
    *(undefined4 *)(iVar4 + 0x30) = local_8;
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x70);
    *(undefined4 *)(iVar4 + 0x10) = local_10;
    *(undefined4 *)(iVar4 + 0x14) = local_c;
    *(undefined4 *)(iVar4 + 0x18) = local_8;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    uVar1 = *(undefined1 *)(*(int *)(iVar4 + 0x70) + 0x1c);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar4 + 0x70) + 0x1c) = usedirection;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    (**(code **)(**(int **)(iVar4 + 0x70) + 4))
              (*(int **)(iVar4 + 0x70),*(undefined4 *)(iVar3 + 0x48));
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(undefined1 *)(*(int *)(iVar4 + 0x70) + 0x1c) = uVar1;
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 8);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00695db0
// name:      ProcessPlayerSLogicFrmPoint
// signature: DWS-native: function ProcessPlayerSLogicFrmPoint(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean
// body_size: 245
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00706180, FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function ProcessPlayerSLogicFrmPoint(plhandle: Integer; posx: Float; posy: Float;
   usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmPoint
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)(iVar3 + 0x48));
    FUN_0079b24c(*(undefined4 *)(iVar3 + 0x48));
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x74);
    *(undefined4 *)(iVar4 + 0x28) = local_10;
    *(undefined4 *)(iVar4 + 0x2c) = local_c;
    *(undefined4 *)(iVar4 + 0x30) = local_8;
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x74);
    *(undefined4 *)(iVar4 + 0x10) = local_10;
    *(undefined4 *)(iVar4 + 0x14) = local_c;
    *(undefined4 *)(iVar4 + 0x18) = local_8;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    uVar1 = *(undefined1 *)(*(int *)(iVar4 + 0x74) + 0x1c);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar4 + 0x74) + 0x1c) = usedirection;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    (**(code **)(**(int **)(iVar4 + 0x74) + 4))
              (*(int **)(iVar4 + 0x74),*(undefined4 *)(iVar3 + 0x48));
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(undefined1 *)(*(int *)(iVar4 + 0x74) + 0x1c) = uVar1;
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 8);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00695ea8
// name:      ProcessPlayerSLogicFrmPointDot
// signature: DWS-native: function ProcessPlayerSLogicFrmPointDot(plhandle: Integer; posx: Float; posy: Float): Boolean
// body_size: 141
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00706180, FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function ProcessPlayerSLogicFrmPointDot(plhandle: Integer; posx: Float; posy: Float):
   Boolean */

bool __stdcall ProcessPlayerSLogicFrmPointDot(int plhandle,float posx,float posy)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)(iVar3 + 0x48));
    FUN_0079b24c(*(undefined4 *)(iVar3 + 0x48));
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x78);
    *(undefined4 *)(iVar4 + 0x28) = local_10;
    *(undefined4 *)(iVar4 + 0x2c) = local_c;
    *(undefined4 *)(iVar4 + 0x30) = local_8;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    (**(code **)(**(int **)(iVar4 + 0x78) + 4))
              (*(int **)(iVar4 + 0x78),*(undefined4 *)(iVar3 + 0x48));
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 8);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006959d0
// name:      ProcessPlayerSLogicFrmRightFlankAttack
// signature: DWS-native: function ProcessPlayerSLogicFrmRightFlankAttack(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean
// body_size: 245
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00706180, FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function ProcessPlayerSLogicFrmRightFlankAttack(plhandle: Integer; posx: Float; posy:
   Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmRightFlankAttack
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)(iVar3 + 0x48));
    FUN_0079b24c(*(undefined4 *)(iVar3 + 0x48));
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x60);
    *(undefined4 *)(iVar4 + 0x28) = local_10;
    *(undefined4 *)(iVar4 + 0x2c) = local_c;
    *(undefined4 *)(iVar4 + 0x30) = local_8;
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x60);
    *(undefined4 *)(iVar4 + 0x10) = local_10;
    *(undefined4 *)(iVar4 + 0x14) = local_c;
    *(undefined4 *)(iVar4 + 0x18) = local_8;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    uVar1 = *(undefined1 *)(*(int *)(iVar4 + 0x60) + 0x1c);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar4 + 0x60) + 0x1c) = usedirection;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    (**(code **)(**(int **)(iVar4 + 0x60) + 4))
              (*(int **)(iVar4 + 0x60),*(undefined4 *)(iVar3 + 0x48));
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(undefined1 *)(*(int *)(iVar4 + 0x60) + 0x1c) = uVar1;
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 8);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006958d8
// name:      ProcessPlayerSLogicFrmRightFlankDefence
// signature: DWS-native: function ProcessPlayerSLogicFrmRightFlankDefence(plhandle: Integer; posx: Float; posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean
// body_size: 245
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00706180, FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function ProcessPlayerSLogicFrmRightFlankDefence(plhandle: Integer; posx: Float;
   posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmRightFlankDefence
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)(iVar3 + 0x48));
    FUN_0079b24c(*(undefined4 *)(iVar3 + 0x48));
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x5c);
    *(undefined4 *)(iVar4 + 0x28) = local_10;
    *(undefined4 *)(iVar4 + 0x2c) = local_c;
    *(undefined4 *)(iVar4 + 0x30) = local_8;
    FUN_004a2144(&local_10);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    iVar4 = *(int *)(iVar4 + 0x5c);
    *(undefined4 *)(iVar4 + 0x10) = local_10;
    *(undefined4 *)(iVar4 + 0x14) = local_c;
    *(undefined4 *)(iVar4 + 0x18) = local_8;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    uVar1 = *(undefined1 *)(*(int *)(iVar4 + 0x5c) + 0x1c);
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar4 + 0x5c) + 0x1c) = usedirection;
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    (**(code **)(**(int **)(iVar4 + 0x5c) + 4))
              (*(int **)(iVar4 + 0x5c),*(undefined4 *)(iVar3 + 0x48));
    GetDMScriptRoot();
    iVar4 = GetPlayersCollection();
    *(undefined1 *)(*(int *)(iVar4 + 0x5c) + 0x1c) = uVar1;
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 8);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0069603c
// name:      ProcessPlayerSLogicFrmRotate
// signature: DWS-native: procedure ProcessPlayerSLogicFrmRotate(plhandle: Integer; posx: Float; posy: Float; dirx: Float; diry: Float; changepos: Boolean)
// body_size: 129
// callers (0): (none)
// callees (5): FUN_004a2144, FUN_00706180, FUN_007a1bb0, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure ProcessPlayerSLogicFrmRotate(plhandle: Integer; posx: Float; posy: Float;
   dirx: Float; diry: Float; changepos: Boolean) */

void __stdcall
ProcessPlayerSLogicFrmRotate
          (int plhandle,float posx,float posy,float dirx,float diry,bool changepos)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    GetDMScriptRoot();
    iVar3 = GetPlayersCollection();
    iVar3 = *(int *)(iVar3 + 0x7c);
    FUN_004a2144(&local_10);
    *(undefined4 *)(iVar3 + 0x28) = local_10;
    *(undefined4 *)(iVar3 + 0x2c) = local_c;
    *(undefined4 *)(iVar3 + 0x30) = local_8;
    FUN_004a2144(&local_10);
    *(undefined4 *)(iVar3 + 0x10) = local_10;
    *(undefined4 *)(iVar3 + 0x14) = local_c;
    *(undefined4 *)(iVar3 + 0x18) = local_8;
    FUN_007a1bb0(iVar3,*(undefined4 *)(iVar2 + 0x48),changepos);
  }
  return;
}


