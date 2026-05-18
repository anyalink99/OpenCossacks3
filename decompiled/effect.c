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
//   callees: FUN_004c4b00, FUN_004cc430, FUN_004cc458, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure EffectClear(gohnd: Integer) */

void __stdcall EffectClear(int gohnd)

{
  char cVar1;
  undefined *root;
  int iVar2;
  
  root = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(root,gohnd);
  if (iVar2 != 0) {
    cVar1 = FUN_004cc458(iVar2);
    if (cVar1 != '\0') {
      FUN_004cc430(iVar2);
      FUN_004c4b00();
    }
  }
  return;
}


// --- EffectClearRequested  @006ddf90  body=101  c=0/7 ---
//   callees: FUN_004cc430, FUN_004cc458, FUN_004ccca0, FUN_00710238, FUN_00828728, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure EffectClearRequested(gohnd: Integer) */

void __stdcall EffectClearRequested(int gohnd)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(puVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_004cc458(iVar3);
    if (cVar1 != '\0') {
      iVar4 = FUN_004cc430(iVar3);
      iVar4 = *(int *)(iVar4 + 0xc) + -1;
      if (-1 < iVar4) {
        do {
          uVar5 = FUN_004cc430(iVar3);
          uVar5 = FUN_004ccca0(uVar5,iVar4);
          puVar2 = GetDMScriptRoot();
          uVar6 = FUN_00710238(*(undefined4 *)(puVar2 + 0x4c));
          FUN_00828728(uVar6,uVar5);
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
    }
  }
  return;
}


// --- EffectCreate  @006dddd4  body=157  c=0/7 ---
//   callees: FUN_004c4254, FUN_004c4a74, FUN_004c4a80, FUN_004cc430, GetDMScriptRoot, ValidateGameObjectHandle, thunk_FUN_004047b0


/* DWS-native: function EffectCreate(gohnd: Integer; const classname: String; uniq: Boolean;
   usecurrentparser: Boolean): Integer */

int __stdcall EffectCreate(int gohnd,char *classname,bool uniq,bool usecurrentparser)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  int *piVar6;
  int *piVar7;
  
  piVar7 = (int *)0x0;
  puVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(puVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = FUN_004c4254(classname);
    if (iVar4 != 0) {
      cVar1 = thunk_FUN_004047b0(iVar4,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (uniq) {
          uVar5 = FUN_004cc430(iVar3);
          piVar7 = (int *)FUN_004c4a80(uVar5,iVar4);
        }
        else {
          piVar6 = (int *)FUN_004cc430(iVar3);
          cVar1 = (**(code **)(*piVar6 + 0x18))(piVar6,iVar4);
          if (cVar1 != '\0') {
            uVar5 = FUN_004cc430(iVar3);
            piVar7 = (int *)FUN_004c4a74(uVar5,iVar4);
          }
        }
        if (piVar7 != (int *)0x0) {
          if (usecurrentparser) {
            puVar2 = GetDMScriptRoot();
            (**(code **)(*piVar7 + 0x68))(piVar7,*(undefined4 *)(puVar2 + 0x74));
          }
          (**(code **)(*piVar7 + 0x70))();
        }
      }
    }
  }
  return (int)piVar7;
}


// --- EffectCreateWithKey  @006dde74  body=230  c=0/9 ---
//   callees: FUN_004c4254, FUN_004c4a74, FUN_004c4a80, FUN_004c4c38, FUN_004cc430, FUN_004ccca0, GetDMScriptRoot, ValidateGameObjectHandle, ... +1 more


/* DWS-native: function EffectCreateWithKey(gohnd: Integer; const classname, key: String;
   usecurrentparser: Boolean): Integer */

int __stdcall EffectCreateWithKey(int gohnd,char *classname,char *key,bool usecurrentparser)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  int *piVar7;
  int *piVar8;
  
  piVar8 = (int *)0x0;
  puVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(puVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = FUN_004c4254(classname);
    if (iVar4 != 0) {
      cVar1 = thunk_FUN_004047b0(iVar4,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (key == (char *)0x0) {
          uVar5 = FUN_004cc430(iVar3);
          piVar8 = (int *)FUN_004c4a80(uVar5,iVar4);
        }
        else {
          uVar5 = FUN_004cc430(iVar3);
          iVar6 = FUN_004c4c38(uVar5,key,iVar4);
          if (iVar6 < 0) {
            piVar7 = (int *)FUN_004cc430(iVar3);
            cVar1 = (**(code **)(*piVar7 + 0x18))(piVar7,iVar4);
            if (cVar1 != '\0') {
              uVar5 = FUN_004cc430(iVar3);
              piVar8 = (int *)FUN_004c4a74(uVar5,iVar4);
              if (piVar8 != (int *)0x0) {
                (**(code **)(*piVar8 + 0xc))(piVar8,key);
              }
            }
          }
          else {
            uVar5 = FUN_004cc430(iVar3);
            piVar8 = (int *)FUN_004ccca0(uVar5,iVar6);
          }
        }
        if (piVar8 != (int *)0x0) {
          if (usecurrentparser) {
            puVar2 = GetDMScriptRoot();
            (**(code **)(*piVar8 + 0x68))(piVar8,*(undefined4 *)(puVar2 + 0x74));
          }
          (**(code **)(*piVar8 + 0x70))();
        }
      }
    }
  }
  return (int)piVar8;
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
//   callees: FUN_004a2144, FUN_006d875c, FUN_00885ae4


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
    FUN_004a2144(local_10);
    puVar2 = local_10;
    FUN_004a2144(local_1c);
    FUN_00885ae4(*(undefined4 *)(iVar1 + 0x10),*(undefined4 *)(*(int *)(iVar1 + 4) + 4),local_1c,
                 nbparticles,puVar2,lifeboostfactor,maxinitialspeed,mininitialspeed);
  }
  return;
}


// --- EffectHighlightGetOrCreate  @006e06f0  body=264  c=0/11 ---
//   callees: FUN_004058b0, FUN_004c4a74, FUN_004c4a80, FUN_004c4c38, FUN_004cc430, FUN_004ccca0, FUN_006d8050, FUN_007101f0, ... +3 more


/* DWS-native: function EffectHighlightGetOrCreate(hnd: Integer; key: String; visible: Boolean; mat:
   String): Integer */

int __stdcall EffectHighlightGetOrCreate(int hnd,char *key,bool visible,char *mat)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int *piVar6;
  char *pcVar7;
  int *piVar8;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = (undefined1 *)0x6e06fe;
  FUN_004058b0(key);
  puStack_14 = (undefined1 *)0x6e0706;
  FUN_004058b0(mat);
  puStack_18 = &LAB_006e07f8;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  piVar8 = (int *)0x0;
  puStack_14 = &stack0xfffffffc;
  puVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(puVar2,hnd);
  if (iVar3 != 0) {
    if (key == (char *)0x0) {
      uVar4 = FUN_004cc430(iVar3);
      piVar8 = (int *)FUN_004c4a80(uVar4,&PTR_FUN_006c8ff8);
    }
    else {
      uVar4 = FUN_004cc430(iVar3);
      iVar5 = FUN_004c4c38(uVar4,key,&PTR_FUN_006c8ff8);
      if (iVar5 < 0) {
        piVar6 = (int *)FUN_004cc430(iVar3);
        cVar1 = (**(code **)(*piVar6 + 0x18))(piVar6,&PTR_FUN_006c8ff8);
        if (cVar1 != '\0') {
          uVar4 = FUN_004cc430(iVar3);
          piVar8 = (int *)FUN_004c4a74(uVar4,&PTR_FUN_006c8ff8);
          if (piVar8 != (int *)0x0) {
            (**(code **)(*piVar8 + 0xc))(piVar8,key);
          }
        }
      }
      else {
        uVar4 = FUN_004cc430(iVar3);
        piVar8 = (int *)FUN_004ccca0(uVar4,iVar5);
      }
    }
    if (piVar8 != (int *)0x0) {
      puVar2 = GetDMScriptRoot();
      iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
      piVar8[4] = *(int *)(iVar3 + 0xec);
      FUN_006d8050(piVar8,mat);
      *(bool *)(piVar8 + 6) = visible;
    }
  }
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006e07ff;
  puStack_18 = (undefined1 *)0x6e07ef;
  _System_LStrClr(&key);
  puStack_18 = (undefined1 *)0x6e07f7;
  pcVar7 = _System_LStrClr(&mat);
  return (int)pcVar7;
}


// --- EffectHighlightRemove  @006e0808  body=175  c=0/10 ---
//   callees: FUN_004058b0, FUN_004c4ba0, FUN_004c4c38, FUN_004cc430, FUN_004ccca0, FUN_005d9eb0, FUN_007101f0, GetDMScriptRoot, ... +2 more


/* DWS-native: procedure EffectHighlightRemove(hnd: Integer; key: String) */

void __stdcall EffectHighlightRemove(int hnd,char *key)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = (undefined1 *)0x6e0816;
  FUN_004058b0(key);
  puStack_18 = &LAB_006e08b7;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar5 = 0;
  puStack_14 = &stack0xfffffffc;
  puVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(puVar1,hnd);
  if (iVar2 != 0) {
    if (key == (char *)0x0) {
      uVar3 = FUN_004cc430(iVar2);
      iVar5 = FUN_004c4ba0(uVar3,&PTR_FUN_006c8ff8);
    }
    else {
      uVar3 = FUN_004cc430(iVar2);
      iVar4 = FUN_004c4c38(uVar3,key,&PTR_FUN_006c8ff8);
      if (-1 < iVar4) {
        uVar3 = FUN_004cc430(iVar2);
        iVar5 = FUN_004ccca0(uVar3,iVar4);
      }
    }
    if (iVar5 != 0) {
      puVar1 = GetDMScriptRoot();
      iVar4 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
      FUN_005d9eb0(*(undefined4 *)(iVar4 + 0xec),iVar2,*(undefined4 *)(iVar5 + 0x14));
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
//   callees: FUN_004a2144, FUN_006d8714, FUN_0088a82c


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
    FUN_004a2144(local_10);
    FUN_004a2144(local_1c);
    FUN_0088a82c(iVar1,local_1c,local_10,nbparticles,maxinitialspeed,mininitialspeed,dVar2);
  }
  return;
}


// --- GetEffectByClassName  @006ddff8  body=94  c=0/7 ---
//   callees: FUN_004c4254, FUN_004c4ba0, FUN_004cc430, FUN_004cc458, GetDMScriptRoot, ValidateGameObjectHandle, thunk_FUN_004047b0


/* DWS-native: function GetEffectByClassName(gohnd: Integer; const classname: String): Integer */

int __stdcall GetEffectByClassName(int gohnd,char *classname)

{
  char cVar1;
  undefined *root;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  
  iVar5 = 0;
  root = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(root,gohnd);
  if (iVar2 != 0) {
    cVar1 = FUN_004cc458(iVar2);
    if (cVar1 != '\0') {
      iVar3 = FUN_004c4254(classname);
      if (iVar3 != 0) {
        cVar1 = thunk_FUN_004047b0(iVar3,&PTR_FUN_004c66f8);
        if (cVar1 != '\0') {
          uVar4 = FUN_004cc430(iVar2);
          iVar5 = FUN_004c4ba0(uVar4,iVar3);
        }
      }
    }
  }
  return iVar5;
}


// --- GetEffectByIndex  @006de0bc  body=86  c=0/5 ---
//   callees: FUN_004cc430, FUN_004cc458, FUN_004ccca0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetEffectByIndex(gohnd: Integer; const index: Integer): Integer */

int __stdcall GetEffectByIndex(int gohnd,int index)

{
  char cVar1;
  undefined *root;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  
  iVar4 = 0;
  root = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar2 != 0) && (cVar1 = FUN_004cc458(iVar2), cVar1 != '\0')) {
    if ((index < 0) || (iVar4 = FUN_004cc430(iVar2), *(int *)(iVar4 + 0xc) <= index)) {
      iVar4 = 0;
    }
    else {
      uVar3 = FUN_004cc430(iVar2);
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
  undefined *root;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  iVar5 = 0;
  root = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar2 != 0) && (cVar1 = FUN_004cc458(iVar2), cVar1 != '\0')) {
    uVar3 = FUN_004cc430(iVar2);
    iVar5 = FUN_004c4bf0(uVar3,key);
    if ((iVar5 < 0) || (iVar4 = FUN_004cc430(iVar2), *(int *)(iVar4 + 0xc) <= iVar5)) {
      iVar5 = 0;
    }
    else {
      uVar3 = FUN_004cc430(iVar2);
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
  undefined *root;
  int iVar2;
  
  root = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar2 != 0) && (cVar1 = FUN_004cc458(iVar2), cVar1 != '\0')) {
    iVar2 = FUN_004cc430(iVar2);
    return *(int *)(iVar2 + 0xc);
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


