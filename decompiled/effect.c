// =============================================================== //
// Bucket: effect
// Functions: 18
// =============================================================== //
//
// Table of contents:
//   EffectClear                                                  @ 006ddf5c  body=51, callers=0
//   EffectClearRequested                                         @ 006ddf90  body=101, callers=0
//   EffectCreate                                                 @ 006dddd4  body=157, callers=0
//   EffectCreateWithKey                                          @ 006dde74  body=230, callers=0
//   EffectFireFXInit                                             @ 006e047c  body=33, callers=0
//   EffectFireFXIsotropicExplosion                               @ 006e04a0  body=66, callers=0
//   EffectFireFXRingExplosion                                    @ 006e04e4  body=117, callers=0
//   EffectHighlightGetOrCreate                                   @ 006e06f0  body=264, callers=0
//   EffectHighlightRemove                                        @ 006e0808  body=175, callers=0
//   EffectSourcePFXBurst                                         @ 006e0398  body=37, callers=0
//   EffectSourcePFXIsotropicExplosion                            @ 006e03c0  body=43, callers=0
//   EffectSourcePFXRingExplosion                                 @ 006e03ec  body=43, callers=0
//   EffectSourcePFXRingExplosionXY                               @ 006e0418  body=97, callers=0
//   GetEffectByClassName                                         @ 006ddff8  body=94, callers=0
//   GetEffectByIndex                                             @ 006de0bc  body=86, callers=0
//   GetEffectByKey                                               @ 006de058  body=98, callers=0
//   GetEffectCount                                               @ 006de114  body=53, callers=0
//   IsEffect                                                     @ 006de55c  body=33, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006ddf5c
// name:      EffectClear
// signature: DWS-native: procedure EffectClear(gohnd: Integer)
// body_size: 51
// callers (0): (none)
// callees (5): FUN_004c4b00, FUN_004cc430, FUN_004cc458, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EffectClear(gohnd: Integer) */

void __stdcall EffectClear(int gohnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_004cc458(iVar3);
    if (cVar1 != '\0') {
      FUN_004cc430(iVar3);
      FUN_004c4b00();
    }
  }
  return;
}


// ====================================================================== //
// addr:      006ddf90
// name:      EffectClearRequested
// signature: DWS-native: procedure EffectClearRequested(gohnd: Integer)
// body_size: 101
// callers (0): (none)
// callees (7): FUN_004cc430, FUN_004cc458, FUN_004ccca0, FUN_00706090, FUN_00710238, FUN_00828728, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EffectClearRequested(gohnd: Integer) */

void __stdcall EffectClearRequested(int gohnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_004cc458(iVar3);
    if (cVar1 != '\0') {
      iVar4 = FUN_004cc430(iVar3);
      iVar4 = *(int *)(iVar4 + 0xc) + -1;
      if (-1 < iVar4) {
        do {
          uVar2 = FUN_004cc430(iVar3);
          uVar2 = FUN_004ccca0(uVar2,iVar4);
          iVar5 = GetDMScriptRoot();
          uVar6 = FUN_00710238(*(undefined4 *)(iVar5 + 0x4c));
          FUN_00828728(uVar6,uVar2);
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006dddd4
// name:      EffectCreate
// signature: DWS-native: function EffectCreate(gohnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer
// body_size: 157
// callers (0): (none)
// callees (7): FUN_004c4254, FUN_004c4a74, FUN_004c4a80, FUN_004cc430, FUN_00706090, GetDMScriptRoot, thunk_FUN_004047b0
// ====================================================================== //


/* DWS-native: function EffectCreate(gohnd: Integer; const classname: String; uniq: Boolean;
   usecurrentparser: Boolean): Integer */

int __stdcall EffectCreate(int gohnd,char *classname,bool uniq,bool usecurrentparser)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  int *piVar6;
  
  piVar6 = (int *)0x0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = FUN_004c4254(classname);
    if (iVar4 != 0) {
      cVar1 = thunk_FUN_004047b0(iVar4,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (uniq) {
          uVar2 = FUN_004cc430(iVar3);
          piVar6 = (int *)FUN_004c4a80(uVar2,iVar4);
        }
        else {
          piVar5 = (int *)FUN_004cc430(iVar3);
          cVar1 = (**(code **)(*piVar5 + 0x18))(piVar5,iVar4);
          if (cVar1 != '\0') {
            uVar2 = FUN_004cc430(iVar3);
            piVar6 = (int *)FUN_004c4a74(uVar2,iVar4);
          }
        }
        if (piVar6 != (int *)0x0) {
          if (usecurrentparser) {
            iVar3 = GetDMScriptRoot();
            (**(code **)(*piVar6 + 0x68))(piVar6,*(undefined4 *)(iVar3 + 0x74));
          }
          (**(code **)(*piVar6 + 0x70))();
        }
      }
    }
  }
  return (int)piVar6;
}


// ====================================================================== //
// addr:      006dde74
// name:      EffectCreateWithKey
// signature: DWS-native: function EffectCreateWithKey(gohnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer
// body_size: 230
// callers (0): (none)
// callees (9): FUN_004c4254, FUN_004c4a74, FUN_004c4a80, FUN_004c4c38, FUN_004cc430, FUN_004ccca0, FUN_00706090, GetDMScriptRoot, ... +1 more
// ====================================================================== //


/* DWS-native: function EffectCreateWithKey(gohnd: Integer; const classname, key: String;
   usecurrentparser: Boolean): Integer */

int __stdcall EffectCreateWithKey(int gohnd,char *classname,char *key,bool usecurrentparser)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  int *piVar7;
  
  piVar7 = (int *)0x0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = FUN_004c4254(classname);
    if (iVar4 != 0) {
      cVar1 = thunk_FUN_004047b0(iVar4,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (key == (char *)0x0) {
          uVar2 = FUN_004cc430(iVar3);
          piVar7 = (int *)FUN_004c4a80(uVar2,iVar4);
        }
        else {
          uVar2 = FUN_004cc430(iVar3);
          iVar5 = FUN_004c4c38(uVar2,key,iVar4);
          if (iVar5 < 0) {
            piVar6 = (int *)FUN_004cc430(iVar3);
            cVar1 = (**(code **)(*piVar6 + 0x18))(piVar6,iVar4);
            if (cVar1 != '\0') {
              uVar2 = FUN_004cc430(iVar3);
              piVar7 = (int *)FUN_004c4a74(uVar2,iVar4);
              if (piVar7 != (int *)0x0) {
                (**(code **)(*piVar7 + 0xc))(piVar7,key);
              }
            }
          }
          else {
            uVar2 = FUN_004cc430(iVar3);
            piVar7 = (int *)FUN_004ccca0(uVar2,iVar5);
          }
        }
        if (piVar7 != (int *)0x0) {
          if (usecurrentparser) {
            iVar3 = GetDMScriptRoot();
            (**(code **)(*piVar7 + 0x68))(piVar7,*(undefined4 *)(iVar3 + 0x74));
          }
          (**(code **)(*piVar7 + 0x70))();
        }
      }
    }
  }
  return (int)piVar7;
}


// ====================================================================== //
// addr:      006e047c
// name:      EffectFireFXInit
// signature: DWS-native: procedure EffectFireFXInit(const effect: Integer)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_006d875c, FUN_00885940
// ====================================================================== //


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


// ====================================================================== //
// addr:      006e04a0
// name:      EffectFireFXIsotropicExplosion
// signature: DWS-native: procedure EffectFireFXIsotropicExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Float; nbparticles: Integer)
// body_size: 66
// callers (0): (none)
// callees (2): FUN_006d875c, FUN_00885958
// ====================================================================== //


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


// ====================================================================== //
// addr:      006e04e4
// name:      EffectFireFXRingExplosion
// signature: DWS-native: procedure EffectFireFXRingExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Float; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Float; nbparticles: Integer)
// body_size: 117
// callers (0): (none)
// callees (3): FUN_004a2144, FUN_006d875c, FUN_00885ae4
// ====================================================================== //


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


// ====================================================================== //
// addr:      006e06f0
// name:      EffectHighlightGetOrCreate
// signature: DWS-native: function EffectHighlightGetOrCreate(hnd: Integer; key: String; visible: Boolean; mat: String): Integer
// body_size: 264
// callers (0): (none)
// callees (11): FUN_00405400, FUN_004058b0, FUN_004c4a74, FUN_004c4a80, FUN_004c4c38, FUN_004cc430, FUN_004ccca0, FUN_006d8050, ... +3 more
// ====================================================================== //


/* DWS-native: function EffectHighlightGetOrCreate(hnd: Integer; key: String; visible: Boolean; mat:
   String): Integer */

int __stdcall EffectHighlightGetOrCreate(int hnd,char *key,bool visible,char *mat)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  int *piVar7;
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
  piVar7 = (int *)0x0;
  puStack_14 = &stack0xfffffffc;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,hnd);
  if (iVar4 != 0) {
    if (key == (char *)0x0) {
      uVar3 = FUN_004cc430(iVar4);
      piVar7 = (int *)FUN_004c4a80(uVar3,&PTR_FUN_006c8ff8);
    }
    else {
      uVar3 = FUN_004cc430(iVar4);
      iVar5 = FUN_004c4c38(uVar3,key,&PTR_FUN_006c8ff8);
      if (iVar5 < 0) {
        piVar6 = (int *)FUN_004cc430(iVar4);
        cVar2 = (**(code **)(*piVar6 + 0x18))(piVar6,&PTR_FUN_006c8ff8);
        if (cVar2 != '\0') {
          uVar3 = FUN_004cc430(iVar4);
          piVar7 = (int *)FUN_004c4a74(uVar3,&PTR_FUN_006c8ff8);
          if (piVar7 != (int *)0x0) {
            (**(code **)(*piVar7 + 0xc))(piVar7,key);
          }
        }
      }
      else {
        uVar3 = FUN_004cc430(iVar4);
        piVar7 = (int *)FUN_004ccca0(uVar3,iVar5);
      }
    }
    if (piVar7 != (int *)0x0) {
      iVar4 = GetDMScriptRoot();
      iVar4 = FUN_007101f0(*(undefined4 *)(iVar4 + 0x4c));
      piVar7[4] = *(int *)(iVar4 + 0xec);
      FUN_006d8050(piVar7,mat);
      *(bool *)(piVar7 + 6) = visible;
    }
  }
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006e07ff;
  puStack_18 = (undefined1 *)0x6e07ef;
  FUN_00405400(&key,uStack_1c,puVar1);
  puStack_18 = (undefined1 *)0x6e07f7;
  iVar4 = FUN_00405400(&mat);
  return iVar4;
}


// ====================================================================== //
// addr:      006e0808
// name:      EffectHighlightRemove
// signature: DWS-native: procedure EffectHighlightRemove(hnd: Integer; key: String)
// body_size: 175
// callers (0): (none)
// callees (10): FUN_00405400, FUN_004058b0, FUN_004c4ba0, FUN_004c4c38, FUN_004cc430, FUN_004ccca0, FUN_005d9eb0, FUN_00706090, ... +2 more
// ====================================================================== //


/* DWS-native: procedure EffectHighlightRemove(hnd: Integer; key: String) */

void __stdcall EffectHighlightRemove(int hnd,char *key)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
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
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,hnd);
  if (iVar3 != 0) {
    if (key == (char *)0x0) {
      uVar2 = FUN_004cc430(iVar3);
      iVar5 = FUN_004c4ba0(uVar2,&PTR_FUN_006c8ff8);
    }
    else {
      uVar2 = FUN_004cc430(iVar3);
      iVar4 = FUN_004c4c38(uVar2,key,&PTR_FUN_006c8ff8);
      if (-1 < iVar4) {
        uVar2 = FUN_004cc430(iVar3);
        iVar5 = FUN_004ccca0(uVar2,iVar4);
      }
    }
    if (iVar5 != 0) {
      iVar4 = GetDMScriptRoot();
      iVar4 = FUN_007101f0(*(undefined4 *)(iVar4 + 0x4c));
      FUN_005d9eb0(*(undefined4 *)(iVar4 + 0xec),iVar3,*(undefined4 *)(iVar5 + 0x14));
    }
  }
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006e08be;
  puStack_18 = (undefined1 *)0x6e08b6;
  FUN_00405400(&key,uStack_1c,puVar1);
  return;
}


// ====================================================================== //
// addr:      006e0398
// name:      EffectSourcePFXBurst
// signature: DWS-native: procedure EffectSourcePFXBurst(const effect: Integer; time: Float; nb: Integer)
// body_size: 37
// callers (0): (none)
// callees (2): FUN_006d8714, FUN_0088a3f4
// ====================================================================== //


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


// ====================================================================== //
// addr:      006e03c0
// name:      EffectSourcePFXIsotropicExplosion
// signature: DWS-native: procedure EffectSourcePFXIsotropicExplosion(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; nbparticles: Integer)
// body_size: 43
// callers (0): (none)
// callees (2): FUN_006d8714, FUN_0088a56c
// ====================================================================== //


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


// ====================================================================== //
// addr:      006e03ec
// name:      EffectSourcePFXRingExplosion
// signature: DWS-native: procedure EffectSourcePFXRingExplosion(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; nbparticles: Integer)
// body_size: 43
// callers (0): (none)
// callees (2): FUN_006d8714, FUN_0088a694
// ====================================================================== //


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


// ====================================================================== //
// addr:      006e0418
// name:      EffectSourcePFXRingExplosionXY
// signature: DWS-native: procedure EffectSourcePFXRingExplosionXY(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Float; nbparticles: Integer)
// body_size: 97
// callers (0): (none)
// callees (3): FUN_004a2144, FUN_006d8714, FUN_0088a82c
// ====================================================================== //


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


// ====================================================================== //
// addr:      006ddff8
// name:      GetEffectByClassName
// signature: DWS-native: function GetEffectByClassName(gohnd: Integer; const classname: String): Integer
// body_size: 94
// callers (0): (none)
// callees (7): FUN_004c4254, FUN_004c4ba0, FUN_004cc430, FUN_004cc458, FUN_00706090, GetDMScriptRoot, thunk_FUN_004047b0
// ====================================================================== //


/* DWS-native: function GetEffectByClassName(gohnd: Integer; const classname: String): Integer */

int __stdcall GetEffectByClassName(int gohnd,char *classname)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  iVar5 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_004cc458(iVar3);
    if (cVar1 != '\0') {
      iVar4 = FUN_004c4254(classname);
      if (iVar4 != 0) {
        cVar1 = thunk_FUN_004047b0(iVar4,&PTR_FUN_004c66f8);
        if (cVar1 != '\0') {
          uVar2 = FUN_004cc430(iVar3);
          iVar5 = FUN_004c4ba0(uVar2,iVar4);
        }
      }
    }
  }
  return iVar5;
}


// ====================================================================== //
// addr:      006de0bc
// name:      GetEffectByIndex
// signature: DWS-native: function GetEffectByIndex(gohnd: Integer; const index: Integer): Integer
// body_size: 86
// callers (0): (none)
// callees (5): FUN_004cc430, FUN_004cc458, FUN_004ccca0, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetEffectByIndex(gohnd: Integer; const index: Integer): Integer */

int __stdcall GetEffectByIndex(int gohnd,int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if ((iVar3 != 0) && (cVar1 = FUN_004cc458(iVar3), cVar1 != '\0')) {
    if ((index < 0) || (iVar4 = FUN_004cc430(iVar3), *(int *)(iVar4 + 0xc) <= index)) {
      iVar4 = 0;
    }
    else {
      uVar2 = FUN_004cc430(iVar3);
      iVar4 = FUN_004ccca0(uVar2,index);
    }
  }
  return iVar4;
}


// ====================================================================== //
// addr:      006de058
// name:      GetEffectByKey
// signature: DWS-native: function GetEffectByKey(gohnd: Integer; const key: String): Integer
// body_size: 98
// callers (0): (none)
// callees (6): FUN_004c4bf0, FUN_004cc430, FUN_004cc458, FUN_004ccca0, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetEffectByKey(gohnd: Integer; const key: String): Integer */

int __stdcall GetEffectByKey(int gohnd,char *key)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  iVar5 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if ((iVar3 != 0) && (cVar1 = FUN_004cc458(iVar3), cVar1 != '\0')) {
    uVar2 = FUN_004cc430(iVar3);
    iVar5 = FUN_004c4bf0(uVar2,key);
    if ((iVar5 < 0) || (iVar4 = FUN_004cc430(iVar3), *(int *)(iVar4 + 0xc) <= iVar5)) {
      iVar5 = 0;
    }
    else {
      uVar2 = FUN_004cc430(iVar3);
      iVar5 = FUN_004ccca0(uVar2,iVar5);
    }
  }
  return iVar5;
}


// ====================================================================== //
// addr:      006de114
// name:      GetEffectCount
// signature: DWS-native: function GetEffectCount(gohnd: Integer): Integer
// body_size: 53
// callers (0): (none)
// callees (4): FUN_004cc430, FUN_004cc458, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetEffectCount(gohnd: Integer): Integer */

int __stdcall GetEffectCount(int gohnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if ((iVar3 != 0) && (cVar1 = FUN_004cc458(iVar3), cVar1 != '\0')) {
    iVar3 = FUN_004cc430(iVar3);
    return *(int *)(iVar3 + 0xc);
  }
  return 0;
}


// ====================================================================== //
// addr:      006de55c
// name:      IsEffect
// signature: DWS-native: function IsEffect(handle: Integer): Boolean
// body_size: 33
// callers (0): (none)
// callees (1): FUN_006d8834
// ====================================================================== //


/* DWS-native: function IsEffect(handle: Integer): Boolean */

bool __stdcall IsEffect(int handle)

{
  int iVar1;
  
  if ((handle != 0) && (iVar1 = FUN_006d8834(handle), iVar1 != 0)) {
    return true;
  }
  return false;
}


