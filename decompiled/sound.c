// =============================================================== //
// Bucket: sound
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   GetSoundManagerHeightFactor                                  @ 006bc5bc  body=29, c=0/2
//   GetSoundManagerListenerHandle                                @ 006bbf6c  body=20, c=0/2
//   GetSoundManagerMuteMode                                      @ 006bc414  body=290, c=0/4
//   GetSoundManagerPauseMode                                     @ 006bc10c  body=280, c=0/4
//   GetSoundManagerScaleFactor                                   @ 006bc5fc  body=29, c=0/2
//   SetSoundManagerHeightFactor                                  @ 006bc59c  body=29, c=0/2
//   SetSoundManagerMuteMode                                      @ 006bc288  body=293, c=0/4
//   SetSoundManagerPauseMode                                     @ 006bbf80  body=293, c=0/4
//   SetSoundManagerScaleFactor                                   @ 006bc5dc  body=29, c=0/2
//   SoundManagerPreloadAmbientThreads                            @ 006bc80c  body=224, c=0/8
//   SoundManagerPreloadLibrary                                   @ 006bc710  body=165, c=0/5
//   SoundManagerPreloadSource                                    @ 006bc61c  body=184, c=0/4
//   SoundManagerRequestAmbientThreads                            @ 006bc8ec  body=132, c=0/7
//   SoundManagerRequestSource                                    @ 006bcbc0  body=61, c=0/3
//   SoundManagerUnloadAmbientThreads                             @ 006bc970  body=135, c=0/8
//   SoundManagerUnloadLibrary                                    @ 006bc7b8  body=82, c=0/5
//   SoundManagerUnloadSource                                     @ 006bc6d4  body=58, c=0/4
//
// =============================================================== //

// --- GetSoundManagerHeightFactor  @006bc5bc  body=29  c=0/2 ---
//   callees: FUN_008353f8, GetDMScriptRoot


/* DWS-native: function GetSoundManagerHeightFactor: Float */

float __stdcall GetSoundManagerHeightFactor(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_008353f8(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x88));
  return fVar2;
}


// --- GetSoundManagerListenerHandle  @006bbf6c  body=20  c=0/2 ---
//   callees: FUN_00835268, GetDMScriptRoot


/* DWS-native: function GetSoundManagerListenerHandle : Integer */

int __stdcall GetSoundManagerListenerHandle(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00835268(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x88));
  return iVar2;
}


// --- GetSoundManagerMuteMode  @006bc414  body=290  c=0/4 ---
//   callees: FUN_005167b8, FUN_008351cc, GetDMScriptRoot, _System_LStrEqu


/* DWS-native: function GetSoundManagerMuteMode(const svolumegroup: String): Boolean */

bool __stdcall GetSoundManagerMuteMode(char *svolumegroup)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  undefined1 unaff_BL;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
  if (iVar3 == 0) {
    unaff_BL = 0;
  }
  else {
    bVar1 = _System_LStrEqu(svolumegroup,"svgMusic");
    if (bVar1) {
      puVar2 = GetDMScriptRoot();
      uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
      unaff_BL = FUN_005167b8(uVar4,2,0);
    }
    else {
      bVar1 = _System_LStrEqu(svolumegroup,"svgAmbient");
      if (bVar1) {
        puVar2 = GetDMScriptRoot();
        uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
        unaff_BL = FUN_005167b8(uVar4,1,0);
      }
      else {
        bVar1 = _System_LStrEqu(svolumegroup,"svgSFX");
        if (bVar1) {
          puVar2 = GetDMScriptRoot();
          uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
          unaff_BL = FUN_005167b8(uVar4,0,0);
        }
        else {
          bVar1 = _System_LStrEqu(svolumegroup,"svgVoice");
          if (bVar1) {
            puVar2 = GetDMScriptRoot();
            uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
            unaff_BL = FUN_005167b8(uVar4,4,0);
          }
          else {
            bVar1 = _System_LStrEqu(svolumegroup,"svgInterface");
            if (bVar1) {
              puVar2 = GetDMScriptRoot();
              uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
              unaff_BL = FUN_005167b8(uVar4,3,0);
            }
          }
        }
      }
    }
  }
  return (bool)unaff_BL;
}


// --- GetSoundManagerPauseMode  @006bc10c  body=280  c=0/4 ---
//   callees: FUN_005167b8, FUN_008351cc, GetDMScriptRoot, _System_LStrEqu


/* DWS-native: function GetSoundManagerPauseMode(const svolumegroup: String): Boolean */

bool __stdcall GetSoundManagerPauseMode(char *svolumegroup)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *puVar3;
  int iVar4;
  undefined4 uVar5;
  
  puVar3 = GetDMScriptRoot();
  iVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x88));
  if (iVar4 == 0) {
    uVar2 = 0;
  }
  else {
    bVar1 = _System_LStrEqu(svolumegroup,"svgMusic");
    if (bVar1) {
      puVar3 = GetDMScriptRoot();
      uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x88));
      uVar2 = FUN_005167b8(uVar5,2,1);
    }
    else {
      bVar1 = _System_LStrEqu(svolumegroup,"svgAmbient");
      if (bVar1) {
        puVar3 = GetDMScriptRoot();
        uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x88));
        uVar2 = FUN_005167b8(uVar5,1,1);
      }
      else {
        bVar1 = _System_LStrEqu(svolumegroup,"svgSFX");
        if (bVar1) {
          puVar3 = GetDMScriptRoot();
          uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x88));
          uVar2 = FUN_005167b8(uVar5,0,1);
        }
        else {
          bVar1 = _System_LStrEqu(svolumegroup,"svgVoice");
          if (bVar1) {
            puVar3 = GetDMScriptRoot();
            uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x88));
            uVar2 = FUN_005167b8(uVar5,4,1);
          }
          else {
            bVar1 = _System_LStrEqu(svolumegroup,"svgInterface");
            if (bVar1) {
              puVar3 = GetDMScriptRoot();
              uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x88));
              uVar2 = FUN_005167b8(uVar5,3,1);
            }
            else {
              uVar2 = 0;
            }
          }
        }
      }
    }
  }
  return (bool)uVar2;
}


// --- GetSoundManagerScaleFactor  @006bc5fc  body=29  c=0/2 ---
//   callees: FUN_00835438, GetDMScriptRoot


/* DWS-native: function GetSoundManagerScaleFactor: Float */

float __stdcall GetSoundManagerScaleFactor(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00835438(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x88));
  return fVar2;
}


// --- SetSoundManagerHeightFactor  @006bc59c  body=29  c=0/2 ---
//   callees: FUN_0083541c, GetDMScriptRoot


/* DWS-native: procedure SetSoundManagerHeightFactor(afactor: Float) */

void __stdcall SetSoundManagerHeightFactor(float afactor)

{
  undefined *puVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  puVar1 = GetDMScriptRoot();
  FUN_0083541c(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x88),extraout_EDX,extraout_ECX,afactor);
  return;
}


// --- SetSoundManagerMuteMode  @006bc288  body=293  c=0/4 ---
//   callees: FUN_005167d8, FUN_008351cc, GetDMScriptRoot, _System_LStrEqu


/* DWS-native: procedure SetSoundManagerMuteMode(const svolumegroup: String; amute: Boolean) */

void __stdcall SetSoundManagerMuteMode(char *svolumegroup,bool amute)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  undefined3 extraout_var;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined3 extraout_var_00;
  undefined3 extraout_var_01;
  undefined3 extraout_var_02;
  undefined3 extraout_var_03;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
  if (iVar3 != 0) {
    bVar1 = _System_LStrEqu(svolumegroup,"svgMusic");
    if (bVar1) {
      uVar4 = CONCAT31(extraout_var,amute);
      puVar2 = GetDMScriptRoot();
      uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
      FUN_005167d8(uVar5,2,0,uVar4);
    }
    else {
      bVar1 = _System_LStrEqu(svolumegroup,"svgAmbient");
      if (bVar1) {
        uVar4 = CONCAT31(extraout_var_00,amute);
        puVar2 = GetDMScriptRoot();
        uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
        FUN_005167d8(uVar5,1,0,uVar4);
      }
      else {
        bVar1 = _System_LStrEqu(svolumegroup,"svgSFX");
        if (bVar1) {
          uVar4 = CONCAT31(extraout_var_01,amute);
          puVar2 = GetDMScriptRoot();
          uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
          FUN_005167d8(uVar5,0,0,uVar4);
        }
        else {
          bVar1 = _System_LStrEqu(svolumegroup,"svgVoice");
          if (bVar1) {
            uVar4 = CONCAT31(extraout_var_02,amute);
            puVar2 = GetDMScriptRoot();
            uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
            FUN_005167d8(uVar5,4,0,uVar4);
          }
          else {
            bVar1 = _System_LStrEqu(svolumegroup,"svgInterface");
            if (bVar1) {
              uVar4 = CONCAT31(extraout_var_03,amute);
              puVar2 = GetDMScriptRoot();
              uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
              FUN_005167d8(uVar5,3,0,uVar4);
            }
          }
        }
      }
    }
  }
  return;
}


// --- SetSoundManagerPauseMode  @006bbf80  body=293  c=0/4 ---
//   callees: FUN_005167d8, FUN_008351cc, GetDMScriptRoot, _System_LStrEqu


/* DWS-native: procedure SetSoundManagerPauseMode(const svolumegroup: String; apause: Boolean) */

void __stdcall SetSoundManagerPauseMode(char *svolumegroup,bool apause)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  undefined3 extraout_var;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined3 extraout_var_00;
  undefined3 extraout_var_01;
  undefined3 extraout_var_02;
  undefined3 extraout_var_03;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
  if (iVar3 != 0) {
    bVar1 = _System_LStrEqu(svolumegroup,"svgMusic");
    if (bVar1) {
      uVar4 = CONCAT31(extraout_var,apause);
      puVar2 = GetDMScriptRoot();
      uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
      FUN_005167d8(uVar5,2,1,uVar4);
    }
    else {
      bVar1 = _System_LStrEqu(svolumegroup,"svgAmbient");
      if (bVar1) {
        uVar4 = CONCAT31(extraout_var_00,apause);
        puVar2 = GetDMScriptRoot();
        uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
        FUN_005167d8(uVar5,1,1,uVar4);
      }
      else {
        bVar1 = _System_LStrEqu(svolumegroup,"svgSFX");
        if (bVar1) {
          uVar4 = CONCAT31(extraout_var_01,apause);
          puVar2 = GetDMScriptRoot();
          uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
          FUN_005167d8(uVar5,0,1,uVar4);
        }
        else {
          bVar1 = _System_LStrEqu(svolumegroup,"svgVoice");
          if (bVar1) {
            uVar4 = CONCAT31(extraout_var_02,apause);
            puVar2 = GetDMScriptRoot();
            uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
            FUN_005167d8(uVar5,4,1,uVar4);
          }
          else {
            bVar1 = _System_LStrEqu(svolumegroup,"svgInterface");
            if (bVar1) {
              uVar4 = CONCAT31(extraout_var_03,apause);
              puVar2 = GetDMScriptRoot();
              uVar5 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
              FUN_005167d8(uVar5,3,1,uVar4);
            }
          }
        }
      }
    }
  }
  return;
}


// --- SetSoundManagerScaleFactor  @006bc5dc  body=29  c=0/2 ---
//   callees: FUN_0083545c, GetDMScriptRoot


/* DWS-native: procedure SetSoundManagerScaleFactor(afactor: Float) */

void __stdcall SetSoundManagerScaleFactor(float afactor)

{
  undefined *puVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  puVar1 = GetDMScriptRoot();
  FUN_0083545c(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x88),extraout_EDX,extraout_ECX,afactor);
  return;
}


// --- SoundManagerPreloadAmbientThreads  @006bc80c  body=224  c=0/8 ---
//   callees: FUN_00425ddc, FUN_00514d0c, FUN_007102a4, FUN_00834e0c, FUN_008351cc, FUN_00836280, FUN_008364a4, GetDMScriptRoot


/* DWS-native: function SoundManagerPreloadAmbientThreads: Boolean */

bool __stdcall SoundManagerPreloadAmbientThreads(void)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int *piVar8;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
  if (iVar3 != 0) {
    puVar2 = GetDMScriptRoot();
    FUN_007102a4(*(undefined4 *)(puVar2 + 0x4c));
    iVar3 = FUN_008364a4();
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        puVar2 = GetDMScriptRoot();
        uVar4 = FUN_007102a4(*(undefined4 *)(puVar2 + 0x4c));
        iVar5 = FUN_00836280(uVar4,iVar3);
        iVar6 = FUN_00425ddc(*(undefined4 *)(iVar5 + 8));
        iVar6 = iVar6 + -1;
        if (-1 < iVar6) {
          do {
            iVar7 = FUN_00834e0c(*(undefined4 *)(iVar5 + 8),iVar6);
            uVar4 = *(undefined4 *)(iVar7 + 0x10);
            puVar2 = GetDMScriptRoot();
            iVar7 = FUN_007102a4(*(undefined4 *)(puVar2 + 0x4c));
            iVar7 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar7 + 0x10) + 0x30),uVar4);
            if (iVar7 != 0) {
              puVar2 = GetDMScriptRoot();
              piVar8 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
              cVar1 = (**(code **)(*piVar8 + 0x44))(piVar8,*(undefined4 *)(iVar7 + 0x14));
              if (cVar1 == '\0') {
                puVar2 = GetDMScriptRoot();
                piVar8 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
                (**(code **)(*piVar8 + 0x48))(piVar8,iVar7);
              }
            }
            iVar6 = iVar6 + -1;
          } while (iVar6 != -1);
        }
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return true;
}


// --- SoundManagerPreloadLibrary  @006bc710  body=165  c=0/5 ---
//   callees: FUN_008351cc, FUN_008618dc, FUN_00861964, FUN_00862030, GetDMScriptRoot


/* DWS-native: function SoundManagerPreloadLibrary(const slibrary: String): Boolean */

bool __stdcall SoundManagerPreloadLibrary(char *slibrary)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_00862030(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x78),slibrary);
  if (iVar3 != 0) {
    puVar2 = GetDMScriptRoot();
    iVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
    if (iVar4 != 0) {
      iVar4 = FUN_00861964(*(undefined4 *)(iVar3 + 0xc));
      iVar4 = iVar4 + -1;
      if (-1 < iVar4) {
        do {
          iVar5 = FUN_008618dc(*(undefined4 *)(iVar3 + 0xc),iVar4);
          if (iVar5 != 0) {
            puVar2 = GetDMScriptRoot();
            piVar6 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
            cVar1 = (**(code **)(*piVar6 + 0x44))(piVar6,*(undefined4 *)(iVar5 + 0x14));
            if (cVar1 == '\0') {
              puVar2 = GetDMScriptRoot();
              piVar6 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
              (**(code **)(*piVar6 + 0x48))(piVar6,iVar5);
              *(undefined1 *)(iVar5 + 0x45) = 1;
            }
          }
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
    }
  }
  return true;
}


// --- SoundManagerPreloadSource  @006bc61c  body=184  c=0/4 ---
//   callees: FUN_00514d0c, FUN_008351cc, FUN_00862030, GetDMScriptRoot


/* DWS-native: function SoundManagerPreloadSource(const slibrary, ssoundname: String): Boolean */

bool __stdcall SoundManagerPreloadSource(char *slibrary,char *ssoundname)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  undefined1 local_5;
  
  local_5 = 0;
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_00862030(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x50) + 0x78),slibrary);
  if (iVar3 != 0) {
    puVar2 = GetDMScriptRoot();
    iVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
    if (iVar4 != 0) {
      iVar3 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar3 + 0xc) + 0x30),ssoundname);
      if (iVar3 != 0) {
        puVar2 = GetDMScriptRoot();
        piVar5 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
        cVar1 = (**(code **)(*piVar5 + 0x44))(piVar5,*(undefined4 *)(iVar3 + 0x14));
        if (cVar1 == '\0') {
          puVar2 = GetDMScriptRoot();
          piVar5 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
          (**(code **)(*piVar5 + 0x48))(piVar5,iVar3);
        }
        puVar2 = GetDMScriptRoot();
        piVar5 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88));
        local_5 = (**(code **)(*piVar5 + 0x44))(piVar5,*(undefined4 *)(iVar3 + 0x14));
        *(undefined1 *)(iVar3 + 0x45) = 1;
      }
    }
  }
  return (bool)local_5;
}


// --- SoundManagerRequestAmbientThreads  @006bc8ec  body=132  c=0/7 ---
//   callees: FUN_00425ddc, FUN_00514d0c, FUN_007102a4, FUN_00834e0c, FUN_00836280, FUN_008364a4, GetDMScriptRoot


/* DWS-native: function SoundManagerRequestAmbientThreads(): Boolean */

bool __stdcall SoundManagerRequestAmbientThreads(void)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  puVar1 = GetDMScriptRoot();
  FUN_007102a4(*(undefined4 *)(puVar1 + 0x4c));
  iVar2 = FUN_008364a4();
  iVar2 = iVar2 + -1;
  if (-1 < iVar2) {
    do {
      puVar1 = GetDMScriptRoot();
      uVar3 = FUN_007102a4(*(undefined4 *)(puVar1 + 0x4c));
      iVar4 = FUN_00836280(uVar3,iVar2);
      iVar5 = FUN_00425ddc(*(undefined4 *)(iVar4 + 8));
      iVar5 = iVar5 + -1;
      if (-1 < iVar5) {
        do {
          iVar6 = FUN_00834e0c(*(undefined4 *)(iVar4 + 8),iVar5);
          uVar3 = *(undefined4 *)(iVar6 + 0x10);
          puVar1 = GetDMScriptRoot();
          iVar6 = FUN_007102a4(*(undefined4 *)(puVar1 + 0x4c));
          iVar6 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar6 + 0x10) + 0x30),uVar3);
          if (iVar6 != 0) {
            *(undefined1 *)(iVar6 + 0x45) = 1;
          }
          iVar5 = iVar5 + -1;
        } while (iVar5 != -1);
      }
      iVar2 = iVar2 + -1;
    } while (iVar2 != -1);
  }
  return true;
}


// --- SoundManagerRequestSource  @006bcbc0  body=61  c=0/3 ---
//   callees: FUN_00514d0c, FUN_00862030, GetDMScriptRoot


/* DWS-native: function SoundManagerRequestSource(const slibrary, ssoundname: String): Boolean */

bool __stdcall SoundManagerRequestSource(char *slibrary,char *ssoundname)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00862030(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0x78),slibrary);
  if (iVar2 != 0) {
    iVar2 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar2 + 0xc) + 0x30),ssoundname);
    if (iVar2 != 0) {
      *(undefined1 *)(iVar2 + 0x45) = 1;
    }
  }
  return false;
}


// --- SoundManagerUnloadAmbientThreads  @006bc970  body=135  c=0/8 ---
//   callees: FUN_00425ddc, FUN_00514c80, FUN_00514d0c, FUN_007102a4, FUN_00834e0c, FUN_00836280, FUN_008364a4, GetDMScriptRoot


/* DWS-native: function SoundManagerUnloadAmbientThreads(): Boolean */

bool __stdcall SoundManagerUnloadAmbientThreads(void)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  puVar1 = GetDMScriptRoot();
  FUN_007102a4(*(undefined4 *)(puVar1 + 0x4c));
  iVar2 = FUN_008364a4();
  iVar2 = iVar2 + -1;
  if (-1 < iVar2) {
    do {
      puVar1 = GetDMScriptRoot();
      uVar3 = FUN_007102a4(*(undefined4 *)(puVar1 + 0x4c));
      iVar4 = FUN_00836280(uVar3,iVar2);
      iVar5 = FUN_00425ddc(*(undefined4 *)(iVar4 + 8));
      iVar5 = iVar5 + -1;
      if (-1 < iVar5) {
        do {
          iVar6 = FUN_00834e0c(*(undefined4 *)(iVar4 + 8),iVar5);
          uVar3 = *(undefined4 *)(iVar6 + 0x10);
          puVar1 = GetDMScriptRoot();
          iVar6 = FUN_007102a4(*(undefined4 *)(puVar1 + 0x4c));
          iVar6 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar6 + 0x10) + 0x30),uVar3);
          if (iVar6 != 0) {
            FUN_00514c80(iVar6,0);
          }
          iVar5 = iVar5 + -1;
        } while (iVar5 != -1);
      }
      iVar2 = iVar2 + -1;
    } while (iVar2 != -1);
  }
  return true;
}


// --- SoundManagerUnloadLibrary  @006bc7b8  body=82  c=0/5 ---
//   callees: FUN_00514c80, FUN_008618dc, FUN_00861964, FUN_00862030, GetDMScriptRoot


/* DWS-native: procedure SoundManagerUnloadLibrary(const slibrary: String) */

void __stdcall SoundManagerUnloadLibrary(char *slibrary)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00862030(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0x78),slibrary);
  if (iVar2 != 0) {
    iVar3 = FUN_00861964(*(undefined4 *)(iVar2 + 0xc));
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        iVar4 = FUN_008618dc(*(undefined4 *)(iVar2 + 0xc),iVar3);
        if (iVar4 != 0) {
          FUN_00514c80(iVar4,0);
        }
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return;
}


// --- SoundManagerUnloadSource  @006bc6d4  body=58  c=0/4 ---
//   callees: FUN_00514c80, FUN_00514d0c, FUN_00862030, GetDMScriptRoot


/* DWS-native: procedure SoundManagerUnloadSource(const slibrary, ssoundname: String) */

void __stdcall SoundManagerUnloadSource(char *slibrary,char *ssoundname)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00862030(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x50) + 0x78),slibrary);
  if (iVar2 != 0) {
    iVar2 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar2 + 0xc) + 0x30),ssoundname);
    if (iVar2 != 0) {
      FUN_00514c80(iVar2,0);
    }
  }
  return;
}


