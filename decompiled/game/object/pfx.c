// =============================================================== //
// Bucket: game/object/pfx
// Functions: 48
// =============================================================== //
//
// Table of contents:
//   GameObjectPFXClearByHandle                                   @ 0064b530  body=40, callers=0
//   GameObjectPFXCreateByHandle                                  @ 0064b168  body=59, callers=0
//   GameObjectPFXDeleteByHandle                                  @ 0064b558  body=59, callers=0
//   GameObjectPFXDisabledIfOwnerInvisibleByHandle                @ 0064e424  body=84, callers=0
//   GameObjectPFXDispersionModeByHandle                          @ 0064b480  body=91, callers=0
//   GameObjectPFXEffectScaleByHandle                             @ 0064e4c4  body=88, callers=0
//   GameObjectPFXEnabledByHandle                                 @ 0064b4dc  body=84, callers=0
//   GameObjectPFXExpNumbParticlesByHandle                        @ 00650eb4  body=84, callers=0
//   GameObjectPFXInitialPositionByHandle                         @ 0064b278  body=127, callers=0
//   GameObjectPFXInitialVelocityByHandle                         @ 0064b1a4  body=127, callers=0
//   GameObjectPFXIsCreatedHandle                                 @ 0064e9c4  body=337, callers=0
//   GameObjectPFXMaxExpInitSpeedByHandle                         @ 00650e60  body=84, callers=0
//   GameObjectPFXMinExpInitSpeedByHandle                         @ 00650e0c  body=84, callers=0
//   GameObjectPFXParticleIntervalByHandle                        @ 0064b3cc  body=88, callers=0
//   GameObjectPFXPositionDispersionByHandle                      @ 0064b2f8  body=84, callers=0
//   GameObjectPFXPositionDispersionRangeByHandle                 @ 0064b34c  body=127, callers=0
//   GameObjectPFXProgressModeByHandle                            @ 00650db0  body=91, callers=0
//   GameObjectPFXRotationDispersionByHandle                      @ 0064e51c  body=84, callers=0
//   GameObjectPFXScaleByHandle                                   @ 0064e788  body=277, callers=0
//   GameObjectPFXSetLifeTimeByHandle                             @ 0064ed44  body=84, callers=0
//   GameObjectPFXSleepTimeByHandle                               @ 00650f08  body=84, callers=0
//   GameObjectPFXSrcLibCreateByHandle                            @ 0064e74c  body=59, callers=0
//   GameObjectPFXVelocityDispersionByHandle                      @ 0064b224  body=84, callers=0
//   GameObjectPFXVelocityModeByHandle                            @ 0064b424  body=91, callers=0
//   MyGameObjectPFXClear                                         @ 0064b994  body=35, callers=0
//   MyGameObjectPFXCreate                                        @ 0064b594  body=62, callers=0
//   MyGameObjectPFXDelete                                        @ 0064b9b8  body=62, callers=0
//   MyGameObjectPFXDisabledIfOwnerInvisible                      @ 0064e570  body=89, callers=0
//   MyGameObjectPFXDispersionMode                                @ 0064b8d8  body=96, callers=0
//   MyGameObjectPFXEffectScale                                   @ 0064e5cc  body=93, callers=0
//   MyGameObjectPFXEnabled                                       @ 0064b938  body=89, callers=0
//   MyGameObjectPFXExpNumbParticles                              @ 00651090  body=99, callers=0
//   MyGameObjectPFXInitialPosition                               @ 0064b6b4  body=132, callers=0
//   MyGameObjectPFXInitialVelocity                               @ 0064b5d4  body=132, callers=0
//   MyGameObjectPFXIsCreated                                     @ 0064eb18  body=405, callers=0
//   MyGameObjectPFXMaxExpInitSpeed                               @ 0065102c  body=99, callers=0
//   MyGameObjectPFXMinExpInitSpeed                               @ 00650fc8  body=99, callers=0
//   MyGameObjectPFXParticleInterval                              @ 0064b818  body=93, callers=0
//   MyGameObjectPFXPositionDispersion                            @ 0064b738  body=89, callers=0
//   MyGameObjectPFXPositionDispersionRange                       @ 0064b794  body=132, callers=0
//   MyGameObjectPFXProgressMode                                  @ 00650f5c  body=106, callers=0
//   MyGameObjectPFXRotationDispersion                            @ 0064e62c  body=89, callers=0
//   MyGameObjectPFXScale                                         @ 0064e8a4  body=282, callers=0
//   MyGameObjectPFXSetLifeTime                                   @ 0064ece8  body=89, callers=0
//   MyGameObjectPFXSleepTime                                     @ 006510f4  body=99, callers=0
//   MyGameObjectPFXSrcLibCreate                                  @ 0064e70c  body=62, callers=0
//   MyGameObjectPFXVelocityDispersion                            @ 0064b658  body=89, callers=0
//   MyGameObjectPFXVelocityMode                                  @ 0064b878  body=96, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0064b530
// name:      GameObjectPFXClearByHandle
// signature: DWS-native: procedure GameObjectPFXClearByHandle(gohandle: Integer)
// body_size: 40
// callers (0): (none)
// callees (4): FUN_004c4b00, FUN_004cc430, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXClearByHandle(gohandle: Integer) */

void __stdcall GameObjectPFXClearByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004cc430(iVar2);
    FUN_004c4b00();
  }
  return;
}


// ====================================================================== //
// addr:      0064b168
// name:      GameObjectPFXCreateByHandle
// signature: DWS-native: procedure GameObjectPFXCreateByHandle(gohandle: Integer; const managername: String; const key: String)
// body_size: 59
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXCreateByHandle(gohandle: Integer; const managername: String;
   const key: String) */

void __stdcall GameObjectPFXCreateByHandle(int gohandle,char *managername,char *key)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),iVar2,managername,
                 key);
  }
  return;
}


// ====================================================================== //
// addr:      0064b558
// name:      GameObjectPFXDeleteByHandle
// signature: DWS-native: procedure GameObjectPFXDeleteByHandle(gohandle: Integer; const managername: String; const key: String)
// body_size: 59
// callers (0): (none)
// callees (3): FUN_00706090, FUN_00760b5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXDeleteByHandle(gohandle: Integer; const managername: String;
   const key: String) */

void __stdcall GameObjectPFXDeleteByHandle(int gohandle,char *managername,char *key)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    FUN_00760b5c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),iVar2,managername,
                 key);
  }
  return;
}


// ====================================================================== //
// addr:      0064e424
// name:      GameObjectPFXDisabledIfOwnerInvisibleByHandle
// signature: DWS-native: procedure GameObjectPFXDisabledIfOwnerInvisibleByHandle(gohandle: Integer; const managername: String; const key: String; disabledifownerinvisible: Boolean)
// body_size: 84
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXDisabledIfOwnerInvisibleByHandle(gohandle: Integer; const
   managername: String; const key: String; disabledifownerinvisible: Boolean) */

void __stdcall
GameObjectPFXDisabledIfOwnerInvisibleByHandle
          (int gohandle,char *managername,char *key,bool disabledifownerinvisible)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(bool *)(iVar3 + 0x34) = disabledifownerinvisible;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b480
// name:      GameObjectPFXDispersionModeByHandle
// signature: DWS-native: procedure GameObjectPFXDispersionModeByHandle(gohandle: Integer; const managername: String; const key: String; const dispersionmode: String)
// body_size: 91
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_007609a4, FUN_00888aec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXDispersionModeByHandle(gohandle: Integer; const managername:
   String; const key: String; const dispersionmode: String) */

void __stdcall
GameObjectPFXDispersionModeByHandle(int gohandle,char *managername,char *key,char *dispersionmode)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohandle);
  if (iVar4 != 0) {
    iVar5 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x50) + 0x88),iVar4,
                         managername,key);
    cVar1 = FUN_0040470c(iVar4,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      uVar2 = FUN_00888aec(dispersionmode,0);
      *(undefined1 *)(iVar4 + 0x32) = uVar2;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064e4c4
// name:      GameObjectPFXEffectScaleByHandle
// signature: DWS-native: procedure GameObjectPFXEffectScaleByHandle(gohandle: Integer; const managername: String; const key: String; effectscale: Float)
// body_size: 88
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_007609a4, FUN_00889384, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXEffectScaleByHandle(gohandle: Integer; const managername:
   String; const key: String; effectscale: Float) */

void __stdcall
GameObjectPFXEffectScaleByHandle(int gohandle,char *managername,char *key,float effectscale)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    uVar2 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(uVar2,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      FUN_00889384(uVar2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b4dc
// name:      GameObjectPFXEnabledByHandle
// signature: DWS-native: procedure GameObjectPFXEnabledByHandle(gohandle: Integer; const managername: String; const key: String; enabled: Boolean)
// body_size: 84
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXEnabledByHandle(gohandle: Integer; const managername: String;
   const key: String; enabled: Boolean) */

void __stdcall GameObjectPFXEnabledByHandle(int gohandle,char *managername,char *key,bool enabled)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(bool *)(iVar3 + 0x33) = enabled;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00650eb4
// name:      GameObjectPFXExpNumbParticlesByHandle
// signature: DWS-native: procedure GameObjectPFXExpNumbParticlesByHandle(gohandle: Integer; const managername: String; const key: String; const expnumbparticles: Integer)
// body_size: 84
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXExpNumbParticlesByHandle(gohandle: Integer; const managername:
   String; const key: String; const expnumbparticles: Integer) */

void __stdcall
GameObjectPFXExpNumbParticlesByHandle(int gohandle,char *managername,char *key,int expnumbparticles)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(int *)(iVar3 + 0x54) = expnumbparticles;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b278
// name:      GameObjectPFXInitialPositionByHandle
// signature: DWS-native: procedure GameObjectPFXInitialPositionByHandle(gohandle: Integer; const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float)
// body_size: 127
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_007609a4, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXInitialPositionByHandle(gohandle: Integer; const managername:
   String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz:
   Float) */

void __stdcall
GameObjectPFXInitialPositionByHandle
          (int gohandle,char *managername,char *key,float initialpositionx,float initialpositiony,
          float initialpositionz)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x1c),0);
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x1c),1);
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x1c),2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b1a4
// name:      GameObjectPFXInitialVelocityByHandle
// signature: DWS-native: procedure GameObjectPFXInitialVelocityByHandle(gohandle: Integer; const managername: String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float)
// body_size: 127
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_007609a4, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXInitialVelocityByHandle(gohandle: Integer; const managername:
   String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz:
   Float) */

void __stdcall
GameObjectPFXInitialVelocityByHandle
          (int gohandle,char *managername,char *key,float initialvelocityx,float initialvelocityy,
          float initialvelocityz)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x18),0);
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x18),1);
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x18),2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064e9c4
// name:      GameObjectPFXIsCreatedHandle
// signature: DWS-native: function GameObjectPFXIsCreatedHandle(gohandle: Integer; const managername: String; const key: String): Boolean
// body_size: 337
// callers (0): (none)
// callees (13): FUN_00706090, FUN_0075f3c0, FUN_0076046c, FUN_007f8710, FUN_007fe3a8, FUN_0080184c, FUN_00805484, FUN_00879928, ... +5 more
// ====================================================================== //


/* DWS-native: function GameObjectPFXIsCreatedHandle(gohandle: Integer; const managername: String;
   const key: String): Boolean */

bool __stdcall GameObjectPFXIsCreatedHandle(int gohandle,char *managername,char *key)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  bool bVar5;
  
  bVar5 = false;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),managername
                        );
    if (iVar4 != 0) {
      cVar1 = FUN_0075f3c0(iVar4);
      if (cVar1 == '\x01') {
        iVar3 = FUN_00888a38(iVar3,key);
        bVar5 = iVar3 != 0;
      }
      else {
        cVar1 = FUN_0075f3c0(iVar4);
        if (cVar1 == '\x02') {
          iVar3 = FUN_00885498(iVar3,key);
          bVar5 = iVar3 != 0;
        }
        else {
          cVar1 = FUN_0075f3c0(iVar4);
          if (cVar1 == '\x03') {
            iVar3 = FUN_008819ac(iVar3,key);
            bVar5 = iVar3 != 0;
          }
          else {
            cVar1 = FUN_0075f3c0(iVar4);
            if (cVar1 == '\x04') {
              iVar3 = FUN_008813ac(iVar3,key);
              bVar5 = iVar3 != 0;
            }
            else {
              cVar1 = FUN_0075f3c0(iVar4);
              if (cVar1 == '\x05') {
                iVar3 = FUN_00879928(iVar3,key);
                bVar5 = iVar3 != 0;
              }
              else {
                cVar1 = FUN_0075f3c0(iVar4);
                if (cVar1 == '\x06') {
                  iVar3 = FUN_00805484(iVar3,key);
                  bVar5 = iVar3 != 0;
                }
                else {
                  cVar1 = FUN_0075f3c0(iVar4);
                  if (cVar1 == '\a') {
                    iVar3 = FUN_0080184c(iVar3,key);
                    bVar5 = iVar3 != 0;
                  }
                  else {
                    cVar1 = FUN_0075f3c0(iVar4);
                    if (cVar1 == '\b') {
                      iVar3 = FUN_007fe3a8(iVar3,key);
                      bVar5 = iVar3 != 0;
                    }
                    else {
                      cVar1 = FUN_0075f3c0(iVar4);
                      if (cVar1 == '\t') {
                        iVar3 = FUN_007f8710(iVar3,key);
                        bVar5 = iVar3 != 0;
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  return bVar5;
}


// ====================================================================== //
// addr:      00650e60
// name:      GameObjectPFXMaxExpInitSpeedByHandle
// signature: DWS-native: procedure GameObjectPFXMaxExpInitSpeedByHandle(gohandle: Integer; const managername: String; const key: String; const maxexpinitspeed: Float)
// body_size: 84
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXMaxExpInitSpeedByHandle(gohandle: Integer; const managername:
   String; const key: String; const maxexpinitspeed: Float) */

void __stdcall
GameObjectPFXMaxExpInitSpeedByHandle(int gohandle,char *managername,char *key,float maxexpinitspeed)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(float *)(iVar3 + 0x50) = maxexpinitspeed;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00650e0c
// name:      GameObjectPFXMinExpInitSpeedByHandle
// signature: DWS-native: procedure GameObjectPFXMinExpInitSpeedByHandle(gohandle: Integer; const managername: String; const key: String; const minexpinitspeed: Float)
// body_size: 84
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXMinExpInitSpeedByHandle(gohandle: Integer; const managername:
   String; const key: String; const minexpinitspeed: Float) */

void __stdcall
GameObjectPFXMinExpInitSpeedByHandle(int gohandle,char *managername,char *key,float minexpinitspeed)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(float *)(iVar3 + 0x4c) = minexpinitspeed;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b3cc
// name:      GameObjectPFXParticleIntervalByHandle
// signature: DWS-native: procedure GameObjectPFXParticleIntervalByHandle(gohandle: Integer; const managername: String; const key: String; particleinterval: Float)
// body_size: 88
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_007609a4, FUN_0088a21c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXParticleIntervalByHandle(gohandle: Integer; const managername:
   String; const key: String; particleinterval: Float) */

void __stdcall
GameObjectPFXParticleIntervalByHandle
          (int gohandle,char *managername,char *key,float particleinterval)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    uVar2 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(uVar2,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      FUN_0088a21c(uVar2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b2f8
// name:      GameObjectPFXPositionDispersionByHandle
// signature: DWS-native: procedure GameObjectPFXPositionDispersionByHandle(gohandle: Integer; const managername: String; const key: String; positiondispersion: Float)
// body_size: 84
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXPositionDispersionByHandle(gohandle: Integer; const
   managername: String; const key: String; positiondispersion: Float) */

void __stdcall
GameObjectPFXPositionDispersionByHandle
          (int gohandle,char *managername,char *key,float positiondispersion)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(float *)(iVar3 + 0x28) = positiondispersion;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b34c
// name:      GameObjectPFXPositionDispersionRangeByHandle
// signature: DWS-native: procedure GameObjectPFXPositionDispersionRangeByHandle(gohandle: Integer; const managername: String; const key: String; positiondispersionrangex: Float; positiondispersionrangey: Float; positiondispersionrangez: Float)
// body_size: 127
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_007609a4, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXPositionDispersionRangeByHandle(gohandle: Integer; const
   managername: String; const key: String; positiondispersionrangex: Float;
   positiondispersionrangey: Float; positiondispersionrangez: Float) */

void __stdcall
GameObjectPFXPositionDispersionRangeByHandle
          (int gohandle,char *managername,char *key,float positiondispersionrangex,
          float positiondispersionrangey,float positiondispersionrangez)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x20),0);
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x20),1);
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x20),2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00650db0
// name:      GameObjectPFXProgressModeByHandle
// signature: DWS-native: procedure GameObjectPFXProgressModeByHandle(gohandle: Integer; const managername: String; const key: String; const progressmode: String)
// body_size: 91
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_007609a4, FUN_00888b3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXProgressModeByHandle(gohandle: Integer; const managername:
   String; const key: String; const progressmode: String) */

void __stdcall
GameObjectPFXProgressModeByHandle(int gohandle,char *managername,char *key,char *progressmode)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohandle);
  if (iVar4 != 0) {
    iVar5 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x50) + 0x88),iVar4,
                         managername,key);
    cVar1 = FUN_0040470c(iVar4,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      uVar2 = FUN_00888b3c(progressmode,0);
      *(undefined1 *)(iVar4 + 0x48) = uVar2;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064e51c
// name:      GameObjectPFXRotationDispersionByHandle
// signature: DWS-native: procedure GameObjectPFXRotationDispersionByHandle(gohandle: Integer; const managername: String; const key: String; rotationdispersion: Float)
// body_size: 84
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXRotationDispersionByHandle(gohandle: Integer; const
   managername: String; const key: String; rotationdispersion: Float) */

void __stdcall
GameObjectPFXRotationDispersionByHandle
          (int gohandle,char *managername,char *key,float rotationdispersion)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(float *)(iVar3 + 0x40) = rotationdispersion;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064e788
// name:      GameObjectPFXScaleByHandle
// signature: DWS-native: procedure GameObjectPFXScaleByHandle(gohandle: Integer; const managername: String; const key: String; x: Float; y: Float; z: Float)
// body_size: 277
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_007609a4, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXScaleByHandle(gohandle: Integer; const managername: String;
   const key: String; x: Float; y: Float; z: Float) */

void __stdcall
GameObjectPFXScaleByHandle(int gohandle,char *managername,char *key,float x,float y,float z)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      iVar4 = *(int *)(iVar3 + 0x1c);
      *(float *)(iVar4 + 0x1c) = *(float *)(iVar4 + 0x1c) * x;
      *(float *)(iVar4 + 0x20) = *(float *)(iVar4 + 0x20) * y;
      FUN_00890d34(iVar4,2);
      iVar4 = *(int *)(iVar3 + 0x20);
      *(float *)(iVar4 + 0x1c) = *(float *)(iVar4 + 0x1c) * x;
      *(float *)(iVar4 + 0x20) = *(float *)(iVar4 + 0x20) * y;
      FUN_00890d34(iVar4,2);
      iVar4 = *(int *)(iVar3 + 0x18);
      *(float *)(iVar4 + 0x1c) = *(float *)(iVar4 + 0x1c) * x;
      *(float *)(iVar4 + 0x20) = *(float *)(iVar4 + 0x20) * y;
      FUN_00890d34(iVar4,2);
      *(float *)(iVar3 + 0x24) = ((x + y + z) * *(float *)(iVar3 + 0x24)) / 3.0;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064ed44
// name:      GameObjectPFXSetLifeTimeByHandle
// signature: DWS-native: procedure GameObjectPFXSetLifeTimeByHandle(gohandle: Integer; const managername: String; const key: String; lifetime: Float)
// body_size: 84
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXSetLifeTimeByHandle(gohandle: Integer; const managername:
   String; const key: String; lifetime: Float) */

void __stdcall
GameObjectPFXSetLifeTimeByHandle(int gohandle,char *managername,char *key,float lifetime)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(float *)(iVar3 + 0x44) = lifetime;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00650f08
// name:      GameObjectPFXSleepTimeByHandle
// signature: DWS-native: procedure GameObjectPFXSleepTimeByHandle(gohandle: Integer; const managername: String; const key: String; const sleeptime: Float)
// body_size: 84
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXSleepTimeByHandle(gohandle: Integer; const managername:
   String; const key: String; const sleeptime: Float) */

void __stdcall
GameObjectPFXSleepTimeByHandle(int gohandle,char *managername,char *key,float sleeptime)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(float *)(iVar3 + 0x58) = sleeptime;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064e74c
// name:      GameObjectPFXSrcLibCreateByHandle
// signature: DWS-native: procedure GameObjectPFXSrcLibCreateByHandle(gohandle: Integer; const libsourcename: String; const key: String)
// body_size: 59
// callers (0): (none)
// callees (3): FUN_00706090, FUN_00761bf8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXSrcLibCreateByHandle(gohandle: Integer; const libsourcename:
   String; const key: String) */

void __stdcall GameObjectPFXSrcLibCreateByHandle(int gohandle,char *libsourcename,char *key)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    FUN_00761bf8(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x90),iVar2,libsourcename
                 ,key);
  }
  return;
}


// ====================================================================== //
// addr:      0064b224
// name:      GameObjectPFXVelocityDispersionByHandle
// signature: DWS-native: procedure GameObjectPFXVelocityDispersionByHandle(gohandle: Integer; const managername: String; const key: String; velocitydispersion: Float)
// body_size: 84
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXVelocityDispersionByHandle(gohandle: Integer; const
   managername: String; const key: String; velocitydispersion: Float) */

void __stdcall
GameObjectPFXVelocityDispersionByHandle
          (int gohandle,char *managername,char *key,float velocitydispersion)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(float *)(iVar3 + 0x24) = velocitydispersion;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b424
// name:      GameObjectPFXVelocityModeByHandle
// signature: DWS-native: procedure GameObjectPFXVelocityModeByHandle(gohandle: Integer; const managername: String; const key: String; const velocitymode: String)
// body_size: 91
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00706090, FUN_007609a4, FUN_00888a9c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPFXVelocityModeByHandle(gohandle: Integer; const managername:
   String; const key: String; const velocitymode: String) */

void __stdcall
GameObjectPFXVelocityModeByHandle(int gohandle,char *managername,char *key,char *velocitymode)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohandle);
  if (iVar4 != 0) {
    iVar5 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x50) + 0x88),iVar4,
                         managername,key);
    cVar1 = FUN_0040470c(iVar4,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      uVar2 = FUN_00888a9c(velocitymode,0);
      *(undefined1 *)(iVar4 + 0x30) = uVar2;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b994
// name:      MyGameObjectPFXClear
// signature: DWS-native: procedure MyGameObjectPFXClear()
// body_size: 35
// callers (0): (none)
// callees (5): FUN_004c4b00, FUN_004cc430, FUN_00705d38, FUN_00705d48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXClear() */

void __stdcall MyGameObjectPFXClear(void)

{
  char cVar1;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    FUN_00705d38();
    FUN_004cc430();
    FUN_004c4b00();
  }
  return;
}


// ====================================================================== //
// addr:      0064b594
// name:      MyGameObjectPFXCreate
// signature: DWS-native: procedure MyGameObjectPFXCreate(const managername: String; const key: String)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXCreate(const managername: String; const key: String) */

void __stdcall MyGameObjectPFXCreate(char *managername,char *key)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = GetDMScriptRoot();
    FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),uVar2,managername,
                 key);
  }
  return;
}


// ====================================================================== //
// addr:      0064b9b8
// name:      MyGameObjectPFXDelete
// signature: DWS-native: procedure MyGameObjectPFXDelete(const managername: String; const key: String)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_00760b5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXDelete(const managername: String; const key: String) */

void __stdcall MyGameObjectPFXDelete(char *managername,char *key)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = GetDMScriptRoot();
    FUN_00760b5c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),uVar2,managername,
                 key);
  }
  return;
}


// ====================================================================== //
// addr:      0064e570
// name:      MyGameObjectPFXDisabledIfOwnerInvisible
// signature: DWS-native: procedure MyGameObjectPFXDisabledIfOwnerInvisible(const managername: String; const key: String; disabledifownerinvisible: Boolean)
// body_size: 89
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXDisabledIfOwnerInvisible(const managername: String; const
   key: String; disabledifownerinvisible: Boolean) */

void __stdcall
MyGameObjectPFXDisabledIfOwnerInvisible(char *managername,char *key,bool disabledifownerinvisible)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),uVar2,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(bool *)(iVar3 + 0x34) = disabledifownerinvisible;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b8d8
// name:      MyGameObjectPFXDispersionMode
// signature: DWS-native: procedure MyGameObjectPFXDispersionMode(const managername: String; const key: String; const dispersionmode: String)
// body_size: 96
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, FUN_00888aec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXDispersionMode(const managername: String; const key: String;
   const dispersionmode: String) */

void __stdcall MyGameObjectPFXDispersionMode(char *managername,char *key,char *dispersionmode)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar3 = FUN_00705d38();
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),uVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar4,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      uVar2 = FUN_00888aec(dispersionmode,0);
      *(undefined1 *)(iVar4 + 0x32) = uVar2;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064e5cc
// name:      MyGameObjectPFXEffectScale
// signature: DWS-native: procedure MyGameObjectPFXEffectScale(const managername: String; const key: String; effectscale: Float)
// body_size: 93
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, FUN_00889384, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXEffectScale(const managername: String; const key: String;
   effectscale: Float) */

void __stdcall MyGameObjectPFXEffectScale(char *managername,char *key,float effectscale)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = GetDMScriptRoot();
    uVar2 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),uVar2,
                         managername,key);
    cVar1 = FUN_0040470c(uVar2,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      FUN_00889384(uVar2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b938
// name:      MyGameObjectPFXEnabled
// signature: DWS-native: procedure MyGameObjectPFXEnabled(const managername: String; const key: String; enabled: Boolean)
// body_size: 89
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXEnabled(const managername: String; const key: String;
   enabled: Boolean) */

void __stdcall MyGameObjectPFXEnabled(char *managername,char *key,bool enabled)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),uVar2,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(bool *)(iVar3 + 0x33) = enabled;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00651090
// name:      MyGameObjectPFXExpNumbParticles
// signature: DWS-native: procedure MyGameObjectPFXExpNumbParticles(const managername: String; const key: String; const expnumbparticles: Integer)
// body_size: 99
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXExpNumbParticles(const managername: String; const key:
   String; const expnumbparticles: Integer) */

void __stdcall MyGameObjectPFXExpNumbParticles(char *managername,char *key,int expnumbparticles)

{
  char cVar1;
  int iVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
  }
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar2 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),iVar2,
                         managername,key);
    cVar1 = FUN_0040470c(iVar2,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(int *)(iVar2 + 0x54) = expnumbparticles;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b6b4
// name:      MyGameObjectPFXInitialPosition
// signature: DWS-native: procedure MyGameObjectPFXInitialPosition(const managername: String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float)
// body_size: 132
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXInitialPosition(const managername: String; const key:
   String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float) */

void __stdcall
MyGameObjectPFXInitialPosition
          (char *managername,char *key,float initialpositionx,float initialpositiony,
          float initialpositionz)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),uVar2,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x1c),0);
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x1c),1);
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x1c),2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b5d4
// name:      MyGameObjectPFXInitialVelocity
// signature: DWS-native: procedure MyGameObjectPFXInitialVelocity(const managername: String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float)
// body_size: 132
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXInitialVelocity(const managername: String; const key:
   String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float) */

void __stdcall
MyGameObjectPFXInitialVelocity
          (char *managername,char *key,float initialvelocityx,float initialvelocityy,
          float initialvelocityz)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),uVar2,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x18),0);
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x18),1);
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x18),2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064eb18
// name:      MyGameObjectPFXIsCreated
// signature: DWS-native: function MyGameObjectPFXIsCreated(const managername: String; const key: String): Boolean
// body_size: 405
// callers (0): (none)
// callees (14): FUN_00705d38, FUN_00705d48, FUN_0075f3c0, FUN_0076046c, FUN_007f8710, FUN_007fe3a8, FUN_0080184c, FUN_00805484, ... +6 more
// ====================================================================== //


/* DWS-native: function MyGameObjectPFXIsCreated(const managername: String; const key: String):
   Boolean */

bool __stdcall MyGameObjectPFXIsCreated(char *managername,char *key)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  bool bVar4;
  
  bVar4 = false;
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_0076046c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x88),managername
                        );
    if (iVar2 != 0) {
      cVar1 = FUN_0075f3c0(iVar2);
      if (cVar1 == '\x01') {
        GetDMScriptRoot();
        uVar3 = FUN_00705d38();
        iVar2 = FUN_00888a38(uVar3,key);
        bVar4 = iVar2 != 0;
      }
      else {
        cVar1 = FUN_0075f3c0(iVar2);
        if (cVar1 == '\x02') {
          GetDMScriptRoot();
          uVar3 = FUN_00705d38();
          iVar2 = FUN_00885498(uVar3,key);
          bVar4 = iVar2 != 0;
        }
        else {
          cVar1 = FUN_0075f3c0(iVar2);
          if (cVar1 == '\x03') {
            GetDMScriptRoot();
            uVar3 = FUN_00705d38();
            iVar2 = FUN_008819ac(uVar3,key);
            bVar4 = iVar2 != 0;
          }
          else {
            cVar1 = FUN_0075f3c0(iVar2);
            if (cVar1 == '\x04') {
              GetDMScriptRoot();
              uVar3 = FUN_00705d38();
              iVar2 = FUN_008813ac(uVar3,key);
              bVar4 = iVar2 != 0;
            }
            else {
              cVar1 = FUN_0075f3c0(iVar2);
              if (cVar1 == '\x05') {
                GetDMScriptRoot();
                uVar3 = FUN_00705d38();
                iVar2 = FUN_00879928(uVar3,key);
                bVar4 = iVar2 != 0;
              }
              else {
                cVar1 = FUN_0075f3c0(iVar2);
                if (cVar1 == '\x06') {
                  GetDMScriptRoot();
                  uVar3 = FUN_00705d38();
                  iVar2 = FUN_00805484(uVar3,key);
                  bVar4 = iVar2 != 0;
                }
                else {
                  cVar1 = FUN_0075f3c0(iVar2);
                  if (cVar1 == '\a') {
                    GetDMScriptRoot();
                    uVar3 = FUN_00705d38();
                    iVar2 = FUN_0080184c(uVar3,key);
                    bVar4 = iVar2 != 0;
                  }
                  else {
                    cVar1 = FUN_0075f3c0(iVar2);
                    if (cVar1 == '\b') {
                      GetDMScriptRoot();
                      uVar3 = FUN_00705d38();
                      iVar2 = FUN_007fe3a8(uVar3,key);
                      bVar4 = iVar2 != 0;
                    }
                    else {
                      cVar1 = FUN_0075f3c0(iVar2);
                      if (cVar1 == '\t') {
                        GetDMScriptRoot();
                        uVar3 = FUN_00705d38();
                        iVar2 = FUN_007f8710(uVar3,key);
                        bVar4 = iVar2 != 0;
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  return bVar4;
}


// ====================================================================== //
// addr:      0065102c
// name:      MyGameObjectPFXMaxExpInitSpeed
// signature: DWS-native: procedure MyGameObjectPFXMaxExpInitSpeed(const managername: String; const key: String; const maxexpinitspeed: Float)
// body_size: 99
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXMaxExpInitSpeed(const managername: String; const key:
   String; const maxexpinitspeed: Float) */

void __stdcall MyGameObjectPFXMaxExpInitSpeed(char *managername,char *key,float maxexpinitspeed)

{
  char cVar1;
  int iVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
  }
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar2 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),iVar2,
                         managername,key);
    cVar1 = FUN_0040470c(iVar2,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(float *)(iVar2 + 0x50) = maxexpinitspeed;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00650fc8
// name:      MyGameObjectPFXMinExpInitSpeed
// signature: DWS-native: procedure MyGameObjectPFXMinExpInitSpeed(const managername: String; const key: String; const minexpinitspeed: Float)
// body_size: 99
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXMinExpInitSpeed(const managername: String; const key:
   String; const minexpinitspeed: Float) */

void __stdcall MyGameObjectPFXMinExpInitSpeed(char *managername,char *key,float minexpinitspeed)

{
  char cVar1;
  int iVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
  }
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar2 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),iVar2,
                         managername,key);
    cVar1 = FUN_0040470c(iVar2,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(float *)(iVar2 + 0x4c) = minexpinitspeed;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b818
// name:      MyGameObjectPFXParticleInterval
// signature: DWS-native: procedure MyGameObjectPFXParticleInterval(const managername: String; const key: String; particleinterval: Float)
// body_size: 93
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, FUN_0088a21c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXParticleInterval(const managername: String; const key:
   String; particleinterval: Float) */

void __stdcall MyGameObjectPFXParticleInterval(char *managername,char *key,float particleinterval)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = GetDMScriptRoot();
    uVar2 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),uVar2,
                         managername,key);
    cVar1 = FUN_0040470c(uVar2,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      FUN_0088a21c(uVar2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b738
// name:      MyGameObjectPFXPositionDispersion
// signature: DWS-native: procedure MyGameObjectPFXPositionDispersion(const managername: String; const key: String; positiondispersion: Float)
// body_size: 89
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXPositionDispersion(const managername: String; const key:
   String; positiondispersion: Float) */

void __stdcall
MyGameObjectPFXPositionDispersion(char *managername,char *key,float positiondispersion)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),uVar2,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(float *)(iVar3 + 0x28) = positiondispersion;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b794
// name:      MyGameObjectPFXPositionDispersionRange
// signature: DWS-native: procedure MyGameObjectPFXPositionDispersionRange(const managername: String; const key: String; positiondispersionrangex: Float; positiondispersionrangey: Float; positiondispersionrangez: Float)
// body_size: 132
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXPositionDispersionRange(const managername: String; const
   key: String; positiondispersionrangex: Float; positiondispersionrangey: Float;
   positiondispersionrangez: Float) */

void __stdcall
MyGameObjectPFXPositionDispersionRange
          (char *managername,char *key,float positiondispersionrangex,float positiondispersionrangey
          ,float positiondispersionrangez)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),uVar2,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x20),0);
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x20),1);
      FUN_00890d34(*(undefined4 *)(iVar3 + 0x20),2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00650f5c
// name:      MyGameObjectPFXProgressMode
// signature: DWS-native: procedure MyGameObjectPFXProgressMode(const managername: String; const key: String; const progressmode: String)
// body_size: 106
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, FUN_00888b3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXProgressMode(const managername: String; const key: String;
   const progressmode: String) */

void __stdcall MyGameObjectPFXProgressMode(char *managername,char *key,char *progressmode)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    iVar3 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar3 = FUN_00705d38();
  }
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      uVar2 = FUN_00888b3c(progressmode,0);
      *(undefined1 *)(iVar3 + 0x48) = uVar2;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064e62c
// name:      MyGameObjectPFXRotationDispersion
// signature: DWS-native: procedure MyGameObjectPFXRotationDispersion(const managername: String; const key: String; rotationdispersion: Float)
// body_size: 89
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXRotationDispersion(const managername: String; const key:
   String; rotationdispersion: Float) */

void __stdcall
MyGameObjectPFXRotationDispersion(char *managername,char *key,float rotationdispersion)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),uVar2,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(float *)(iVar3 + 0x40) = rotationdispersion;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064e8a4
// name:      MyGameObjectPFXScale
// signature: DWS-native: procedure MyGameObjectPFXScale(const managername: String; const key: String; x: Float; y: Float; z: Float)
// body_size: 282
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXScale(const managername: String; const key: String; x:
   Float; y: Float; z: Float) */

void __stdcall MyGameObjectPFXScale(char *managername,char *key,float x,float y,float z)

{
  int iVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar2 = FUN_00705d48();
  if (cVar2 != '\0') {
    GetDMScriptRoot();
    uVar3 = FUN_00705d38();
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),uVar3,
                         managername,key);
    cVar2 = FUN_0040470c(iVar4,&PTR_FUN_00887d60);
    if (cVar2 != '\0') {
      iVar1 = *(int *)(iVar4 + 0x1c);
      *(float *)(iVar1 + 0x1c) = *(float *)(iVar1 + 0x1c) * x;
      *(float *)(iVar1 + 0x20) = *(float *)(iVar1 + 0x20) * y;
      FUN_00890d34(iVar1,2);
      iVar1 = *(int *)(iVar4 + 0x20);
      *(float *)(iVar1 + 0x1c) = *(float *)(iVar1 + 0x1c) * x;
      *(float *)(iVar1 + 0x20) = *(float *)(iVar1 + 0x20) * y;
      FUN_00890d34(iVar1,2);
      iVar1 = *(int *)(iVar4 + 0x18);
      *(float *)(iVar1 + 0x1c) = *(float *)(iVar1 + 0x1c) * x;
      *(float *)(iVar1 + 0x20) = *(float *)(iVar1 + 0x20) * y;
      FUN_00890d34(iVar1,2);
      *(float *)(iVar4 + 0x24) = ((x + y + z) * *(float *)(iVar4 + 0x24)) / 3.0;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064ece8
// name:      MyGameObjectPFXSetLifeTime
// signature: DWS-native: procedure MyGameObjectPFXSetLifeTime(const managername: String; const key: String; lifetime: Float)
// body_size: 89
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXSetLifeTime(const managername: String; const key: String;
   lifetime: Float) */

void __stdcall MyGameObjectPFXSetLifeTime(char *managername,char *key,float lifetime)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),uVar2,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(float *)(iVar3 + 0x44) = lifetime;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006510f4
// name:      MyGameObjectPFXSleepTime
// signature: DWS-native: procedure MyGameObjectPFXSleepTime(const managername: String; const key: String; const sleeptime: Float)
// body_size: 99
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXSleepTime(const managername: String; const key: String;
   const sleeptime: Float) */

void __stdcall MyGameObjectPFXSleepTime(char *managername,char *key,float sleeptime)

{
  char cVar1;
  int iVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 == '\0') {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
  }
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar2 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),iVar2,
                         managername,key);
    cVar1 = FUN_0040470c(iVar2,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(float *)(iVar2 + 0x58) = sleeptime;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064e70c
// name:      MyGameObjectPFXSrcLibCreate
// signature: DWS-native: procedure MyGameObjectPFXSrcLibCreate(const libsourcename: String; const key: String)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_00705d38, FUN_00705d48, FUN_00761bf8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXSrcLibCreate(const libsourcename: String; const key: String)
    */

void __stdcall MyGameObjectPFXSrcLibCreate(char *libsourcename,char *key)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = GetDMScriptRoot();
    FUN_00761bf8(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x90),uVar2,libsourcename
                 ,key);
  }
  return;
}


// ====================================================================== //
// addr:      0064b658
// name:      MyGameObjectPFXVelocityDispersion
// signature: DWS-native: procedure MyGameObjectPFXVelocityDispersion(const managername: String; const key: String; velocitydispersion: Float)
// body_size: 89
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXVelocityDispersion(const managername: String; const key:
   String; velocitydispersion: Float) */

void __stdcall
MyGameObjectPFXVelocityDispersion(char *managername,char *key,float velocitydispersion)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar2 = FUN_00705d38();
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x88),uVar2,
                         managername,key);
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      *(float *)(iVar3 + 0x24) = velocitydispersion;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064b878
// name:      MyGameObjectPFXVelocityMode
// signature: DWS-native: procedure MyGameObjectPFXVelocityMode(const managername: String; const key: String; const velocitymode: String)
// body_size: 96
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_00705d38, FUN_00705d48, FUN_007609a4, FUN_00888a9c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MyGameObjectPFXVelocityMode(const managername: String; const key: String;
   const velocitymode: String) */

void __stdcall MyGameObjectPFXVelocityMode(char *managername,char *key,char *velocitymode)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d48();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    uVar3 = FUN_00705d38();
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),uVar3,
                         managername,key);
    cVar1 = FUN_0040470c(iVar4,&PTR_FUN_00887d60);
    if (cVar1 != '\0') {
      uVar2 = FUN_00888a9c(velocitymode,0);
      *(undefined1 *)(iVar4 + 0x30) = uVar2;
    }
  }
  return;
}


