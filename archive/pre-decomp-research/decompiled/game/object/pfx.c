// =============================================================== //
// Bucket: game/object/pfx
// Functions: 48
// =============================================================== //
//
// Table of contents:
//   GameObjectPFXClearByHandle                                   @ 0064b530  body=40, c=0/4
//   GameObjectPFXCreateByHandle                                  @ 0064b168  body=59, c=0/3
//   GameObjectPFXDeleteByHandle                                  @ 0064b558  body=59, c=0/3
//   GameObjectPFXDisabledIfOwnerInvisibleByHandle                @ 0064e424  body=84, c=0/4
//   GameObjectPFXDispersionModeByHandle                          @ 0064b480  body=91, c=0/5
//   GameObjectPFXEffectScaleByHandle                             @ 0064e4c4  body=88, c=0/5
//   GameObjectPFXEnabledByHandle                                 @ 0064b4dc  body=84, c=0/4
//   GameObjectPFXExpNumbParticlesByHandle                        @ 00650eb4  body=84, c=0/4
//   GameObjectPFXInitialPositionByHandle                         @ 0064b278  body=127, c=0/5
//   GameObjectPFXInitialVelocityByHandle                         @ 0064b1a4  body=127, c=0/5
//   GameObjectPFXIsCreatedHandle                                 @ 0064e9c4  body=337, c=0/13
//   GameObjectPFXMaxExpInitSpeedByHandle                         @ 00650e60  body=84, c=0/4
//   GameObjectPFXMinExpInitSpeedByHandle                         @ 00650e0c  body=84, c=0/4
//   GameObjectPFXParticleIntervalByHandle                        @ 0064b3cc  body=88, c=0/5
//   GameObjectPFXPositionDispersionByHandle                      @ 0064b2f8  body=84, c=0/4
//   GameObjectPFXPositionDispersionRangeByHandle                 @ 0064b34c  body=127, c=0/5
//   GameObjectPFXProgressModeByHandle                            @ 00650db0  body=91, c=0/5
//   GameObjectPFXRotationDispersionByHandle                      @ 0064e51c  body=84, c=0/4
//   GameObjectPFXScaleByHandle                                   @ 0064e788  body=277, c=0/5
//   GameObjectPFXSetLifeTimeByHandle                             @ 0064ed44  body=84, c=0/4
//   GameObjectPFXSleepTimeByHandle                               @ 00650f08  body=84, c=0/4
//   GameObjectPFXSrcLibCreateByHandle                            @ 0064e74c  body=59, c=0/3
//   GameObjectPFXVelocityDispersionByHandle                      @ 0064b224  body=84, c=0/4
//   GameObjectPFXVelocityModeByHandle                            @ 0064b424  body=91, c=0/5
//   MyGameObjectPFXClear                                         @ 0064b994  body=35, c=0/5
//   MyGameObjectPFXCreate                                        @ 0064b594  body=62, c=0/4
//   MyGameObjectPFXDelete                                        @ 0064b9b8  body=62, c=0/4
//   MyGameObjectPFXDisabledIfOwnerInvisible                      @ 0064e570  body=89, c=0/5
//   MyGameObjectPFXDispersionMode                                @ 0064b8d8  body=96, c=0/6
//   MyGameObjectPFXEffectScale                                   @ 0064e5cc  body=93, c=0/6
//   MyGameObjectPFXEnabled                                       @ 0064b938  body=89, c=0/5
//   MyGameObjectPFXExpNumbParticles                              @ 00651090  body=99, c=0/5
//   MyGameObjectPFXInitialPosition                               @ 0064b6b4  body=132, c=0/6
//   MyGameObjectPFXInitialVelocity                               @ 0064b5d4  body=132, c=0/6
//   MyGameObjectPFXIsCreated                                     @ 0064eb18  body=405, c=0/14
//   MyGameObjectPFXMaxExpInitSpeed                               @ 0065102c  body=99, c=0/5
//   MyGameObjectPFXMinExpInitSpeed                               @ 00650fc8  body=99, c=0/5
//   MyGameObjectPFXParticleInterval                              @ 0064b818  body=93, c=0/6
//   MyGameObjectPFXPositionDispersion                            @ 0064b738  body=89, c=0/5
//   MyGameObjectPFXPositionDispersionRange                       @ 0064b794  body=132, c=0/6
//   MyGameObjectPFXProgressMode                                  @ 00650f5c  body=106, c=0/6
//   MyGameObjectPFXRotationDispersion                            @ 0064e62c  body=89, c=0/5
//   MyGameObjectPFXScale                                         @ 0064e8a4  body=282, c=0/6
//   MyGameObjectPFXSetLifeTime                                   @ 0064ece8  body=89, c=0/5
//   MyGameObjectPFXSleepTime                                     @ 006510f4  body=99, c=0/5
//   MyGameObjectPFXSrcLibCreate                                  @ 0064e70c  body=62, c=0/4
//   MyGameObjectPFXVelocityDispersion                            @ 0064b658  body=89, c=0/5
//   MyGameObjectPFXVelocityMode                                  @ 0064b878  body=96, c=0/6
//
// =============================================================== //

// --- GameObjectPFXClearByHandle  @0064b530  body=40  c=0/4 ---
//   callees: BehaviourListClear, FUN_004cc430, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectPFXClearByHandle(gohandle: Integer) */

void __stdcall GameObjectPFXClearByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined *self;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    self = (undefined *)FUN_004cc430(pTVar1);
    BehaviourListClear(self);
  }
  return;
}


// --- GameObjectPFXCreateByHandle  @0064b168  body=59  c=0/3 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectPFXCreateByHandle(gohandle: Integer; const managername: String;
   const key: String) */

void __stdcall GameObjectPFXCreateByHandle(int gohandle,char *managername,char *key)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007609a4(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x88),pTVar2,managername,
                 key);
  }
  return;
}


// --- GameObjectPFXDeleteByHandle  @0064b558  body=59  c=0/3 ---
//   callees: FUN_00760b5c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectPFXDeleteByHandle(gohandle: Integer; const managername: String;
   const key: String) */

void __stdcall GameObjectPFXDeleteByHandle(int gohandle,char *managername,char *key)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_00760b5c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x88),pTVar2,managername,
                 key);
  }
  return;
}


// --- GameObjectPFXDisabledIfOwnerInvisibleByHandle  @0064e424  body=84  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXDisabledIfOwnerInvisibleByHandle(gohandle: Integer; const
   managername: String; const key: String; disabledifownerinvisible: Boolean) */

void __stdcall
GameObjectPFXDisabledIfOwnerInvisibleByHandle
          (int gohandle,char *managername,char *key,bool disabledifownerinvisible)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      obj[0x34] = disabledifownerinvisible;
    }
  }
  return;
}


// --- GameObjectPFXDispersionModeByHandle  @0064b480  body=91  c=0/5 ---
//   callees: FUN_007609a4, FUN_00888aec, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXDispersionModeByHandle(gohandle: Integer; const managername:
   String; const key: String; const dispersionmode: String) */

void __stdcall
GameObjectPFXDispersionModeByHandle(int gohandle,char *managername,char *key,char *dispersionmode)

{
  bool bVar1;
  undefined1 uVar2;
  DMScriptRoot *pDVar3;
  TGameObject *pTVar4;
  undefined *obj;
  
  pDVar3 = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)pDVar3,gohandle);
  if (pTVar4 != (TGameObject *)0x0) {
    pDVar3 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x50 + 0x88),pTVar4,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      uVar2 = FUN_00888aec(dispersionmode,0);
      obj[0x32] = uVar2;
    }
  }
  return;
}


// --- GameObjectPFXEffectScaleByHandle  @0064e4c4  body=88  c=0/5 ---
//   callees: FUN_007609a4, FUN_00889384, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXEffectScaleByHandle(gohandle: Integer; const managername:
   String; const key: String; effectscale: Float) */

void __stdcall
GameObjectPFXEffectScaleByHandle(int gohandle,char *managername,char *key,float effectscale)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      FUN_00889384(obj);
    }
  }
  return;
}


// --- GameObjectPFXEnabledByHandle  @0064b4dc  body=84  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXEnabledByHandle(gohandle: Integer; const managername: String;
   const key: String; enabled: Boolean) */

void __stdcall GameObjectPFXEnabledByHandle(int gohandle,char *managername,char *key,bool enabled)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      obj[0x33] = enabled;
    }
  }
  return;
}


// --- GameObjectPFXExpNumbParticlesByHandle  @00650eb4  body=84  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXExpNumbParticlesByHandle(gohandle: Integer; const managername:
   String; const key: String; const expnumbparticles: Integer) */

void __stdcall
GameObjectPFXExpNumbParticlesByHandle(int gohandle,char *managername,char *key,int expnumbparticles)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(int *)(obj + 0x54) = expnumbparticles;
    }
  }
  return;
}


// --- GameObjectPFXInitialPositionByHandle  @0064b278  body=127  c=0/5 ---
//   callees: FUN_007609a4, FUN_00890d34, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXInitialPositionByHandle(gohandle: Integer; const managername:
   String; const key: String; initialpositionx: Float; initialpositiony: Float; initialpositionz:
   Float) */

void __stdcall
GameObjectPFXInitialPositionByHandle
          (int gohandle,char *managername,char *key,float initialpositionx,float initialpositiony,
          float initialpositionz)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      FUN_00890d34(*(undefined4 *)(obj + 0x1c),0);
      FUN_00890d34(*(undefined4 *)(obj + 0x1c),1);
      FUN_00890d34(*(undefined4 *)(obj + 0x1c),2);
    }
  }
  return;
}


// --- GameObjectPFXInitialVelocityByHandle  @0064b1a4  body=127  c=0/5 ---
//   callees: FUN_007609a4, FUN_00890d34, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXInitialVelocityByHandle(gohandle: Integer; const managername:
   String; const key: String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz:
   Float) */

void __stdcall
GameObjectPFXInitialVelocityByHandle
          (int gohandle,char *managername,char *key,float initialvelocityx,float initialvelocityy,
          float initialvelocityz)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      FUN_00890d34(*(undefined4 *)(obj + 0x18),0);
      FUN_00890d34(*(undefined4 *)(obj + 0x18),1);
      FUN_00890d34(*(undefined4 *)(obj + 0x18),2);
    }
  }
  return;
}


// --- GameObjectPFXIsCreatedHandle  @0064e9c4  body=337  c=0/13 ---
//   callees: FUN_0075f3c0, FUN_0076046c, FUN_007f8710, FUN_007fe3a8, FUN_0080184c, FUN_00805484, FUN_00879928, FUN_008813ac, ... +5 more


/* DWS-native: function GameObjectPFXIsCreatedHandle(gohandle: Integer; const managername: String;
   const key: String): Boolean */

bool __stdcall GameObjectPFXIsCreatedHandle(int gohandle,char *managername,char *key)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  int iVar4;
  bool bVar5;
  
  bVar5 = false;
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    iVar4 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),managername
                        );
    if (iVar4 != 0) {
      cVar1 = FUN_0075f3c0(iVar4);
      if (cVar1 == '\x01') {
        iVar4 = FUN_00888a38(pTVar3,key);
        bVar5 = iVar4 != 0;
      }
      else {
        cVar1 = FUN_0075f3c0(iVar4);
        if (cVar1 == '\x02') {
          iVar4 = FUN_00885498(pTVar3,key);
          bVar5 = iVar4 != 0;
        }
        else {
          cVar1 = FUN_0075f3c0(iVar4);
          if (cVar1 == '\x03') {
            iVar4 = FUN_008819ac(pTVar3,key);
            bVar5 = iVar4 != 0;
          }
          else {
            cVar1 = FUN_0075f3c0(iVar4);
            if (cVar1 == '\x04') {
              iVar4 = FUN_008813ac(pTVar3,key);
              bVar5 = iVar4 != 0;
            }
            else {
              cVar1 = FUN_0075f3c0(iVar4);
              if (cVar1 == '\x05') {
                iVar4 = FUN_00879928(pTVar3,key);
                bVar5 = iVar4 != 0;
              }
              else {
                cVar1 = FUN_0075f3c0(iVar4);
                if (cVar1 == '\x06') {
                  iVar4 = FUN_00805484(pTVar3,key);
                  bVar5 = iVar4 != 0;
                }
                else {
                  cVar1 = FUN_0075f3c0(iVar4);
                  if (cVar1 == '\a') {
                    iVar4 = FUN_0080184c(pTVar3,key);
                    bVar5 = iVar4 != 0;
                  }
                  else {
                    cVar1 = FUN_0075f3c0(iVar4);
                    if (cVar1 == '\b') {
                      iVar4 = FUN_007fe3a8(pTVar3,key);
                      bVar5 = iVar4 != 0;
                    }
                    else {
                      cVar1 = FUN_0075f3c0(iVar4);
                      if (cVar1 == '\t') {
                        iVar4 = FUN_007f8710(pTVar3,key);
                        bVar5 = iVar4 != 0;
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


// --- GameObjectPFXMaxExpInitSpeedByHandle  @00650e60  body=84  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXMaxExpInitSpeedByHandle(gohandle: Integer; const managername:
   String; const key: String; const maxexpinitspeed: Float) */

void __stdcall
GameObjectPFXMaxExpInitSpeedByHandle(int gohandle,char *managername,char *key,float maxexpinitspeed)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(float *)(obj + 0x50) = maxexpinitspeed;
    }
  }
  return;
}


// --- GameObjectPFXMinExpInitSpeedByHandle  @00650e0c  body=84  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXMinExpInitSpeedByHandle(gohandle: Integer; const managername:
   String; const key: String; const minexpinitspeed: Float) */

void __stdcall
GameObjectPFXMinExpInitSpeedByHandle(int gohandle,char *managername,char *key,float minexpinitspeed)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(float *)(obj + 0x4c) = minexpinitspeed;
    }
  }
  return;
}


// --- GameObjectPFXParticleIntervalByHandle  @0064b3cc  body=88  c=0/5 ---
//   callees: FUN_007609a4, FUN_0088a21c, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXParticleIntervalByHandle(gohandle: Integer; const managername:
   String; const key: String; particleinterval: Float) */

void __stdcall
GameObjectPFXParticleIntervalByHandle
          (int gohandle,char *managername,char *key,float particleinterval)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      FUN_0088a21c(obj);
    }
  }
  return;
}


// --- GameObjectPFXPositionDispersionByHandle  @0064b2f8  body=84  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXPositionDispersionByHandle(gohandle: Integer; const
   managername: String; const key: String; positiondispersion: Float) */

void __stdcall
GameObjectPFXPositionDispersionByHandle
          (int gohandle,char *managername,char *key,float positiondispersion)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(float *)(obj + 0x28) = positiondispersion;
    }
  }
  return;
}


// --- GameObjectPFXPositionDispersionRangeByHandle  @0064b34c  body=127  c=0/5 ---
//   callees: FUN_007609a4, FUN_00890d34, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXPositionDispersionRangeByHandle(gohandle: Integer; const
   managername: String; const key: String; positiondispersionrangex: Float;
   positiondispersionrangey: Float; positiondispersionrangez: Float) */

void __stdcall
GameObjectPFXPositionDispersionRangeByHandle
          (int gohandle,char *managername,char *key,float positiondispersionrangex,
          float positiondispersionrangey,float positiondispersionrangez)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      FUN_00890d34(*(undefined4 *)(obj + 0x20),0);
      FUN_00890d34(*(undefined4 *)(obj + 0x20),1);
      FUN_00890d34(*(undefined4 *)(obj + 0x20),2);
    }
  }
  return;
}


// --- GameObjectPFXProgressModeByHandle  @00650db0  body=91  c=0/5 ---
//   callees: FUN_007609a4, FUN_00888b3c, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXProgressModeByHandle(gohandle: Integer; const managername:
   String; const key: String; const progressmode: String) */

void __stdcall
GameObjectPFXProgressModeByHandle(int gohandle,char *managername,char *key,char *progressmode)

{
  bool bVar1;
  undefined1 uVar2;
  DMScriptRoot *pDVar3;
  TGameObject *pTVar4;
  undefined *obj;
  
  pDVar3 = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)pDVar3,gohandle);
  if (pTVar4 != (TGameObject *)0x0) {
    pDVar3 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x50 + 0x88),pTVar4,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      uVar2 = FUN_00888b3c(progressmode,0);
      obj[0x48] = uVar2;
    }
  }
  return;
}


// --- GameObjectPFXRotationDispersionByHandle  @0064e51c  body=84  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXRotationDispersionByHandle(gohandle: Integer; const
   managername: String; const key: String; rotationdispersion: Float) */

void __stdcall
GameObjectPFXRotationDispersionByHandle
          (int gohandle,char *managername,char *key,float rotationdispersion)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(float *)(obj + 0x40) = rotationdispersion;
    }
  }
  return;
}


// --- GameObjectPFXScaleByHandle  @0064e788  body=277  c=0/5 ---
//   callees: FUN_007609a4, FUN_00890d34, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXScaleByHandle(gohandle: Integer; const managername: String;
   const key: String; x: Float; y: Float; z: Float) */

void __stdcall
GameObjectPFXScaleByHandle(int gohandle,char *managername,char *key,float x,float y,float z)

{
  int iVar1;
  bool bVar2;
  DMScriptRoot *pDVar3;
  TGameObject *pTVar4;
  undefined *obj;
  
  pDVar3 = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)pDVar3,gohandle);
  if (pTVar4 != (TGameObject *)0x0) {
    pDVar3 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x50 + 0x88),pTVar4,
                       managername,key);
    bVar2 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar2) {
      iVar1 = *(int *)(obj + 0x1c);
      *(float *)(iVar1 + 0x1c) = *(float *)(iVar1 + 0x1c) * x;
      *(float *)(iVar1 + 0x20) = *(float *)(iVar1 + 0x20) * y;
      FUN_00890d34(iVar1,2);
      iVar1 = *(int *)(obj + 0x20);
      *(float *)(iVar1 + 0x1c) = *(float *)(iVar1 + 0x1c) * x;
      *(float *)(iVar1 + 0x20) = *(float *)(iVar1 + 0x20) * y;
      FUN_00890d34(iVar1,2);
      iVar1 = *(int *)(obj + 0x18);
      *(float *)(iVar1 + 0x1c) = *(float *)(iVar1 + 0x1c) * x;
      *(float *)(iVar1 + 0x20) = *(float *)(iVar1 + 0x20) * y;
      FUN_00890d34(iVar1,2);
      *(float *)(obj + 0x24) = ((x + y + z) * *(float *)(obj + 0x24)) / 3.0;
    }
  }
  return;
}


// --- GameObjectPFXSetLifeTimeByHandle  @0064ed44  body=84  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXSetLifeTimeByHandle(gohandle: Integer; const managername:
   String; const key: String; lifetime: Float) */

void __stdcall
GameObjectPFXSetLifeTimeByHandle(int gohandle,char *managername,char *key,float lifetime)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(float *)(obj + 0x44) = lifetime;
    }
  }
  return;
}


// --- GameObjectPFXSleepTimeByHandle  @00650f08  body=84  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXSleepTimeByHandle(gohandle: Integer; const managername:
   String; const key: String; const sleeptime: Float) */

void __stdcall
GameObjectPFXSleepTimeByHandle(int gohandle,char *managername,char *key,float sleeptime)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(float *)(obj + 0x58) = sleeptime;
    }
  }
  return;
}


// --- GameObjectPFXSrcLibCreateByHandle  @0064e74c  body=59  c=0/3 ---
//   callees: FUN_00761bf8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectPFXSrcLibCreateByHandle(gohandle: Integer; const libsourcename:
   String; const key: String) */

void __stdcall GameObjectPFXSrcLibCreateByHandle(int gohandle,char *libsourcename,char *key)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_00761bf8(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x90),pTVar2,
                 libsourcename,key);
  }
  return;
}


// --- GameObjectPFXVelocityDispersionByHandle  @0064b224  body=84  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXVelocityDispersionByHandle(gohandle: Integer; const
   managername: String; const key: String; velocitydispersion: Float) */

void __stdcall
GameObjectPFXVelocityDispersionByHandle
          (int gohandle,char *managername,char *key,float velocitydispersion)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),pTVar3,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(float *)(obj + 0x24) = velocitydispersion;
    }
  }
  return;
}


// --- GameObjectPFXVelocityModeByHandle  @0064b424  body=91  c=0/5 ---
//   callees: FUN_007609a4, FUN_00888a9c, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure GameObjectPFXVelocityModeByHandle(gohandle: Integer; const managername:
   String; const key: String; const velocitymode: String) */

void __stdcall
GameObjectPFXVelocityModeByHandle(int gohandle,char *managername,char *key,char *velocitymode)

{
  bool bVar1;
  undefined1 uVar2;
  DMScriptRoot *pDVar3;
  TGameObject *pTVar4;
  undefined *obj;
  
  pDVar3 = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)pDVar3,gohandle);
  if (pTVar4 != (TGameObject *)0x0) {
    pDVar3 = GetDMScriptRoot();
    obj = (undefined *)
          FUN_007609a4(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x50 + 0x88),pTVar4,
                       managername,key);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      uVar2 = FUN_00888a9c(velocitymode,0);
      obj[0x30] = uVar2;
    }
  }
  return;
}


// --- MyGameObjectPFXClear  @0064b994  body=35  c=0/5 ---
//   callees: BehaviourListClear, FUN_004cc430, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure MyGameObjectPFXClear() */

void __stdcall MyGameObjectPFXClear(void)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *self;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    GetCurrentExecutionTarget((undefined *)pDVar2);
    self = (undefined *)FUN_004cc430();
    BehaviourListClear(self);
  }
  return;
}


// --- MyGameObjectPFXCreate  @0064b594  body=62  c=0/4 ---
//   callees: FUN_007609a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure MyGameObjectPFXCreate(const managername: String; const key: String) */

void __stdcall MyGameObjectPFXCreate(char *managername,char *key)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pDVar2 = GetDMScriptRoot();
    FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,managername,
                 key);
  }
  return;
}


// --- MyGameObjectPFXDelete  @0064b9b8  body=62  c=0/4 ---
//   callees: FUN_00760b5c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure MyGameObjectPFXDelete(const managername: String; const key: String) */

void __stdcall MyGameObjectPFXDelete(char *managername,char *key)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pDVar2 = GetDMScriptRoot();
    FUN_00760b5c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,managername,
                 key);
  }
  return;
}


// --- MyGameObjectPFXDisabledIfOwnerInvisible  @0064e570  body=89  c=0/5 ---
//   callees: FUN_007609a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXDisabledIfOwnerInvisible(const managername: String; const
   key: String; disabledifownerinvisible: Boolean) */

void __stdcall
MyGameObjectPFXDisabledIfOwnerInvisible(char *managername,char *key,bool disabledifownerinvisible)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      puVar3[0x34] = disabledifownerinvisible;
    }
  }
  return;
}


// --- MyGameObjectPFXDispersionMode  @0064b8d8  body=96  c=0/6 ---
//   callees: FUN_007609a4, FUN_00888aec, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXDispersionMode(const managername: String; const key: String;
   const dispersionmode: String) */

void __stdcall MyGameObjectPFXDispersionMode(char *managername,char *key,char *dispersionmode)

{
  bool bVar1;
  undefined1 uVar2;
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  
  pDVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar3);
  if (bVar1) {
    pDVar3 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget((undefined *)pDVar3);
    pDVar3 = GetDMScriptRoot();
    puVar4 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x50 + 0x88),puVar4,
                          managername,key);
    bVar1 = _System_IsClass(puVar4,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      uVar2 = FUN_00888aec(dispersionmode,0);
      puVar4[0x32] = uVar2;
    }
  }
  return;
}


// --- MyGameObjectPFXEffectScale  @0064e5cc  body=93  c=0/6 ---
//   callees: FUN_007609a4, FUN_00889384, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXEffectScale(const managername: String; const key: String;
   effectscale: Float) */

void __stdcall MyGameObjectPFXEffectScale(char *managername,char *key,float effectscale)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      FUN_00889384(puVar3);
    }
  }
  return;
}


// --- MyGameObjectPFXEnabled  @0064b938  body=89  c=0/5 ---
//   callees: FUN_007609a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXEnabled(const managername: String; const key: String;
   enabled: Boolean) */

void __stdcall MyGameObjectPFXEnabled(char *managername,char *key,bool enabled)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      puVar3[0x33] = enabled;
    }
  }
  return;
}


// --- MyGameObjectPFXExpNumbParticles  @00651090  body=99  c=0/5 ---
//   callees: FUN_007609a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXExpNumbParticles(const managername: String; const key:
   String; const expnumbparticles: Integer) */

void __stdcall MyGameObjectPFXExpNumbParticles(char *managername,char *key,int expnumbparticles)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
  }
  else {
    puVar3 = (undefined *)0x0;
  }
  if (puVar3 != (undefined *)0x0) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(int *)(puVar3 + 0x54) = expnumbparticles;
    }
  }
  return;
}


// --- MyGameObjectPFXInitialPosition  @0064b6b4  body=132  c=0/6 ---
//   callees: FUN_007609a4, FUN_00890d34, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXInitialPosition(const managername: String; const key:
   String; initialpositionx: Float; initialpositiony: Float; initialpositionz: Float) */

void __stdcall
MyGameObjectPFXInitialPosition
          (char *managername,char *key,float initialpositionx,float initialpositiony,
          float initialpositionz)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      FUN_00890d34(*(undefined4 *)(puVar3 + 0x1c),0);
      FUN_00890d34(*(undefined4 *)(puVar3 + 0x1c),1);
      FUN_00890d34(*(undefined4 *)(puVar3 + 0x1c),2);
    }
  }
  return;
}


// --- MyGameObjectPFXInitialVelocity  @0064b5d4  body=132  c=0/6 ---
//   callees: FUN_007609a4, FUN_00890d34, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXInitialVelocity(const managername: String; const key:
   String; initialvelocityx: Float; initialvelocityy: Float; initialvelocityz: Float) */

void __stdcall
MyGameObjectPFXInitialVelocity
          (char *managername,char *key,float initialvelocityx,float initialvelocityy,
          float initialvelocityz)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      FUN_00890d34(*(undefined4 *)(puVar3 + 0x18),0);
      FUN_00890d34(*(undefined4 *)(puVar3 + 0x18),1);
      FUN_00890d34(*(undefined4 *)(puVar3 + 0x18),2);
    }
  }
  return;
}


// --- MyGameObjectPFXIsCreated  @0064eb18  body=405  c=0/14 ---
//   callees: FUN_0075f3c0, FUN_0076046c, FUN_007f8710, FUN_007fe3a8, FUN_0080184c, FUN_00805484, FUN_00879928, FUN_008813ac, ... +6 more


/* DWS-native: function MyGameObjectPFXIsCreated(const managername: String; const key: String):
   Boolean */

bool __stdcall MyGameObjectPFXIsCreated(char *managername,char *key)

{
  bool bVar1;
  char cVar2;
  DMScriptRoot *pDVar3;
  int iVar4;
  undefined *puVar5;
  bool bVar6;
  
  bVar6 = false;
  pDVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar3);
  if (bVar1) {
    pDVar3 = GetDMScriptRoot();
    iVar4 = FUN_0076046c(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x50 + 0x88),managername
                        );
    if (iVar4 != 0) {
      cVar2 = FUN_0075f3c0(iVar4);
      if (cVar2 == '\x01') {
        pDVar3 = GetDMScriptRoot();
        puVar5 = GetCurrentExecutionTarget((undefined *)pDVar3);
        iVar4 = FUN_00888a38(puVar5,key);
        bVar6 = iVar4 != 0;
      }
      else {
        cVar2 = FUN_0075f3c0(iVar4);
        if (cVar2 == '\x02') {
          pDVar3 = GetDMScriptRoot();
          puVar5 = GetCurrentExecutionTarget((undefined *)pDVar3);
          iVar4 = FUN_00885498(puVar5,key);
          bVar6 = iVar4 != 0;
        }
        else {
          cVar2 = FUN_0075f3c0(iVar4);
          if (cVar2 == '\x03') {
            pDVar3 = GetDMScriptRoot();
            puVar5 = GetCurrentExecutionTarget((undefined *)pDVar3);
            iVar4 = FUN_008819ac(puVar5,key);
            bVar6 = iVar4 != 0;
          }
          else {
            cVar2 = FUN_0075f3c0(iVar4);
            if (cVar2 == '\x04') {
              pDVar3 = GetDMScriptRoot();
              puVar5 = GetCurrentExecutionTarget((undefined *)pDVar3);
              iVar4 = FUN_008813ac(puVar5,key);
              bVar6 = iVar4 != 0;
            }
            else {
              cVar2 = FUN_0075f3c0(iVar4);
              if (cVar2 == '\x05') {
                pDVar3 = GetDMScriptRoot();
                puVar5 = GetCurrentExecutionTarget((undefined *)pDVar3);
                iVar4 = FUN_00879928(puVar5,key);
                bVar6 = iVar4 != 0;
              }
              else {
                cVar2 = FUN_0075f3c0(iVar4);
                if (cVar2 == '\x06') {
                  pDVar3 = GetDMScriptRoot();
                  puVar5 = GetCurrentExecutionTarget((undefined *)pDVar3);
                  iVar4 = FUN_00805484(puVar5,key);
                  bVar6 = iVar4 != 0;
                }
                else {
                  cVar2 = FUN_0075f3c0(iVar4);
                  if (cVar2 == '\a') {
                    pDVar3 = GetDMScriptRoot();
                    puVar5 = GetCurrentExecutionTarget((undefined *)pDVar3);
                    iVar4 = FUN_0080184c(puVar5,key);
                    bVar6 = iVar4 != 0;
                  }
                  else {
                    cVar2 = FUN_0075f3c0(iVar4);
                    if (cVar2 == '\b') {
                      pDVar3 = GetDMScriptRoot();
                      puVar5 = GetCurrentExecutionTarget((undefined *)pDVar3);
                      iVar4 = FUN_007fe3a8(puVar5,key);
                      bVar6 = iVar4 != 0;
                    }
                    else {
                      cVar2 = FUN_0075f3c0(iVar4);
                      if (cVar2 == '\t') {
                        pDVar3 = GetDMScriptRoot();
                        puVar5 = GetCurrentExecutionTarget((undefined *)pDVar3);
                        iVar4 = FUN_007f8710(puVar5,key);
                        bVar6 = iVar4 != 0;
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
  return bVar6;
}


// --- MyGameObjectPFXMaxExpInitSpeed  @0065102c  body=99  c=0/5 ---
//   callees: FUN_007609a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXMaxExpInitSpeed(const managername: String; const key:
   String; const maxexpinitspeed: Float) */

void __stdcall MyGameObjectPFXMaxExpInitSpeed(char *managername,char *key,float maxexpinitspeed)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
  }
  else {
    puVar3 = (undefined *)0x0;
  }
  if (puVar3 != (undefined *)0x0) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(float *)(puVar3 + 0x50) = maxexpinitspeed;
    }
  }
  return;
}


// --- MyGameObjectPFXMinExpInitSpeed  @00650fc8  body=99  c=0/5 ---
//   callees: FUN_007609a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXMinExpInitSpeed(const managername: String; const key:
   String; const minexpinitspeed: Float) */

void __stdcall MyGameObjectPFXMinExpInitSpeed(char *managername,char *key,float minexpinitspeed)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
  }
  else {
    puVar3 = (undefined *)0x0;
  }
  if (puVar3 != (undefined *)0x0) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(float *)(puVar3 + 0x4c) = minexpinitspeed;
    }
  }
  return;
}


// --- MyGameObjectPFXParticleInterval  @0064b818  body=93  c=0/6 ---
//   callees: FUN_007609a4, FUN_0088a21c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXParticleInterval(const managername: String; const key:
   String; particleinterval: Float) */

void __stdcall MyGameObjectPFXParticleInterval(char *managername,char *key,float particleinterval)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      FUN_0088a21c(puVar3);
    }
  }
  return;
}


// --- MyGameObjectPFXPositionDispersion  @0064b738  body=89  c=0/5 ---
//   callees: FUN_007609a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXPositionDispersion(const managername: String; const key:
   String; positiondispersion: Float) */

void __stdcall
MyGameObjectPFXPositionDispersion(char *managername,char *key,float positiondispersion)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(float *)(puVar3 + 0x28) = positiondispersion;
    }
  }
  return;
}


// --- MyGameObjectPFXPositionDispersionRange  @0064b794  body=132  c=0/6 ---
//   callees: FUN_007609a4, FUN_00890d34, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXPositionDispersionRange(const managername: String; const
   key: String; positiondispersionrangex: Float; positiondispersionrangey: Float;
   positiondispersionrangez: Float) */

void __stdcall
MyGameObjectPFXPositionDispersionRange
          (char *managername,char *key,float positiondispersionrangex,float positiondispersionrangey
          ,float positiondispersionrangez)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      FUN_00890d34(*(undefined4 *)(puVar3 + 0x20),0);
      FUN_00890d34(*(undefined4 *)(puVar3 + 0x20),1);
      FUN_00890d34(*(undefined4 *)(puVar3 + 0x20),2);
    }
  }
  return;
}


// --- MyGameObjectPFXProgressMode  @00650f5c  body=106  c=0/6 ---
//   callees: FUN_007609a4, FUN_00888b3c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXProgressMode(const managername: String; const key: String;
   const progressmode: String) */

void __stdcall MyGameObjectPFXProgressMode(char *managername,char *key,char *progressmode)

{
  bool bVar1;
  undefined1 uVar2;
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  
  pDVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar3);
  if (bVar1) {
    pDVar3 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget((undefined *)pDVar3);
  }
  else {
    puVar4 = (undefined *)0x0;
  }
  if (puVar4 != (undefined *)0x0) {
    pDVar3 = GetDMScriptRoot();
    puVar4 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x50 + 0x88),puVar4,
                          managername,key);
    bVar1 = _System_IsClass(puVar4,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      uVar2 = FUN_00888b3c(progressmode,0);
      puVar4[0x48] = uVar2;
    }
  }
  return;
}


// --- MyGameObjectPFXRotationDispersion  @0064e62c  body=89  c=0/5 ---
//   callees: FUN_007609a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXRotationDispersion(const managername: String; const key:
   String; rotationdispersion: Float) */

void __stdcall
MyGameObjectPFXRotationDispersion(char *managername,char *key,float rotationdispersion)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(float *)(puVar3 + 0x40) = rotationdispersion;
    }
  }
  return;
}


// --- MyGameObjectPFXScale  @0064e8a4  body=282  c=0/6 ---
//   callees: FUN_007609a4, FUN_00890d34, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXScale(const managername: String; const key: String; x:
   Float; y: Float; z: Float) */

void __stdcall MyGameObjectPFXScale(char *managername,char *key,float x,float y,float z)

{
  int iVar1;
  bool bVar2;
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  
  pDVar3 = GetDMScriptRoot();
  bVar2 = IsCurrentExecutionTargetGameObject((undefined *)pDVar3);
  if (bVar2) {
    pDVar3 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget((undefined *)pDVar3);
    pDVar3 = GetDMScriptRoot();
    puVar4 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x50 + 0x88),puVar4,
                          managername,key);
    bVar2 = _System_IsClass(puVar4,(undefined *)&PTR_FUN_00887d60);
    if (bVar2) {
      iVar1 = *(int *)(puVar4 + 0x1c);
      *(float *)(iVar1 + 0x1c) = *(float *)(iVar1 + 0x1c) * x;
      *(float *)(iVar1 + 0x20) = *(float *)(iVar1 + 0x20) * y;
      FUN_00890d34(iVar1,2);
      iVar1 = *(int *)(puVar4 + 0x20);
      *(float *)(iVar1 + 0x1c) = *(float *)(iVar1 + 0x1c) * x;
      *(float *)(iVar1 + 0x20) = *(float *)(iVar1 + 0x20) * y;
      FUN_00890d34(iVar1,2);
      iVar1 = *(int *)(puVar4 + 0x18);
      *(float *)(iVar1 + 0x1c) = *(float *)(iVar1 + 0x1c) * x;
      *(float *)(iVar1 + 0x20) = *(float *)(iVar1 + 0x20) * y;
      FUN_00890d34(iVar1,2);
      *(float *)(puVar4 + 0x24) = ((x + y + z) * *(float *)(puVar4 + 0x24)) / 3.0;
    }
  }
  return;
}


// --- MyGameObjectPFXSetLifeTime  @0064ece8  body=89  c=0/5 ---
//   callees: FUN_007609a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXSetLifeTime(const managername: String; const key: String;
   lifetime: Float) */

void __stdcall MyGameObjectPFXSetLifeTime(char *managername,char *key,float lifetime)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(float *)(puVar3 + 0x44) = lifetime;
    }
  }
  return;
}


// --- MyGameObjectPFXSleepTime  @006510f4  body=99  c=0/5 ---
//   callees: FUN_007609a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXSleepTime(const managername: String; const key: String;
   const sleeptime: Float) */

void __stdcall MyGameObjectPFXSleepTime(char *managername,char *key,float sleeptime)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
  }
  else {
    puVar3 = (undefined *)0x0;
  }
  if (puVar3 != (undefined *)0x0) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(float *)(puVar3 + 0x58) = sleeptime;
    }
  }
  return;
}


// --- MyGameObjectPFXSrcLibCreate  @0064e70c  body=62  c=0/4 ---
//   callees: FUN_00761bf8, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject


/* DWS-native: procedure MyGameObjectPFXSrcLibCreate(const libsourcename: String; const key: String)
    */

void __stdcall MyGameObjectPFXSrcLibCreate(char *libsourcename,char *key)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pDVar2 = GetDMScriptRoot();
    FUN_00761bf8(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x90),puVar3,
                 libsourcename,key);
  }
  return;
}


// --- MyGameObjectPFXVelocityDispersion  @0064b658  body=89  c=0/5 ---
//   callees: FUN_007609a4, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXVelocityDispersion(const managername: String; const key:
   String; velocitydispersion: Float) */

void __stdcall
MyGameObjectPFXVelocityDispersion(char *managername,char *key,float velocitydispersion)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar2);
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCurrentExecutionTarget((undefined *)pDVar2);
    pDVar2 = GetDMScriptRoot();
    puVar3 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x88),puVar3,
                          managername,key);
    bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      *(float *)(puVar3 + 0x24) = velocitydispersion;
    }
  }
  return;
}


// --- MyGameObjectPFXVelocityMode  @0064b878  body=96  c=0/6 ---
//   callees: FUN_007609a4, FUN_00888a9c, GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetGameObject, _System_IsClass


/* DWS-native: procedure MyGameObjectPFXVelocityMode(const managername: String; const key: String;
   const velocitymode: String) */

void __stdcall MyGameObjectPFXVelocityMode(char *managername,char *key,char *velocitymode)

{
  bool bVar1;
  undefined1 uVar2;
  DMScriptRoot *pDVar3;
  undefined *puVar4;
  
  pDVar3 = GetDMScriptRoot();
  bVar1 = IsCurrentExecutionTargetGameObject((undefined *)pDVar3);
  if (bVar1) {
    pDVar3 = GetDMScriptRoot();
    puVar4 = GetCurrentExecutionTarget((undefined *)pDVar3);
    pDVar3 = GetDMScriptRoot();
    puVar4 = (undefined *)
             FUN_007609a4(*(undefined4 *)(*(int *)&pDVar3->submanager->field_0x50 + 0x88),puVar4,
                          managername,key);
    bVar1 = _System_IsClass(puVar4,(undefined *)&PTR_FUN_00887d60);
    if (bVar1) {
      uVar2 = FUN_00888a9c(velocitymode,0);
      puVar4[0x30] = uVar2;
    }
  }
  return;
}


