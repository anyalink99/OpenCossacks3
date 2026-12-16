// =============================================================== //
// Bucket: player/s
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   ProcessPlayerSLogicFrmAntiCover                              @ 00695f38  body=59, c=0/3
//   ProcessPlayerSLogicFrmClassicAttack                          @ 006955f0  body=245, c=0/6
//   ProcessPlayerSLogicFrmClassicDefence                         @ 006954f8  body=245, c=0/6
//   ProcessPlayerSLogicFrmDeepAttack                             @ 006957e0  body=245, c=0/6
//   ProcessPlayerSLogicFrmDeepDefence                            @ 006956e8  body=245, c=0/6
//   ProcessPlayerSLogicFrmLeftFlankAttack                        @ 00695bc0  body=245, c=0/6
//   ProcessPlayerSLogicFrmLeftFlankDefence                       @ 00695ac8  body=245, c=0/6
//   ProcessPlayerSLogicFrmLine                                   @ 00695cb8  body=245, c=0/6
//   ProcessPlayerSLogicFrmPoint                                  @ 00695db0  body=245, c=0/6
//   ProcessPlayerSLogicFrmPointDot                               @ 00695ea8  body=141, c=0/6
//   ProcessPlayerSLogicFrmRightFlankAttack                       @ 006959d0  body=245, c=0/6
//   ProcessPlayerSLogicFrmRightFlankDefence                      @ 006958d8  body=245, c=0/6
//   ProcessPlayerSLogicFrmRotate                                 @ 0069603c  body=129, c=0/5
//
// =============================================================== //

// --- ProcessPlayerSLogicFrmAntiCover  @00695f38  body=59  c=0/3 ---
//   callees: GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle


/* DWS-native: function ProcessPlayerSLogicFrmAntiCover(plhandle: Integer): Boolean */

bool __stdcall ProcessPlayerSLogicFrmAntiCover(int plhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  TGameSubManager *submanager;
  undefined *puVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 == (TPlayer *)0x0) {
    uVar1 = 0;
  }
  else {
    submanager = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(submanager);
    (**(code **)(**(int **)(puVar3 + 0x6c) + 4))
              (*(int **)(puVar3 + 0x6c),*(undefined4 *)&pTVar2->field_0x48);
    uVar1 = *(undefined1 *)(*(int *)&pTVar2->field_0x48 + 8);
  }
  return (bool)uVar1;
}


// --- ProcessPlayerSLogicFrmClassicAttack  @006955f0  body=245  c=0/6 ---
//   callees: FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Vector_Init3Reversed


/* DWS-native: function ProcessPlayerSLogicFrmClassicAttack(plhandle: Integer; posx: Float; posy:
   Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmClassicAttack
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  int iVar1;
  undefined1 uVar2;
  DMScriptRoot *root;
  TPlayer *pTVar3;
  TGameSubManager *pTVar4;
  undefined *puVar5;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar3 == (TPlayer *)0x0) {
    uVar2 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)&pTVar3->field_0x48);
    FUN_0079b24c(*(undefined4 *)&pTVar3->field_0x48);
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x50);
    *(undefined4 *)(iVar1 + 0x28) = local_10;
    *(undefined4 *)(iVar1 + 0x2c) = local_c;
    *(undefined4 *)(iVar1 + 0x30) = local_8;
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x50);
    *(undefined4 *)(iVar1 + 0x10) = local_10;
    *(undefined4 *)(iVar1 + 0x14) = local_c;
    *(undefined4 *)(iVar1 + 0x18) = local_8;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    uVar2 = *(undefined1 *)(*(int *)(puVar5 + 0x50) + 0x1c);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(bool *)(*(int *)(puVar5 + 0x50) + 0x1c) = usedirection;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    (**(code **)(**(int **)(puVar5 + 0x50) + 4))
              (*(int **)(puVar5 + 0x50),*(undefined4 *)&pTVar3->field_0x48);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(undefined1 *)(*(int *)(puVar5 + 0x50) + 0x1c) = uVar2;
    uVar2 = *(undefined1 *)(*(int *)&pTVar3->field_0x48 + 8);
  }
  return (bool)uVar2;
}


// --- ProcessPlayerSLogicFrmClassicDefence  @006954f8  body=245  c=0/6 ---
//   callees: FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Vector_Init3Reversed


/* DWS-native: function ProcessPlayerSLogicFrmClassicDefence(plhandle: Integer; posx: Float; posy:
   Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmClassicDefence
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  int iVar1;
  undefined1 uVar2;
  DMScriptRoot *root;
  TPlayer *pTVar3;
  TGameSubManager *pTVar4;
  undefined *puVar5;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar3 == (TPlayer *)0x0) {
    uVar2 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)&pTVar3->field_0x48);
    FUN_0079b24c(*(undefined4 *)&pTVar3->field_0x48);
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x4c);
    *(undefined4 *)(iVar1 + 0x28) = local_10;
    *(undefined4 *)(iVar1 + 0x2c) = local_c;
    *(undefined4 *)(iVar1 + 0x30) = local_8;
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x4c);
    *(undefined4 *)(iVar1 + 0x10) = local_10;
    *(undefined4 *)(iVar1 + 0x14) = local_c;
    *(undefined4 *)(iVar1 + 0x18) = local_8;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    uVar2 = *(undefined1 *)(*(int *)(puVar5 + 0x4c) + 0x1c);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(bool *)(*(int *)(puVar5 + 0x4c) + 0x1c) = usedirection;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    (**(code **)(**(int **)(puVar5 + 0x4c) + 4))
              (*(int **)(puVar5 + 0x4c),*(undefined4 *)&pTVar3->field_0x48);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(undefined1 *)(*(int *)(puVar5 + 0x4c) + 0x1c) = uVar2;
    uVar2 = *(undefined1 *)(*(int *)&pTVar3->field_0x48 + 8);
  }
  return (bool)uVar2;
}


// --- ProcessPlayerSLogicFrmDeepAttack  @006957e0  body=245  c=0/6 ---
//   callees: FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Vector_Init3Reversed


/* DWS-native: function ProcessPlayerSLogicFrmDeepAttack(plhandle: Integer; posx: Float; posy:
   Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmDeepAttack
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  int iVar1;
  undefined1 uVar2;
  DMScriptRoot *root;
  TPlayer *pTVar3;
  TGameSubManager *pTVar4;
  undefined *puVar5;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar3 == (TPlayer *)0x0) {
    uVar2 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)&pTVar3->field_0x48);
    FUN_0079b24c(*(undefined4 *)&pTVar3->field_0x48);
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x58);
    *(undefined4 *)(iVar1 + 0x28) = local_10;
    *(undefined4 *)(iVar1 + 0x2c) = local_c;
    *(undefined4 *)(iVar1 + 0x30) = local_8;
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x58);
    *(undefined4 *)(iVar1 + 0x10) = local_10;
    *(undefined4 *)(iVar1 + 0x14) = local_c;
    *(undefined4 *)(iVar1 + 0x18) = local_8;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    uVar2 = *(undefined1 *)(*(int *)(puVar5 + 0x58) + 0x1c);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(bool *)(*(int *)(puVar5 + 0x58) + 0x1c) = usedirection;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    (**(code **)(**(int **)(puVar5 + 0x58) + 4))
              (*(int **)(puVar5 + 0x58),*(undefined4 *)&pTVar3->field_0x48);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(undefined1 *)(*(int *)(puVar5 + 0x58) + 0x1c) = uVar2;
    uVar2 = *(undefined1 *)(*(int *)&pTVar3->field_0x48 + 8);
  }
  return (bool)uVar2;
}


// --- ProcessPlayerSLogicFrmDeepDefence  @006956e8  body=245  c=0/6 ---
//   callees: FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Vector_Init3Reversed


/* DWS-native: function ProcessPlayerSLogicFrmDeepDefence(plhandle: Integer; posx: Float; posy:
   Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmDeepDefence
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  int iVar1;
  undefined1 uVar2;
  DMScriptRoot *root;
  TPlayer *pTVar3;
  TGameSubManager *pTVar4;
  undefined *puVar5;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar3 == (TPlayer *)0x0) {
    uVar2 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)&pTVar3->field_0x48);
    FUN_0079b24c(*(undefined4 *)&pTVar3->field_0x48);
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x54);
    *(undefined4 *)(iVar1 + 0x28) = local_10;
    *(undefined4 *)(iVar1 + 0x2c) = local_c;
    *(undefined4 *)(iVar1 + 0x30) = local_8;
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x54);
    *(undefined4 *)(iVar1 + 0x10) = local_10;
    *(undefined4 *)(iVar1 + 0x14) = local_c;
    *(undefined4 *)(iVar1 + 0x18) = local_8;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    uVar2 = *(undefined1 *)(*(int *)(puVar5 + 0x54) + 0x1c);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(bool *)(*(int *)(puVar5 + 0x54) + 0x1c) = usedirection;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    (**(code **)(**(int **)(puVar5 + 0x54) + 4))
              (*(int **)(puVar5 + 0x54),*(undefined4 *)&pTVar3->field_0x48);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(undefined1 *)(*(int *)(puVar5 + 0x54) + 0x1c) = uVar2;
    uVar2 = *(undefined1 *)(*(int *)&pTVar3->field_0x48 + 8);
  }
  return (bool)uVar2;
}


// --- ProcessPlayerSLogicFrmLeftFlankAttack  @00695bc0  body=245  c=0/6 ---
//   callees: FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Vector_Init3Reversed


/* DWS-native: function ProcessPlayerSLogicFrmLeftFlankAttack(plhandle: Integer; posx: Float; posy:
   Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmLeftFlankAttack
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  int iVar1;
  undefined1 uVar2;
  DMScriptRoot *root;
  TPlayer *pTVar3;
  TGameSubManager *pTVar4;
  undefined *puVar5;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar3 == (TPlayer *)0x0) {
    uVar2 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)&pTVar3->field_0x48);
    FUN_0079b24c(*(undefined4 *)&pTVar3->field_0x48);
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x68);
    *(undefined4 *)(iVar1 + 0x28) = local_10;
    *(undefined4 *)(iVar1 + 0x2c) = local_c;
    *(undefined4 *)(iVar1 + 0x30) = local_8;
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x68);
    *(undefined4 *)(iVar1 + 0x10) = local_10;
    *(undefined4 *)(iVar1 + 0x14) = local_c;
    *(undefined4 *)(iVar1 + 0x18) = local_8;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    uVar2 = *(undefined1 *)(*(int *)(puVar5 + 0x68) + 0x1c);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(bool *)(*(int *)(puVar5 + 0x68) + 0x1c) = usedirection;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    (**(code **)(**(int **)(puVar5 + 0x68) + 4))
              (*(int **)(puVar5 + 0x68),*(undefined4 *)&pTVar3->field_0x48);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(undefined1 *)(*(int *)(puVar5 + 0x68) + 0x1c) = uVar2;
    uVar2 = *(undefined1 *)(*(int *)&pTVar3->field_0x48 + 8);
  }
  return (bool)uVar2;
}


// --- ProcessPlayerSLogicFrmLeftFlankDefence  @00695ac8  body=245  c=0/6 ---
//   callees: FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Vector_Init3Reversed


/* DWS-native: function ProcessPlayerSLogicFrmLeftFlankDefence(plhandle: Integer; posx: Float; posy:
   Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmLeftFlankDefence
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  int iVar1;
  undefined1 uVar2;
  DMScriptRoot *root;
  TPlayer *pTVar3;
  TGameSubManager *pTVar4;
  undefined *puVar5;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar3 == (TPlayer *)0x0) {
    uVar2 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)&pTVar3->field_0x48);
    FUN_0079b24c(*(undefined4 *)&pTVar3->field_0x48);
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 100);
    *(undefined4 *)(iVar1 + 0x28) = local_10;
    *(undefined4 *)(iVar1 + 0x2c) = local_c;
    *(undefined4 *)(iVar1 + 0x30) = local_8;
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 100);
    *(undefined4 *)(iVar1 + 0x10) = local_10;
    *(undefined4 *)(iVar1 + 0x14) = local_c;
    *(undefined4 *)(iVar1 + 0x18) = local_8;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    uVar2 = *(undefined1 *)(*(int *)(puVar5 + 100) + 0x1c);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(bool *)(*(int *)(puVar5 + 100) + 0x1c) = usedirection;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    (**(code **)(**(int **)(puVar5 + 100) + 4))
              (*(int **)(puVar5 + 100),*(undefined4 *)&pTVar3->field_0x48);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(undefined1 *)(*(int *)(puVar5 + 100) + 0x1c) = uVar2;
    uVar2 = *(undefined1 *)(*(int *)&pTVar3->field_0x48 + 8);
  }
  return (bool)uVar2;
}


// --- ProcessPlayerSLogicFrmLine  @00695cb8  body=245  c=0/6 ---
//   callees: FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Vector_Init3Reversed


/* DWS-native: function ProcessPlayerSLogicFrmLine(plhandle: Integer; posx: Float; posy: Float;
   usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmLine
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  int iVar1;
  undefined1 uVar2;
  DMScriptRoot *root;
  TPlayer *pTVar3;
  TGameSubManager *pTVar4;
  undefined *puVar5;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar3 == (TPlayer *)0x0) {
    uVar2 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)&pTVar3->field_0x48);
    FUN_0079b24c(*(undefined4 *)&pTVar3->field_0x48);
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x70);
    *(undefined4 *)(iVar1 + 0x28) = local_10;
    *(undefined4 *)(iVar1 + 0x2c) = local_c;
    *(undefined4 *)(iVar1 + 0x30) = local_8;
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x70);
    *(undefined4 *)(iVar1 + 0x10) = local_10;
    *(undefined4 *)(iVar1 + 0x14) = local_c;
    *(undefined4 *)(iVar1 + 0x18) = local_8;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    uVar2 = *(undefined1 *)(*(int *)(puVar5 + 0x70) + 0x1c);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(bool *)(*(int *)(puVar5 + 0x70) + 0x1c) = usedirection;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    (**(code **)(**(int **)(puVar5 + 0x70) + 4))
              (*(int **)(puVar5 + 0x70),*(undefined4 *)&pTVar3->field_0x48);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(undefined1 *)(*(int *)(puVar5 + 0x70) + 0x1c) = uVar2;
    uVar2 = *(undefined1 *)(*(int *)&pTVar3->field_0x48 + 8);
  }
  return (bool)uVar2;
}


// --- ProcessPlayerSLogicFrmPoint  @00695db0  body=245  c=0/6 ---
//   callees: FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Vector_Init3Reversed


/* DWS-native: function ProcessPlayerSLogicFrmPoint(plhandle: Integer; posx: Float; posy: Float;
   usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmPoint
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  int iVar1;
  undefined1 uVar2;
  DMScriptRoot *root;
  TPlayer *pTVar3;
  TGameSubManager *pTVar4;
  undefined *puVar5;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar3 == (TPlayer *)0x0) {
    uVar2 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)&pTVar3->field_0x48);
    FUN_0079b24c(*(undefined4 *)&pTVar3->field_0x48);
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x74);
    *(undefined4 *)(iVar1 + 0x28) = local_10;
    *(undefined4 *)(iVar1 + 0x2c) = local_c;
    *(undefined4 *)(iVar1 + 0x30) = local_8;
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x74);
    *(undefined4 *)(iVar1 + 0x10) = local_10;
    *(undefined4 *)(iVar1 + 0x14) = local_c;
    *(undefined4 *)(iVar1 + 0x18) = local_8;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    uVar2 = *(undefined1 *)(*(int *)(puVar5 + 0x74) + 0x1c);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(bool *)(*(int *)(puVar5 + 0x74) + 0x1c) = usedirection;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    (**(code **)(**(int **)(puVar5 + 0x74) + 4))
              (*(int **)(puVar5 + 0x74),*(undefined4 *)&pTVar3->field_0x48);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(undefined1 *)(*(int *)(puVar5 + 0x74) + 0x1c) = uVar2;
    uVar2 = *(undefined1 *)(*(int *)&pTVar3->field_0x48 + 8);
  }
  return (bool)uVar2;
}


// --- ProcessPlayerSLogicFrmPointDot  @00695ea8  body=141  c=0/6 ---
//   callees: FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Vector_Init3Reversed


/* DWS-native: function ProcessPlayerSLogicFrmPointDot(plhandle: Integer; posx: Float; posy: Float):
   Boolean */

bool __stdcall ProcessPlayerSLogicFrmPointDot(int plhandle,float posx,float posy)

{
  int iVar1;
  undefined1 uVar2;
  DMScriptRoot *root;
  TPlayer *pTVar3;
  TGameSubManager *pTVar4;
  undefined *puVar5;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar3 == (TPlayer *)0x0) {
    uVar2 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)&pTVar3->field_0x48);
    FUN_0079b24c(*(undefined4 *)&pTVar3->field_0x48);
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x78);
    *(undefined4 *)(iVar1 + 0x28) = local_10;
    *(undefined4 *)(iVar1 + 0x2c) = local_c;
    *(undefined4 *)(iVar1 + 0x30) = local_8;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    (**(code **)(**(int **)(puVar5 + 0x78) + 4))
              (*(int **)(puVar5 + 0x78),*(undefined4 *)&pTVar3->field_0x48);
    uVar2 = *(undefined1 *)(*(int *)&pTVar3->field_0x48 + 8);
  }
  return (bool)uVar2;
}


// --- ProcessPlayerSLogicFrmRightFlankAttack  @006959d0  body=245  c=0/6 ---
//   callees: FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Vector_Init3Reversed


/* DWS-native: function ProcessPlayerSLogicFrmRightFlankAttack(plhandle: Integer; posx: Float; posy:
   Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmRightFlankAttack
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  int iVar1;
  undefined1 uVar2;
  DMScriptRoot *root;
  TPlayer *pTVar3;
  TGameSubManager *pTVar4;
  undefined *puVar5;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar3 == (TPlayer *)0x0) {
    uVar2 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)&pTVar3->field_0x48);
    FUN_0079b24c(*(undefined4 *)&pTVar3->field_0x48);
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x60);
    *(undefined4 *)(iVar1 + 0x28) = local_10;
    *(undefined4 *)(iVar1 + 0x2c) = local_c;
    *(undefined4 *)(iVar1 + 0x30) = local_8;
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x60);
    *(undefined4 *)(iVar1 + 0x10) = local_10;
    *(undefined4 *)(iVar1 + 0x14) = local_c;
    *(undefined4 *)(iVar1 + 0x18) = local_8;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    uVar2 = *(undefined1 *)(*(int *)(puVar5 + 0x60) + 0x1c);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(bool *)(*(int *)(puVar5 + 0x60) + 0x1c) = usedirection;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    (**(code **)(**(int **)(puVar5 + 0x60) + 4))
              (*(int **)(puVar5 + 0x60),*(undefined4 *)&pTVar3->field_0x48);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(undefined1 *)(*(int *)(puVar5 + 0x60) + 0x1c) = uVar2;
    uVar2 = *(undefined1 *)(*(int *)&pTVar3->field_0x48 + 8);
  }
  return (bool)uVar2;
}


// --- ProcessPlayerSLogicFrmRightFlankDefence  @006958d8  body=245  c=0/6 ---
//   callees: FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Vector_Init3Reversed


/* DWS-native: function ProcessPlayerSLogicFrmRightFlankDefence(plhandle: Integer; posx: Float;
   posy: Float; usedirection: Boolean; dirx: Float; diry: Float): Boolean */

bool __stdcall
ProcessPlayerSLogicFrmRightFlankDefence
          (int plhandle,float posx,float posy,bool usedirection,float dirx,float diry)

{
  int iVar1;
  undefined1 uVar2;
  DMScriptRoot *root;
  TPlayer *pTVar3;
  TGameSubManager *pTVar4;
  undefined *puVar5;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar3 == (TPlayer *)0x0) {
    uVar2 = 0;
  }
  else {
    FUN_0079b1e0(*(undefined4 *)&pTVar3->field_0x48);
    FUN_0079b24c(*(undefined4 *)&pTVar3->field_0x48);
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x5c);
    *(undefined4 *)(iVar1 + 0x28) = local_10;
    *(undefined4 *)(iVar1 + 0x2c) = local_c;
    *(undefined4 *)(iVar1 + 0x30) = local_8;
    _Vector_Init3Reversed(&local_10);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    iVar1 = *(int *)(puVar5 + 0x5c);
    *(undefined4 *)(iVar1 + 0x10) = local_10;
    *(undefined4 *)(iVar1 + 0x14) = local_c;
    *(undefined4 *)(iVar1 + 0x18) = local_8;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    uVar2 = *(undefined1 *)(*(int *)(puVar5 + 0x5c) + 0x1c);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(bool *)(*(int *)(puVar5 + 0x5c) + 0x1c) = usedirection;
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    (**(code **)(**(int **)(puVar5 + 0x5c) + 4))
              (*(int **)(puVar5 + 0x5c),*(undefined4 *)&pTVar3->field_0x48);
    pTVar4 = (TGameSubManager *)GetDMScriptRoot();
    puVar5 = GetPlayersCollection(pTVar4);
    *(undefined1 *)(*(int *)(puVar5 + 0x5c) + 0x1c) = uVar2;
    uVar2 = *(undefined1 *)(*(int *)&pTVar3->field_0x48 + 8);
  }
  return (bool)uVar2;
}


// --- ProcessPlayerSLogicFrmRotate  @0069603c  body=129  c=0/5 ---
//   callees: FUN_007a1bb0, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Vector_Init3Reversed


/* DWS-native: procedure ProcessPlayerSLogicFrmRotate(plhandle: Integer; posx: Float; posy: Float;
   dirx: Float; diry: Float; changepos: Boolean) */

void __stdcall
ProcessPlayerSLogicFrmRotate
          (int plhandle,float posx,float posy,float dirx,float diry,bool changepos)

{
  int iVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  TGameSubManager *submanager;
  undefined *puVar3;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    submanager = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(submanager);
    iVar1 = *(int *)(puVar3 + 0x7c);
    _Vector_Init3Reversed(&local_10);
    *(undefined4 *)(iVar1 + 0x28) = local_10;
    *(undefined4 *)(iVar1 + 0x2c) = local_c;
    *(undefined4 *)(iVar1 + 0x30) = local_8;
    _Vector_Init3Reversed(&local_10);
    *(undefined4 *)(iVar1 + 0x10) = local_10;
    *(undefined4 *)(iVar1 + 0x14) = local_c;
    *(undefined4 *)(iVar1 + 0x18) = local_8;
    FUN_007a1bb0(iVar1,*(undefined4 *)&pTVar2->field_0x48,changepos);
  }
  return;
}


