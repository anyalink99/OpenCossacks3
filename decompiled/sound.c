// =============================================================== //
// Bucket: sound
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   GetSoundManagerHeightFactor                                  @ 006bc5bc  body=29, callers=0
//   GetSoundManagerListenerHandle                                @ 006bbf6c  body=20, callers=0
//   GetSoundManagerMuteMode                                      @ 006bc414  body=290, callers=0
//   GetSoundManagerPauseMode                                     @ 006bc10c  body=280, callers=0
//   GetSoundManagerScaleFactor                                   @ 006bc5fc  body=29, callers=0
//   SetSoundManagerHeightFactor                                  @ 006bc59c  body=29, callers=0
//   SetSoundManagerMuteMode                                      @ 006bc288  body=293, callers=0
//   SetSoundManagerPauseMode                                     @ 006bbf80  body=293, callers=0
//   SetSoundManagerScaleFactor                                   @ 006bc5dc  body=29, callers=0
//   SoundManagerPreloadAmbientThreads                            @ 006bc80c  body=224, callers=0
//   SoundManagerPreloadLibrary                                   @ 006bc710  body=165, callers=0
//   SoundManagerPreloadSource                                    @ 006bc61c  body=184, callers=0
//   SoundManagerRequestAmbientThreads                            @ 006bc8ec  body=132, callers=0
//   SoundManagerRequestSource                                    @ 006bcbc0  body=61, callers=0
//   SoundManagerUnloadAmbientThreads                             @ 006bc970  body=135, callers=0
//   SoundManagerUnloadLibrary                                    @ 006bc7b8  body=82, callers=0
//   SoundManagerUnloadSource                                     @ 006bc6d4  body=58, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006bc5bc
// name:      GetSoundManagerHeightFactor
// signature: DWS-native: function GetSoundManagerHeightFactor: Float
// body_size: 29
// callers (0): (none)
// callees (2): FUN_008353f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetSoundManagerHeightFactor: Float */

float __stdcall GetSoundManagerHeightFactor(void)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_008353f8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x88));
  return fVar2;
}


// ====================================================================== //
// addr:      006bbf6c
// name:      GetSoundManagerListenerHandle
// signature: DWS-native: function GetSoundManagerListenerHandle : Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00835268, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetSoundManagerListenerHandle : Integer */

int __stdcall GetSoundManagerListenerHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00835268(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x88));
  return iVar1;
}


// ====================================================================== //
// addr:      006bc414
// name:      GetSoundManagerMuteMode
// signature: DWS-native: function GetSoundManagerMuteMode(const svolumegroup: String): Boolean
// body_size: 290
// callers (0): (none)
// callees (4): FUN_0040be30, FUN_005167b8, FUN_008351cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetSoundManagerMuteMode(const svolumegroup: String): Boolean */

bool __stdcall GetSoundManagerMuteMode(char *svolumegroup)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  undefined1 unaff_BL;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
  if (iVar2 == 0) {
    unaff_BL = 0;
  }
  else {
    cVar1 = FUN_0040be30(svolumegroup,"svgMusic");
    if (cVar1 == '\0') {
      cVar1 = FUN_0040be30(svolumegroup,"svgAmbient");
      if (cVar1 == '\0') {
        cVar1 = FUN_0040be30(svolumegroup,"svgSFX");
        if (cVar1 == '\0') {
          cVar1 = FUN_0040be30(svolumegroup,"svgVoice");
          if (cVar1 == '\0') {
            cVar1 = FUN_0040be30(svolumegroup,"svgInterface");
            if (cVar1 != '\0') {
              iVar2 = GetDMScriptRoot();
              uVar3 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
              unaff_BL = FUN_005167b8(uVar3,3,0);
            }
          }
          else {
            iVar2 = GetDMScriptRoot();
            uVar3 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
            unaff_BL = FUN_005167b8(uVar3,4,0);
          }
        }
        else {
          iVar2 = GetDMScriptRoot();
          uVar3 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
          unaff_BL = FUN_005167b8(uVar3,0,0);
        }
      }
      else {
        iVar2 = GetDMScriptRoot();
        uVar3 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
        unaff_BL = FUN_005167b8(uVar3,1,0);
      }
    }
    else {
      iVar2 = GetDMScriptRoot();
      uVar3 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
      unaff_BL = FUN_005167b8(uVar3,2,0);
    }
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      006bc10c
// name:      GetSoundManagerPauseMode
// signature: DWS-native: function GetSoundManagerPauseMode(const svolumegroup: String): Boolean
// body_size: 280
// callers (0): (none)
// callees (4): FUN_0040be30, FUN_005167b8, FUN_008351cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetSoundManagerPauseMode(const svolumegroup: String): Boolean */

bool __stdcall GetSoundManagerPauseMode(char *svolumegroup)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  undefined4 uVar4;
  
  iVar3 = GetDMScriptRoot();
  iVar3 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x88));
  if (iVar3 == 0) {
    uVar2 = 0;
  }
  else {
    cVar1 = FUN_0040be30(svolumegroup,"svgMusic");
    if (cVar1 == '\0') {
      cVar1 = FUN_0040be30(svolumegroup,"svgAmbient");
      if (cVar1 == '\0') {
        cVar1 = FUN_0040be30(svolumegroup,"svgSFX");
        if (cVar1 == '\0') {
          cVar1 = FUN_0040be30(svolumegroup,"svgVoice");
          if (cVar1 == '\0') {
            cVar1 = FUN_0040be30(svolumegroup,"svgInterface");
            if (cVar1 == '\0') {
              uVar2 = 0;
            }
            else {
              iVar3 = GetDMScriptRoot();
              uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x88));
              uVar2 = FUN_005167b8(uVar4,3,1);
            }
          }
          else {
            iVar3 = GetDMScriptRoot();
            uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x88));
            uVar2 = FUN_005167b8(uVar4,4,1);
          }
        }
        else {
          iVar3 = GetDMScriptRoot();
          uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x88));
          uVar2 = FUN_005167b8(uVar4,0,1);
        }
      }
      else {
        iVar3 = GetDMScriptRoot();
        uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x88));
        uVar2 = FUN_005167b8(uVar4,1,1);
      }
    }
    else {
      iVar3 = GetDMScriptRoot();
      uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x88));
      uVar2 = FUN_005167b8(uVar4,2,1);
    }
  }
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006bc5fc
// name:      GetSoundManagerScaleFactor
// signature: DWS-native: function GetSoundManagerScaleFactor: Float
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00835438, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetSoundManagerScaleFactor: Float */

float __stdcall GetSoundManagerScaleFactor(void)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00835438(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x88));
  return fVar2;
}


// ====================================================================== //
// addr:      006bc59c
// name:      SetSoundManagerHeightFactor
// signature: DWS-native: procedure SetSoundManagerHeightFactor(afactor: Float)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_0083541c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetSoundManagerHeightFactor(afactor: Float) */

void __stdcall SetSoundManagerHeightFactor(float afactor)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  FUN_0083541c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x88),extraout_EDX,extraout_ECX,afactor);
  return;
}


// ====================================================================== //
// addr:      006bc288
// name:      SetSoundManagerMuteMode
// signature: DWS-native: procedure SetSoundManagerMuteMode(const svolumegroup: String; amute: Boolean)
// body_size: 293
// callers (0): (none)
// callees (4): FUN_0040be30, FUN_005167d8, FUN_008351cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetSoundManagerMuteMode(const svolumegroup: String; amute: Boolean) */

void __stdcall SetSoundManagerMuteMode(char *svolumegroup,bool amute)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  undefined4 uVar4;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
  if (iVar2 != 0) {
    cVar1 = FUN_0040be30(svolumegroup,"svgMusic");
    if (cVar1 == '\0') {
      cVar1 = FUN_0040be30(svolumegroup,"svgAmbient");
      if (cVar1 == '\0') {
        cVar1 = FUN_0040be30(svolumegroup,"svgSFX");
        if (cVar1 == '\0') {
          cVar1 = FUN_0040be30(svolumegroup,"svgVoice");
          if (cVar1 == '\0') {
            cVar1 = FUN_0040be30(svolumegroup,"svgInterface");
            if (cVar1 != '\0') {
              uVar3 = (uint)amute;
              iVar2 = GetDMScriptRoot();
              uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
              FUN_005167d8(uVar4,3,0,uVar3);
            }
          }
          else {
            uVar3 = (uint)amute;
            iVar2 = GetDMScriptRoot();
            uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
            FUN_005167d8(uVar4,4,0,uVar3);
          }
        }
        else {
          uVar3 = (uint)amute;
          iVar2 = GetDMScriptRoot();
          uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
          FUN_005167d8(uVar4,0,0,uVar3);
        }
      }
      else {
        uVar3 = (uint)amute;
        iVar2 = GetDMScriptRoot();
        uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
        FUN_005167d8(uVar4,1,0,uVar3);
      }
    }
    else {
      uVar3 = (uint)amute;
      iVar2 = GetDMScriptRoot();
      uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
      FUN_005167d8(uVar4,2,0,uVar3);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006bbf80
// name:      SetSoundManagerPauseMode
// signature: DWS-native: procedure SetSoundManagerPauseMode(const svolumegroup: String; apause: Boolean)
// body_size: 293
// callers (0): (none)
// callees (4): FUN_0040be30, FUN_005167d8, FUN_008351cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetSoundManagerPauseMode(const svolumegroup: String; apause: Boolean) */

void __stdcall SetSoundManagerPauseMode(char *svolumegroup,bool apause)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  undefined4 uVar4;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
  if (iVar2 != 0) {
    cVar1 = FUN_0040be30(svolumegroup,"svgMusic");
    if (cVar1 == '\0') {
      cVar1 = FUN_0040be30(svolumegroup,"svgAmbient");
      if (cVar1 == '\0') {
        cVar1 = FUN_0040be30(svolumegroup,"svgSFX");
        if (cVar1 == '\0') {
          cVar1 = FUN_0040be30(svolumegroup,"svgVoice");
          if (cVar1 == '\0') {
            cVar1 = FUN_0040be30(svolumegroup,"svgInterface");
            if (cVar1 != '\0') {
              uVar3 = (uint)apause;
              iVar2 = GetDMScriptRoot();
              uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
              FUN_005167d8(uVar4,3,1,uVar3);
            }
          }
          else {
            uVar3 = (uint)apause;
            iVar2 = GetDMScriptRoot();
            uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
            FUN_005167d8(uVar4,4,1,uVar3);
          }
        }
        else {
          uVar3 = (uint)apause;
          iVar2 = GetDMScriptRoot();
          uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
          FUN_005167d8(uVar4,0,1,uVar3);
        }
      }
      else {
        uVar3 = (uint)apause;
        iVar2 = GetDMScriptRoot();
        uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
        FUN_005167d8(uVar4,1,1,uVar3);
      }
    }
    else {
      uVar3 = (uint)apause;
      iVar2 = GetDMScriptRoot();
      uVar4 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
      FUN_005167d8(uVar4,2,1,uVar3);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006bc5dc
// name:      SetSoundManagerScaleFactor
// signature: DWS-native: procedure SetSoundManagerScaleFactor(afactor: Float)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_0083545c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetSoundManagerScaleFactor(afactor: Float) */

void __stdcall SetSoundManagerScaleFactor(float afactor)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  FUN_0083545c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x88),extraout_EDX,extraout_ECX,afactor);
  return;
}


// ====================================================================== //
// addr:      006bc80c
// name:      SoundManagerPreloadAmbientThreads
// signature: DWS-native: function SoundManagerPreloadAmbientThreads: Boolean
// body_size: 224
// callers (0): (none)
// callees (8): FUN_00425ddc, FUN_00514d0c, FUN_007102a4, FUN_00834e0c, FUN_008351cc, FUN_00836280, FUN_008364a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function SoundManagerPreloadAmbientThreads: Boolean */

bool __stdcall SoundManagerPreloadAmbientThreads(void)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int *piVar8;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x88));
  if (iVar2 != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_007102a4(*(undefined4 *)(iVar2 + 0x4c));
    iVar2 = FUN_008364a4();
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        iVar3 = GetDMScriptRoot();
        uVar4 = FUN_007102a4(*(undefined4 *)(iVar3 + 0x4c));
        iVar3 = FUN_00836280(uVar4,iVar2);
        iVar5 = FUN_00425ddc(*(undefined4 *)(iVar3 + 8));
        iVar5 = iVar5 + -1;
        if (-1 < iVar5) {
          do {
            iVar6 = FUN_00834e0c(*(undefined4 *)(iVar3 + 8),iVar5);
            uVar4 = *(undefined4 *)(iVar6 + 0x10);
            iVar6 = GetDMScriptRoot();
            iVar6 = FUN_007102a4(*(undefined4 *)(iVar6 + 0x4c));
            iVar6 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar6 + 0x10) + 0x30),uVar4);
            if (iVar6 != 0) {
              iVar7 = GetDMScriptRoot();
              piVar8 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(iVar7 + 0x4c) + 0x88));
              cVar1 = (**(code **)(*piVar8 + 0x44))(piVar8,*(undefined4 *)(iVar6 + 0x14));
              if (cVar1 == '\0') {
                iVar7 = GetDMScriptRoot();
                piVar8 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(iVar7 + 0x4c) + 0x88));
                (**(code **)(*piVar8 + 0x48))(piVar8,iVar6);
              }
            }
            iVar5 = iVar5 + -1;
          } while (iVar5 != -1);
        }
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return true;
}


// ====================================================================== //
// addr:      006bc710
// name:      SoundManagerPreloadLibrary
// signature: DWS-native: function SoundManagerPreloadLibrary(const slibrary: String): Boolean
// body_size: 165
// callers (0): (none)
// callees (5): FUN_008351cc, FUN_008618dc, FUN_00861964, FUN_00862030, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function SoundManagerPreloadLibrary(const slibrary: String): Boolean */

bool __stdcall SoundManagerPreloadLibrary(char *slibrary)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00862030(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x78),slibrary);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x88));
    if (iVar3 != 0) {
      iVar3 = FUN_00861964(*(undefined4 *)(iVar2 + 0xc));
      iVar3 = iVar3 + -1;
      if (-1 < iVar3) {
        do {
          iVar4 = FUN_008618dc(*(undefined4 *)(iVar2 + 0xc),iVar3);
          if (iVar4 != 0) {
            iVar5 = GetDMScriptRoot();
            piVar6 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(iVar5 + 0x4c) + 0x88));
            cVar1 = (**(code **)(*piVar6 + 0x44))(piVar6,*(undefined4 *)(iVar4 + 0x14));
            if (cVar1 == '\0') {
              iVar5 = GetDMScriptRoot();
              piVar6 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(iVar5 + 0x4c) + 0x88));
              (**(code **)(*piVar6 + 0x48))(piVar6,iVar4);
              *(undefined1 *)(iVar4 + 0x45) = 1;
            }
          }
          iVar3 = iVar3 + -1;
        } while (iVar3 != -1);
      }
    }
  }
  return true;
}


// ====================================================================== //
// addr:      006bc61c
// name:      SoundManagerPreloadSource
// signature: DWS-native: function SoundManagerPreloadSource(const slibrary, ssoundname: String): Boolean
// body_size: 184
// callers (0): (none)
// callees (4): FUN_00514d0c, FUN_008351cc, FUN_00862030, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function SoundManagerPreloadSource(const slibrary, ssoundname: String): Boolean */

bool __stdcall SoundManagerPreloadSource(char *slibrary,char *ssoundname)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  undefined1 local_5;
  
  local_5 = 0;
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00862030(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x78),slibrary);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_008351cc(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x88));
    if (iVar3 != 0) {
      iVar2 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar2 + 0xc) + 0x30),ssoundname);
      if (iVar2 != 0) {
        iVar3 = GetDMScriptRoot();
        piVar4 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x88));
        cVar1 = (**(code **)(*piVar4 + 0x44))(piVar4,*(undefined4 *)(iVar2 + 0x14));
        if (cVar1 == '\0') {
          iVar3 = GetDMScriptRoot();
          piVar4 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x88));
          (**(code **)(*piVar4 + 0x48))(piVar4,iVar2);
        }
        iVar3 = GetDMScriptRoot();
        piVar4 = (int *)FUN_008351cc(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x88));
        local_5 = (**(code **)(*piVar4 + 0x44))(piVar4,*(undefined4 *)(iVar2 + 0x14));
        *(undefined1 *)(iVar2 + 0x45) = 1;
      }
    }
  }
  return (bool)local_5;
}


// ====================================================================== //
// addr:      006bc8ec
// name:      SoundManagerRequestAmbientThreads
// signature: DWS-native: function SoundManagerRequestAmbientThreads(): Boolean
// body_size: 132
// callers (0): (none)
// callees (7): FUN_00425ddc, FUN_00514d0c, FUN_007102a4, FUN_00834e0c, FUN_00836280, FUN_008364a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function SoundManagerRequestAmbientThreads(): Boolean */

bool __stdcall SoundManagerRequestAmbientThreads(void)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  iVar1 = GetDMScriptRoot();
  FUN_007102a4(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_008364a4();
  iVar1 = iVar1 + -1;
  if (-1 < iVar1) {
    do {
      iVar2 = GetDMScriptRoot();
      uVar3 = FUN_007102a4(*(undefined4 *)(iVar2 + 0x4c));
      iVar2 = FUN_00836280(uVar3,iVar1);
      iVar4 = FUN_00425ddc(*(undefined4 *)(iVar2 + 8));
      iVar4 = iVar4 + -1;
      if (-1 < iVar4) {
        do {
          iVar5 = FUN_00834e0c(*(undefined4 *)(iVar2 + 8),iVar4);
          uVar3 = *(undefined4 *)(iVar5 + 0x10);
          iVar5 = GetDMScriptRoot();
          iVar5 = FUN_007102a4(*(undefined4 *)(iVar5 + 0x4c));
          iVar5 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar5 + 0x10) + 0x30),uVar3);
          if (iVar5 != 0) {
            *(undefined1 *)(iVar5 + 0x45) = 1;
          }
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
      iVar1 = iVar1 + -1;
    } while (iVar1 != -1);
  }
  return true;
}


// ====================================================================== //
// addr:      006bcbc0
// name:      SoundManagerRequestSource
// signature: DWS-native: function SoundManagerRequestSource(const slibrary, ssoundname: String): Boolean
// body_size: 61
// callers (0): (none)
// callees (3): FUN_00514d0c, FUN_00862030, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function SoundManagerRequestSource(const slibrary, ssoundname: String): Boolean */

bool __stdcall SoundManagerRequestSource(char *slibrary,char *ssoundname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00862030(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x78),slibrary);
  if (iVar1 != 0) {
    iVar1 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar1 + 0xc) + 0x30),ssoundname);
    if (iVar1 != 0) {
      *(undefined1 *)(iVar1 + 0x45) = 1;
    }
  }
  return false;
}


// ====================================================================== //
// addr:      006bc970
// name:      SoundManagerUnloadAmbientThreads
// signature: DWS-native: function SoundManagerUnloadAmbientThreads(): Boolean
// body_size: 135
// callers (0): (none)
// callees (8): FUN_00425ddc, FUN_00514c80, FUN_00514d0c, FUN_007102a4, FUN_00834e0c, FUN_00836280, FUN_008364a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function SoundManagerUnloadAmbientThreads(): Boolean */

bool __stdcall SoundManagerUnloadAmbientThreads(void)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  iVar1 = GetDMScriptRoot();
  FUN_007102a4(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_008364a4();
  iVar1 = iVar1 + -1;
  if (-1 < iVar1) {
    do {
      iVar2 = GetDMScriptRoot();
      uVar3 = FUN_007102a4(*(undefined4 *)(iVar2 + 0x4c));
      iVar2 = FUN_00836280(uVar3,iVar1);
      iVar4 = FUN_00425ddc(*(undefined4 *)(iVar2 + 8));
      iVar4 = iVar4 + -1;
      if (-1 < iVar4) {
        do {
          iVar5 = FUN_00834e0c(*(undefined4 *)(iVar2 + 8),iVar4);
          uVar3 = *(undefined4 *)(iVar5 + 0x10);
          iVar5 = GetDMScriptRoot();
          iVar5 = FUN_007102a4(*(undefined4 *)(iVar5 + 0x4c));
          iVar5 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar5 + 0x10) + 0x30),uVar3);
          if (iVar5 != 0) {
            FUN_00514c80(iVar5,0);
          }
          iVar4 = iVar4 + -1;
        } while (iVar4 != -1);
      }
      iVar1 = iVar1 + -1;
    } while (iVar1 != -1);
  }
  return true;
}


// ====================================================================== //
// addr:      006bc7b8
// name:      SoundManagerUnloadLibrary
// signature: DWS-native: procedure SoundManagerUnloadLibrary(const slibrary: String)
// body_size: 82
// callers (0): (none)
// callees (5): FUN_00514c80, FUN_008618dc, FUN_00861964, FUN_00862030, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SoundManagerUnloadLibrary(const slibrary: String) */

void __stdcall SoundManagerUnloadLibrary(char *slibrary)

{
  int iVar1;
  int iVar2;
  int iVar3;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00862030(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x78),slibrary);
  if (iVar1 != 0) {
    iVar2 = FUN_00861964(*(undefined4 *)(iVar1 + 0xc));
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        iVar3 = FUN_008618dc(*(undefined4 *)(iVar1 + 0xc),iVar2);
        if (iVar3 != 0) {
          FUN_00514c80(iVar3,0);
        }
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006bc6d4
// name:      SoundManagerUnloadSource
// signature: DWS-native: procedure SoundManagerUnloadSource(const slibrary, ssoundname: String)
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00514c80, FUN_00514d0c, FUN_00862030, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SoundManagerUnloadSource(const slibrary, ssoundname: String) */

void __stdcall SoundManagerUnloadSource(char *slibrary,char *ssoundname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00862030(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x78),slibrary);
  if (iVar1 != 0) {
    iVar1 = FUN_00514d0c(*(undefined4 *)(*(int *)(iVar1 + 0xc) + 0x30),ssoundname);
    if (iVar1 != 0) {
      FUN_00514c80(iVar1,0);
    }
  }
  return;
}


