// =============================================================== //
// Bucket: effect
// Functions: 18
// =============================================================== //
//
// Table of contents:
//   EffectClear                                                  @ 006ddf5c  body=51, c=0/5
//   EffectClearRequested                                         @ 006ddf90  body=101, c=0/7
//   EffectCreate                                                 @ 006dddd4  body=157, c=0/7
//   EffectCreateWithKey                                          @ 006dde74  body=230, c=0/9
//   EffectFireFXInit                                             @ 006e047c  body=33, c=0/2
//   EffectFireFXIsotropicExplosion                               @ 006e04a0  body=66, c=0/2
//   EffectFireFXRingExplosion                                    @ 006e04e4  body=117, c=0/3
//   EffectHighlightGetOrCreate                                   @ 006e06f0  body=264, c=0/11
//   EffectHighlightRemove                                        @ 006e0808  body=175, c=0/10
//   EffectSourcePFXBurst                                         @ 006e0398  body=37, c=0/2
//   EffectSourcePFXIsotropicExplosion                            @ 006e03c0  body=43, c=0/2
//   EffectSourcePFXRingExplosion                                 @ 006e03ec  body=43, c=0/2
//   EffectSourcePFXRingExplosionXY                               @ 006e0418  body=97, c=0/3
//   GetEffectByClassName                                         @ 006ddff8  body=94, c=0/7
//   GetEffectByIndex                                             @ 006de0bc  body=86, c=0/5
//   GetEffectByKey                                               @ 006de058  body=98, c=0/6
//   GetEffectCount                                               @ 006de114  body=53, c=0/4
//   IsEffect                                                     @ 006de55c  body=33, c=0/1
//
// =============================================================== //

// --- EffectClear  @006ddf5c  body=51  c=0/5 ---
//   callees: BehaviourListClear, FUN_004cc430, FUN_004cc458, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure EffectClear(gohnd: Integer) */

void __stdcall EffectClear(int gohnd)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined *self;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    cVar1 = FUN_004cc458(pTVar2);
    if (cVar1 != '\0') {
      self = (undefined *)FUN_004cc430(pTVar2);
      BehaviourListClear(self);
    }
  }
  return;
}


// --- EffectClearRequested  @006ddf90  body=101  c=0/7 ---
//   callees: FUN_004cc430, FUN_004cc458, FUN_004ccca0, FUN_00828728, GetDMScriptRoot, GetSoundManager, ValidateGameObjectHandle


/* DWS-native: procedure EffectClearRequested(gohnd: Integer) */

void __stdcall EffectClearRequested(int gohnd)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  int iVar4;
  undefined4 uVar5;
  undefined *puVar6;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohnd);
  if (pTVar3 != (TGameObject *)0x0) {
    cVar1 = FUN_004cc458(pTVar3);
    if (cVar1 != '\0') {
      iVar4 = FUN_004cc430(pTVar3);
      iVar4 = *(int *)(iVar4 + 0xc) + -1;
      if (-1 < iVar4) {
        do {
          uVar5 = FUN_004cc430(pTVar3);
          uVar5 = FUN_004ccca0(uVar5,iVar4);
          pDVar2 = GetDMScriptRoot();
          puVar6 = GetSoundManager((undefined *)pDVar2->submanager);
          FUN_00828728(puVar6,uVar5);
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
    }
  }
  return;
}


// --- EffectCreate  @006dddd4  body=157  c=0/7 ---
//   callees: BehaviourClassByName, BehaviourListAdd, FUN_004c4a74, FUN_004cc430, GetDMScriptRoot, ValidateGameObjectHandle, thunk_FUN_004047b0


/* DWS-native: function EffectCreate(gohnd: Integer; const classname: String; uniq: Boolean;
   usecurrentparser: Boolean): Integer */

int __stdcall EffectCreate(int gohnd,char *classname,bool uniq,bool usecurrentparser)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *behaviour;
  int *piVar4;
  undefined4 uVar5;
  int *list;
  
  list = (int *)0x0;
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohnd);
  if (pTVar3 != (TGameObject *)0x0) {
    behaviour = BehaviourClassByName(classname);
    if (behaviour != (undefined *)0x0) {
      cVar1 = thunk_FUN_004047b0(behaviour,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (uniq) {
          list = (int *)FUN_004cc430(pTVar3);
          BehaviourListAdd((undefined *)list,behaviour);
        }
        else {
          piVar4 = (int *)FUN_004cc430(pTVar3);
          cVar1 = (**(code **)(*piVar4 + 0x18))(piVar4,behaviour);
          if (cVar1 != '\0') {
            uVar5 = FUN_004cc430(pTVar3);
            list = (int *)FUN_004c4a74(uVar5,behaviour);
          }
        }
        if (list != (int *)0x0) {
          if (usecurrentparser) {
            pDVar2 = GetDMScriptRoot();
            (**(code **)(*list + 0x68))(list,*(undefined4 *)&pDVar2->field_0x74);
          }
          (**(code **)(*list + 0x70))();
        }
      }
    }
  }
  return (int)list;
}


// --- EffectCreateWithKey  @006dde74  body=230  c=0/9 ---
//   callees: BehaviourClassByName, BehaviourListAdd, FUN_004c4a74, FUN_004c4c38, FUN_004cc430, FUN_004ccca0, GetDMScriptRoot, ValidateGameObjectHandle, ... +1 more


/* DWS-native: function EffectCreateWithKey(gohnd: Integer; const classname, key: String;
   usecurrentparser: Boolean): Integer */

int __stdcall EffectCreateWithKey(int gohnd,char *classname,char *key,bool usecurrentparser)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined *behaviour;
  undefined4 uVar4;
  int iVar5;
  int *piVar6;
  int *list;
  
  list = (int *)0x0;
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohnd);
  if (pTVar3 != (TGameObject *)0x0) {
    behaviour = BehaviourClassByName(classname);
    if (behaviour != (undefined *)0x0) {
      cVar1 = thunk_FUN_004047b0(behaviour,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (key == (char *)0x0) {
          list = (int *)FUN_004cc430(pTVar3);
          BehaviourListAdd((undefined *)list,behaviour);
        }
        else {
          uVar4 = FUN_004cc430(pTVar3);
          iVar5 = FUN_004c4c38(uVar4,key,behaviour);
          if (iVar5 < 0) {
            piVar6 = (int *)FUN_004cc430(pTVar3);
            cVar1 = (**(code **)(*piVar6 + 0x18))(piVar6,behaviour);
            if (cVar1 != '\0') {
              uVar4 = FUN_004cc430(pTVar3);
              list = (int *)FUN_004c4a74(uVar4,behaviour);
              if (list != (int *)0x0) {
                (**(code **)(*list + 0xc))(list,key);
              }
            }
          }
          else {
            uVar4 = FUN_004cc430(pTVar3);
            list = (int *)FUN_004ccca0(uVar4,iVar5);
          }
        }
        if (list != (int *)0x0) {
          if (usecurrentparser) {
            pDVar2 = GetDMScriptRoot();
            (**(code **)(*list + 0x68))(list,*(undefined4 *)&pDVar2->field_0x74);
          }
          (**(code **)(*list + 0x70))();
        }
      }
    }
  }
  return (int)list;
}


// --- EffectFireFXInit  @006e047c  body=33  c=0/2 ---
//   callees: FUN_006d875c, FUN_00885940


/* DWS-native: procedure EffectFireFXInit(const effect: Integer) */

void __stdcall EffectFireFXInit(int effect)

{
  int iVar1;
  
  iVar1 = FUN_006d875c(effect);
  if ((iVar1 != 0) && (*(int *)(iVar1 + 0x10) != 0)) {
    FUN_00885940(*(undefined4 *)(iVar1 + 0x10));
  }
  return;
}


// --- EffectFireFXIsotropicExplosion  @006e04a0  body=66  c=0/2 ---
//   callees: FUN_006d875c, FUN_00885958


/* DWS-native: procedure EffectFireFXIsotropicExplosion(const effect: Integer; mininitialspeed,
   maxinitialspeed, lifeboostfactor: Float; nbparticles: Integer) */

void __stdcall
EffectFireFXIsotropicExplosion
          (int effect,float mininitialspeed,float maxinitialspeed,float lifeboostfactor,
          int nbparticles)

{
  int iVar1;
  
  iVar1 = FUN_006d875c(effect);
  if ((((iVar1 != 0) && (*(int *)(iVar1 + 0x10) != 0)) && (*(int *)(iVar1 + 4) != 0)) &&
     (*(int *)(*(int *)(iVar1 + 4) + 4) != 0)) {
    FUN_00885958(*(undefined4 *)(iVar1 + 0x10),*(undefined4 *)(*(int *)(iVar1 + 4) + 4),nbparticles,
                 lifeboostfactor,maxinitialspeed,mininitialspeed);
  }
  return;
}


// --- EffectFireFXRingExplosion  @006e04e4  body=117  c=0/3 ---
//   callees: FUN_006d875c, FUN_00885ae4, _Vector_Init3Reversed


/* DWS-native: procedure EffectFireFXRingExplosion(const effect: Integer; mininitialspeed,
   maxinitialspeed, lifeboostfactor: Float; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx,
   ringyvectory, ringyvectorz: Float; nbparticles: Integer) */

void __stdcall
EffectFireFXRingExplosion
          (int effect,float mininitialspeed,float maxinitialspeed,float lifeboostfactor,
          float ringxvectorx,float ringxvectory,float ringxvectorz,float ringyvectorx,
          float ringyvectory,float ringyvectorz,int nbparticles)

{
  int iVar1;
  undefined1 *puVar2;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  iVar1 = FUN_006d875c(effect);
  if ((((iVar1 != 0) && (*(int *)(iVar1 + 0x10) != 0)) && (*(int *)(iVar1 + 4) != 0)) &&
     (*(int *)(*(int *)(iVar1 + 4) + 4) != 0)) {
    _Vector_Init3Reversed(local_10);
    puVar2 = local_10;
    _Vector_Init3Reversed(local_1c);
    FUN_00885ae4(*(undefined4 *)(iVar1 + 0x10),*(undefined4 *)(*(int *)(iVar1 + 4) + 4),local_1c,
                 nbparticles,puVar2,lifeboostfactor,maxinitialspeed,mininitialspeed);
  }
  return;
}


// --- EffectHighlightGetOrCreate  @006e06f0  body=264  c=0/11 ---
//   callees: BehaviourListAdd, FUN_004c4a74, FUN_004c4c38, FUN_004cc430, FUN_004ccca0, FUN_006d8050, GetDMScriptRoot, GetUIRootManager, ... +3 more


/* DWS-native: function EffectHighlightGetOrCreate(hnd: Integer; key: String; visible: Boolean; mat:
   String): Integer */

int __stdcall EffectHighlightGetOrCreate(int hnd,char *key,bool visible,char *mat)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  undefined4 uVar4;
  int iVar5;
  int *piVar6;
  undefined *puVar7;
  char *pcVar8;
  int *list;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = (undefined1 *)0x6e06fe;
  _System_LStrAddRef(key);
  puStack_14 = (undefined1 *)0x6e0706;
  _System_LStrAddRef(mat);
  puStack_18 = &LAB_006e07f8;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  list = (int *)0x0;
  puStack_14 = &stack0xfffffffc;
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,hnd);
  if (pTVar3 != (TGameObject *)0x0) {
    if (key == (char *)0x0) {
      list = (int *)FUN_004cc430(pTVar3);
      BehaviourListAdd((undefined *)list,(undefined *)&PTR_FUN_006c8ff8);
    }
    else {
      uVar4 = FUN_004cc430(pTVar3);
      iVar5 = FUN_004c4c38(uVar4,key,&PTR_FUN_006c8ff8);
      if (iVar5 < 0) {
        piVar6 = (int *)FUN_004cc430(pTVar3);
        cVar1 = (**(code **)(*piVar6 + 0x18))(piVar6,&PTR_FUN_006c8ff8);
        if (cVar1 != '\0') {
          uVar4 = FUN_004cc430(pTVar3);
          list = (int *)FUN_004c4a74(uVar4,&PTR_FUN_006c8ff8);
          if (list != (int *)0x0) {
            (**(code **)(*list + 0xc))(list,key);
          }
        }
      }
      else {
        uVar4 = FUN_004cc430(pTVar3);
        list = (int *)FUN_004ccca0(uVar4,iVar5);
      }
    }
    if (list != (int *)0x0) {
      pDVar2 = GetDMScriptRoot();
      puVar7 = GetUIRootManager((undefined *)pDVar2->submanager);
      list[4] = *(int *)(puVar7 + 0xec);
      FUN_006d8050(list,mat);
      *(bool *)(list + 6) = visible;
    }
  }
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006e07ff;
  puStack_18 = (undefined1 *)0x6e07ef;
  _System_LStrClr(&key);
  puStack_18 = (undefined1 *)0x6e07f7;
  pcVar8 = _System_LStrClr(&mat);
  return (int)pcVar8;
}


// --- EffectHighlightRemove  @006e0808  body=175  c=0/10 ---
//   callees: BehaviourListFindByClass, FUN_004c4c38, FUN_004cc430, FUN_004ccca0, FUN_005d9eb0, GetDMScriptRoot, GetUIRootManager, ValidateGameObjectHandle, ... +2 more


/* DWS-native: procedure EffectHighlightRemove(hnd: Integer; key: String) */

void __stdcall EffectHighlightRemove(int hnd,char *key)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined4 uVar3;
  int iVar4;
  undefined *puVar5;
  undefined *puVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = (undefined1 *)0x6e0816;
  _System_LStrAddRef(key);
  puStack_18 = &LAB_006e08b7;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  puVar6 = (undefined *)0x0;
  puStack_14 = &stack0xfffffffc;
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,hnd);
  if (pTVar2 != (TGameObject *)0x0) {
    if (key == (char *)0x0) {
      puVar6 = (undefined *)FUN_004cc430(pTVar2);
      puVar6 = BehaviourListFindByClass(puVar6,(undefined *)&PTR_FUN_006c8ff8);
    }
    else {
      uVar3 = FUN_004cc430(pTVar2);
      iVar4 = FUN_004c4c38(uVar3,key,&PTR_FUN_006c8ff8);
      if (-1 < iVar4) {
        uVar3 = FUN_004cc430(pTVar2);
        puVar6 = (undefined *)FUN_004ccca0(uVar3,iVar4);
      }
    }
    if (puVar6 != (undefined *)0x0) {
      pDVar1 = GetDMScriptRoot();
      puVar5 = GetUIRootManager((undefined *)pDVar1->submanager);
      FUN_005d9eb0(*(undefined4 *)(puVar5 + 0xec),pTVar2,*(undefined4 *)(puVar6 + 0x14));
    }
  }
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006e08be;
  puStack_18 = (undefined1 *)0x6e08b6;
  _System_LStrClr(&key);
  return;
}


// --- EffectSourcePFXBurst  @006e0398  body=37  c=0/2 ---
//   callees: FUN_006d8714, FUN_0088a3f4


/* DWS-native: procedure EffectSourcePFXBurst(const effect: Integer; time: Float; nb: Integer) */

void __stdcall EffectSourcePFXBurst(int effect,float time,int nb)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = FUN_006d8714(effect);
  if (iVar1 != 0) {
    FUN_0088a3f4(iVar1,nb,extraout_ECX,(double)time);
  }
  return;
}


// --- EffectSourcePFXIsotropicExplosion  @006e03c0  body=43  c=0/2 ---
//   callees: FUN_006d8714, FUN_0088a56c


/* DWS-native: procedure EffectSourcePFXIsotropicExplosion(const effect: Integer; time: Float;
   mininitialspeed, maxinitialspeed: Float; nbparticles: Integer) */

void __stdcall
EffectSourcePFXIsotropicExplosion
          (int effect,float time,float mininitialspeed,float maxinitialspeed,int nbparticles)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = FUN_006d8714(effect);
  if (iVar1 != 0) {
    FUN_0088a56c(iVar1,nbparticles,extraout_ECX,maxinitialspeed,mininitialspeed,(double)time);
  }
  return;
}


// --- EffectSourcePFXRingExplosion  @006e03ec  body=43  c=0/2 ---
//   callees: FUN_006d8714, FUN_0088a694


/* DWS-native: procedure EffectSourcePFXRingExplosion(const effect: Integer; time: Float;
   mininitialspeed, maxinitialspeed: Float; nbparticles: Integer) */

void __stdcall
EffectSourcePFXRingExplosion
          (int effect,float time,float mininitialspeed,float maxinitialspeed,int nbparticles)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = FUN_006d8714(effect);
  if (iVar1 != 0) {
    FUN_0088a694(iVar1,nbparticles,extraout_ECX,maxinitialspeed,mininitialspeed,(double)time);
  }
  return;
}


// --- EffectSourcePFXRingExplosionXY  @006e0418  body=97  c=0/3 ---
//   callees: FUN_006d8714, FUN_0088a82c, _Vector_Init3Reversed


/* DWS-native: procedure EffectSourcePFXRingExplosionXY(const effect: Integer; time: Float;
   mininitialspeed, maxinitialspeed: Float; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx,
   ringyvectory, ringyvectorz: Float; nbparticles: Integer) */

void __stdcall
EffectSourcePFXRingExplosionXY
          (int effect,float time,float mininitialspeed,float maxinitialspeed,float ringxvectorx,
          float ringxvectory,float ringxvectorz,float ringyvectorx,float ringyvectory,
          float ringyvectorz,int nbparticles)

{
  int iVar1;
  double dVar2;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  iVar1 = FUN_006d8714(effect);
  if (iVar1 != 0) {
    dVar2 = (double)time;
    _Vector_Init3Reversed(local_10);
    _Vector_Init3Reversed(local_1c);
    FUN_0088a82c(iVar1,local_1c,local_10,nbparticles,maxinitialspeed,mininitialspeed,dVar2);
  }
  return;
}


// --- GetEffectByClassName  @006ddff8  body=94  c=0/7 ---
//   callees: BehaviourClassByName, BehaviourListFindByClass, FUN_004cc430, FUN_004cc458, GetDMScriptRoot, ValidateGameObjectHandle, thunk_FUN_004047b0


/* DWS-native: function GetEffectByClassName(gohnd: Integer; const classname: String): Integer */

int __stdcall GetEffectByClassName(int gohnd,char *classname)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined *classref;
  undefined *puVar3;
  
  puVar3 = (undefined *)0x0;
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    cVar1 = FUN_004cc458(pTVar2);
    if (cVar1 != '\0') {
      classref = BehaviourClassByName(classname);
      if (classref != (undefined *)0x0) {
        cVar1 = thunk_FUN_004047b0(classref,&PTR_FUN_004c66f8);
        if (cVar1 != '\0') {
          puVar3 = (undefined *)FUN_004cc430(pTVar2);
          puVar3 = BehaviourListFindByClass(puVar3,classref);
        }
      }
    }
  }
  return (int)puVar3;
}


// --- GetEffectByIndex  @006de0bc  body=86  c=0/5 ---
//   callees: FUN_004cc430, FUN_004cc458, FUN_004ccca0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetEffectByIndex(gohnd: Integer; const index: Integer): Integer */

int __stdcall GetEffectByIndex(int gohnd,int index)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined4 uVar3;
  int iVar4;
  
  iVar4 = 0;
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar2 != (TGameObject *)0x0) && (cVar1 = FUN_004cc458(pTVar2), cVar1 != '\0')) {
    if ((index < 0) || (iVar4 = FUN_004cc430(pTVar2), *(int *)(iVar4 + 0xc) <= index)) {
      iVar4 = 0;
    }
    else {
      uVar3 = FUN_004cc430(pTVar2);
      iVar4 = FUN_004ccca0(uVar3,index);
    }
  }
  return iVar4;
}


// --- GetEffectByKey  @006de058  body=98  c=0/6 ---
//   callees: FUN_004c4bf0, FUN_004cc430, FUN_004cc458, FUN_004ccca0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetEffectByKey(gohnd: Integer; const key: String): Integer */

int __stdcall GetEffectByKey(int gohnd,char *key)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  iVar5 = 0;
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar2 != (TGameObject *)0x0) && (cVar1 = FUN_004cc458(pTVar2), cVar1 != '\0')) {
    uVar3 = FUN_004cc430(pTVar2);
    iVar5 = FUN_004c4bf0(uVar3,key);
    if ((iVar5 < 0) || (iVar4 = FUN_004cc430(pTVar2), *(int *)(iVar4 + 0xc) <= iVar5)) {
      iVar5 = 0;
    }
    else {
      uVar3 = FUN_004cc430(pTVar2);
      iVar5 = FUN_004ccca0(uVar3,iVar5);
    }
  }
  return iVar5;
}


// --- GetEffectCount  @006de114  body=53  c=0/4 ---
//   callees: FUN_004cc430, FUN_004cc458, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetEffectCount(gohnd: Integer): Integer */

int __stdcall GetEffectCount(int gohnd)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  int iVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar2 != (TGameObject *)0x0) && (cVar1 = FUN_004cc458(pTVar2), cVar1 != '\0')) {
    iVar3 = FUN_004cc430(pTVar2);
    return *(int *)(iVar3 + 0xc);
  }
  return 0;
}


// --- IsEffect  @006de55c  body=33  c=0/1 ---
//   callees: FUN_006d8834


/* DWS-native: function IsEffect(handle: Integer): Boolean */

bool __stdcall IsEffect(int handle)

{
  int iVar1;
  
  if ((handle != 0) && (iVar1 = FUN_006d8834(handle), iVar1 != 0)) {
    return true;
  }
  return false;
}


