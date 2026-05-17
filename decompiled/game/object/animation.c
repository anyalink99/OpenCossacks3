// =============================================================== //
// Bucket: game/object/animation
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   GameObjectAnimationControllerStatesExclude                   @ 00653304  body=87, callers=0
//   GameObjectAnimationControllerStatesInclude                   @ 006532ac  body=85, callers=0
//   GetGameObjectAnimationControlerEnabledByHandle               @ 00646088  body=39, callers=0
//   GetGameObjectAnimationCycleCountFrameByHandle                @ 00656330  body=181, callers=0
//   GetGameObjectAnimationCycleIndexByName                       @ 0064ee38  body=48, callers=0
//   GetGameObjectAnimationCycleLeftFrameByHandle                 @ 006563e8  body=290, callers=0
//   GetGameObjectAnimationCycleNameByHandle                      @ 00646028  body=55, callers=0
//   GetGameObjectAnimationCycleNameByIndex                       @ 0064ee68  body=102, callers=0
//   GetGameObjectAnimationCyclesListByHandle                     @ 00656cec  body=82, callers=0
//   GetGameObjectAnimationCyclesModeByHandle                     @ 00649d78  body=58, callers=0
//   GetGameObjectAnimationModeByHandle                           @ 00645df8  body=58, callers=0
//   GetGameObjectAnimationModeIntByHandle                        @ 00645e94  body=42, callers=0
//   SetGameObjectAnimationControlerEnabledByHandle               @ 006460e0  body=38, callers=0
//   SetGameObjectAnimationCyclesListByHandle                     @ 00656c80  body=108, callers=0
//   SetGameObjectAnimationCyclesModeByHandle                     @ 00649db4  body=49, callers=0
//   SetGameObjectAnimationModeByHandle                           @ 00645e64  body=45, callers=0
//   SetGameObjectAnimationModeIntByHandle                        @ 00645ec0  body=32, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00653304
// name:      GameObjectAnimationControllerStatesExclude
// signature: DWS-native: procedure GameObjectAnimationControllerStatesExclude(const gohandle, state: Integer)
// body_size: 87
// callers (0): (none)
// callees (3): FUN_00403eec, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectAnimationControllerStatesExclude(const gohandle, state: Integer)
    */

void __stdcall GameObjectAnimationControllerStatesExclude(int gohandle,int state)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  bool bVar4;
  byte local_8 [4];
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar1 = *(int *)(iVar3 + 0xd4);
    bVar4 = (byte)state < 7;
    if ((byte)state < 8) {
      bVar4 = (*(byte *)(iVar1 + 4 + ((int)(state & 0x7fU) >> 3)) >> (state & 7U) & 1) != 0;
    }
    if (bVar4) {
      FUN_00403eec(local_8,state & 0xff,1);
      *(byte *)(iVar1 + 4) = ~local_8[0] & *(byte *)(*(int *)(iVar3 + 0xd4) + 4);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006532ac
// name:      GameObjectAnimationControllerStatesInclude
// signature: DWS-native: procedure GameObjectAnimationControllerStatesInclude(const gohandle, state: Integer)
// body_size: 85
// callers (0): (none)
// callees (3): FUN_00403eec, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectAnimationControllerStatesInclude(const gohandle, state: Integer)
    */

void __stdcall GameObjectAnimationControllerStatesInclude(int gohandle,int state)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  bool bVar4;
  byte local_8 [4];
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    iVar1 = *(int *)(iVar3 + 0xd4);
    bVar4 = (byte)state < 7;
    if ((byte)state < 8) {
      bVar4 = (*(byte *)(iVar1 + 4 + ((int)(state & 0x7fU) >> 3)) >> (state & 7U) & 1) != 0;
    }
    if (!bVar4) {
      FUN_00403eec(local_8,state & 0xff,1);
      *(byte *)(iVar1 + 4) = local_8[0] | *(byte *)(*(int *)(iVar3 + 0xd4) + 4);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00646088
// name:      GetGameObjectAnimationControlerEnabledByHandle
// signature: DWS-native: function GetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer): Boolean
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086ee24, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer): Boolean
    */

bool __stdcall GetGameObjectAnimationControlerEnabledByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0086ee24(*(undefined4 *)(iVar3 + 0xd4));
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00656330
// name:      GetGameObjectAnimationCycleCountFrameByHandle
// signature: DWS-native: function GetGameObjectAnimationCycleCountFrameByHandle(const gohandle: Integer; const name: String): Integer
// body_size: 181
// callers (0): (none)
// callees (7): FUN_005515a8, FUN_00706090, FUN_007c76a8, FUN_0086e560, FUN_0086e5e4, FUN_0086eb38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectAnimationCycleCountFrameByHandle(const gohandle: Integer; const
   name: String): Integer */

int __stdcall GetGameObjectAnimationCycleCountFrameByHandle(int gohandle,char *name)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  local_8 = 0;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 != 0) && (*(int *)(iVar2 + 0xd4) != 0)) {
    iVar3 = FUN_0086eb38(*(undefined4 *)(*(int *)(iVar2 + 0xd4) + 0xc),name);
    if (iVar3 != 0) {
      local_10 = FUN_0086e5e4(iVar3);
      if (-1 < local_10 + -1) {
        local_c = 0;
        do {
          iVar4 = FUN_0086e560(iVar3,local_c);
          uVar1 = *(undefined4 *)(iVar4 + 8);
          iVar4 = FUN_007c76a8(iVar2);
          iVar4 = FUN_005515a8(*(undefined4 *)(iVar4 + 0x120),uVar1);
          if (iVar4 != 0) {
            iVar5 = FUN_0086e560(iVar3,local_c);
            uVar6 = *(int *)(iVar4 + 0x14) - *(int *)(iVar4 + 0x10);
            uVar7 = (int)uVar6 >> 0x1f;
            local_8 = local_8 + *(int *)(iVar5 + 0xc) * ((uVar6 ^ uVar7) - uVar7);
          }
          local_c = local_c + 1;
          local_10 = local_10 + -1;
        } while (local_10 != 0);
      }
    }
  }
  return local_8;
}


// ====================================================================== //
// addr:      0064ee38
// name:      GetGameObjectAnimationCycleIndexByName
// signature: DWS-native: function GetGameObjectAnimationCycleIndexByName(gohandle: Integer; const animname: String): Integer
// body_size: 48
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007cbe5c, FUN_0086eb58, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectAnimationCycleIndexByName(gohandle: Integer; const animname:
   String): Integer */

int __stdcall GetGameObjectAnimationCycleIndexByName(int gohandle,char *animname)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    uVar1 = FUN_007cbe5c(iVar2);
    iVar2 = FUN_0086eb58(uVar1,animname);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006563e8
// name:      GetGameObjectAnimationCycleLeftFrameByHandle
// signature: DWS-native: function GetGameObjectAnimationCycleLeftFrameByHandle(const gohandle: Integer): Integer
// body_size: 290
// callers (0): (none)
// callees (12): FUN_005515a8, FUN_00706090, FUN_007c76a8, FUN_007c76ec, FUN_007c770c, FUN_007c772c, FUN_0086e560, FUN_0086e5e4, ... +4 more
// ====================================================================== //


/* DWS-native: function GetGameObjectAnimationCycleLeftFrameByHandle(const gohandle: Integer):
   Integer */

int __stdcall GetGameObjectAnimationCycleLeftFrameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  uint uVar10;
  uint uVar11;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  local_8 = 0;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 != 0) && (*(int *)(iVar2 + 0xd4) != 0)) {
    iVar3 = FUN_0086f740(*(undefined4 *)(iVar2 + 0xd4));
    if (iVar3 != 0) {
      iVar4 = FUN_007c770c(iVar2);
      iVar5 = FUN_007c76ec(iVar2);
      uVar10 = iVar4 - iVar5 >> 0x1f;
      uVar1 = FUN_0086f750(*(undefined4 *)(iVar2 + 0xd4));
      iVar6 = FUN_0086e560(iVar3,uVar1);
      iVar6 = *(int *)(iVar6 + 0xc);
      iVar7 = FUN_0086f760(*(undefined4 *)(iVar2 + 0xd4));
      iVar8 = FUN_007c772c(iVar2);
      iVar9 = FUN_007c76ec(iVar2);
      uVar11 = iVar8 - iVar9 >> 0x1f;
      local_8 = ((iVar4 - iVar5 ^ uVar10) - uVar10) * ((iVar6 - iVar7) + 1) -
                ((iVar8 - iVar9 ^ uVar11) - uVar11);
      local_c = FUN_0086f750(*(undefined4 *)(iVar2 + 0xd4));
      local_c = local_c + 1;
      iVar6 = FUN_0086e5e4(iVar3);
      if (local_c <= iVar6 + -1) {
        local_10 = ((iVar6 + -1) - local_c) + 1;
        do {
          iVar6 = FUN_0086e560(iVar3,local_c);
          uVar1 = *(undefined4 *)(iVar6 + 8);
          iVar6 = FUN_007c76a8(iVar2);
          iVar6 = FUN_005515a8(*(undefined4 *)(iVar6 + 0x120),uVar1);
          if (iVar6 != 0) {
            iVar4 = FUN_0086e560(iVar3,local_c);
            uVar10 = *(int *)(iVar6 + 0x14) - *(int *)(iVar6 + 0x10);
            uVar11 = (int)uVar10 >> 0x1f;
            local_8 = local_8 + *(int *)(iVar4 + 0xc) * ((uVar10 ^ uVar11) - uVar11);
          }
          local_c = local_c + 1;
          local_10 = local_10 + -1;
        } while (local_10 != 0);
      }
    }
  }
  return local_8;
}


// ====================================================================== //
// addr:      00646028
// name:      GetGameObjectAnimationCycleNameByHandle
// signature: DWS-native: function GetGameObjectAnimationCycleNameByHandle(gohandle: Integer): String
// body_size: 55
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706090, FUN_0086ee40, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectAnimationCycleNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectAnimationCycleNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_0086ee40(*(undefined4 *)(iVar2 + 0xd4),gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064ee68
// name:      GetGameObjectAnimationCycleNameByIndex
// signature: DWS-native: function GetGameObjectAnimationCycleNameByIndex(gohandle: Integer; animindex: Integer): String
// body_size: 102
// callers (0): (none)
// callees (7): FUN_00405400, FUN_00405454, FUN_00706090, FUN_007cbe5c, FUN_0086e800, FUN_0086ead0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectAnimationCycleNameByIndex(gohandle: Integer; animindex:
   Integer): String */

char * __stdcall GetGameObjectAnimationCycleNameByIndex(int gohandle,int animindex)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  char *pcVar4;
  int in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,animindex);
  if (((iVar2 != 0) && (iVar3 = FUN_007cbe5c(iVar2), iVar3 != 0)) && (-1 < in_stack_0000000c)) {
    FUN_007cbe5c(iVar2);
    iVar3 = FUN_0086ead0();
    if (in_stack_0000000c < iVar3) {
      uVar1 = FUN_007cbe5c(iVar2);
      iVar2 = FUN_0086e800(uVar1,in_stack_0000000c);
      pcVar4 = (char *)FUN_00405454(gohandle,*(undefined4 *)(iVar2 + 0x38));
      return pcVar4;
    }
  }
  pcVar4 = (char *)FUN_00405400(gohandle);
  return pcVar4;
}


// ====================================================================== //
// addr:      00656cec
// name:      GetGameObjectAnimationCyclesListByHandle
// signature: DWS-native: function GetGameObjectAnimationCyclesListByHandle(const gohnd: Integer): String
// body_size: 82
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectAnimationCyclesListByHandle(const gohnd: Integer): String */

char * __stdcall GetGameObjectAnimationCyclesListByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (((iVar2 == 0) || (*(int *)(iVar2 + 0xd4) == 0)) ||
     (*(int *)(*(int *)(iVar2 + 0xd4) + 0xc) == 0)) {
    pcVar3 = (char *)FUN_00405400(gohnd);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohnd,*(undefined4 *)
                                         (*(int *)(*(int *)(iVar2 + 0xd4) + 0xc) + 0x14));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00649d78
// name:      GetGameObjectAnimationCyclesModeByHandle
// signature: DWS-native: function GetGameObjectAnimationCyclesModeByHandle(gohandle: Integer): String
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706090, FUN_00846e74, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectAnimationCyclesModeByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectAnimationCyclesModeByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00846e74(CONCAT31((int3)((uint)*(int *)(iVar2 + 0xd4) >> 8),
                                           *(undefined1 *)(*(int *)(iVar2 + 0xd4) + 0x1c)),gohandle)
    ;
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00645df8
// name:      GetGameObjectAnimationModeByHandle
// signature: DWS-native: function GetGameObjectAnimationModeByHandle(gohandle: Integer): String
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c7784, FUN_00846e1c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectAnimationModeByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectAnimationModeByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00846e1c(0,gohandle);
  }
  else {
    uVar1 = FUN_007c7784(iVar2);
    pcVar3 = (char *)FUN_00846e1c(uVar1,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00645e94
// name:      GetGameObjectAnimationModeIntByHandle
// signature: DWS-native: function GetGameObjectAnimationModeIntByHandle(hnd: Integer): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c7784, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectAnimationModeIntByHandle(hnd: Integer): Integer */

int __stdcall GetGameObjectAnimationModeIntByHandle(int hnd)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_007c7784(iVar2);
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


// ====================================================================== //
// addr:      006460e0
// name:      SetGameObjectAnimationControlerEnabledByHandle
// signature: DWS-native: procedure SetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer; enabled: Boolean)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706090, FUN_0086ee2c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer; enabled:
   Boolean) */

void __stdcall SetGameObjectAnimationControlerEnabledByHandle(int gohandle,bool enabled)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0086ee2c(*(undefined4 *)(iVar2 + 0xd4),enabled);
  }
  return;
}


// ====================================================================== //
// addr:      00656c80
// name:      SetGameObjectAnimationCyclesListByHandle
// signature: DWS-native: procedure SetGameObjectAnimationCyclesListByHandle(const gohnd: Integer; const animcycleslibname: String)
// body_size: 108
// callers (0): (none)
// callees (3): FUN_00706090, FUN_00870094, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectAnimationCyclesListByHandle(const gohnd: Integer; const
   animcycleslibname: String) */

void __stdcall SetGameObjectAnimationCyclesListByHandle(int gohnd,char *animcycleslibname)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 != 0) && (*(int *)(iVar2 + 0xd4) != 0)) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00870094(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x154),
                         animcycleslibname);
    *(int *)(*(int *)(iVar2 + 0xd4) + 0xc) = iVar3;
    if (iVar3 == 0) {
      iVar3 = GetDMScriptRoot();
      *(undefined4 *)(*(int *)(iVar2 + 0xd4) + 0xc) =
           *(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x154) + 0xc);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00649db4
// name:      SetGameObjectAnimationCyclesModeByHandle
// signature: DWS-native: procedure SetGameObjectAnimationCyclesModeByHandle(gohandle: Integer; const animationcyclesmode: String)
// body_size: 49
// callers (0): (none)
// callees (4): FUN_00706090, FUN_00846e94, FUN_0086f168, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectAnimationCyclesModeByHandle(gohandle: Integer; const
   animationcyclesmode: String) */

void __stdcall SetGameObjectAnimationCyclesModeByHandle(int gohandle,char *animationcyclesmode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_00846e94(animationcyclesmode);
    FUN_0086f168(*(undefined4 *)(iVar2 + 0xd4),uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      00645e64
// name:      SetGameObjectAnimationModeByHandle
// signature: DWS-native: procedure SetGameObjectAnimationModeByHandle(gohandle: Integer; const animationmode: String)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c7794, FUN_00846e3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectAnimationModeByHandle(gohandle: Integer; const animationmode:
   String) */

void __stdcall SetGameObjectAnimationModeByHandle(int gohandle,char *animationmode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_00846e3c(animationmode);
    FUN_007c7794(iVar2,uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      00645ec0
// name:      SetGameObjectAnimationModeIntByHandle
// signature: DWS-native: procedure SetGameObjectAnimationModeIntByHandle(hnd, mode: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c7794, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectAnimationModeIntByHandle(hnd, mode: Integer) */

void __stdcall SetGameObjectAnimationModeIntByHandle(int hnd,int mode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if (iVar2 != 0) {
    FUN_007c7794(iVar2,mode & 0xff);
  }
  return;
}


