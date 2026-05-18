// =============================================================== //
// Bucket: game/object/animation
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   GameObjectAnimationControllerStatesExclude                   @ 00653304  body=87, c=0/3
//   GameObjectAnimationControllerStatesInclude                   @ 006532ac  body=85, c=0/3
//   GetGameObjectAnimationControlerEnabledByHandle               @ 00646088  body=39, c=0/3
//   GetGameObjectAnimationCycleCountFrameByHandle                @ 00656330  body=181, c=0/7
//   GetGameObjectAnimationCycleIndexByName                       @ 0064ee38  body=48, c=0/4
//   GetGameObjectAnimationCycleLeftFrameByHandle                 @ 006563e8  body=290, c=0/12
//   GetGameObjectAnimationCycleNameByHandle                      @ 00646028  body=55, c=0/4
//   GetGameObjectAnimationCycleNameByIndex                       @ 0064ee68  body=102, c=0/7
//   GetGameObjectAnimationCyclesListByHandle                     @ 00656cec  body=82, c=0/4
//   GetGameObjectAnimationCyclesModeByHandle                     @ 00649d78  body=58, c=0/4
//   GetGameObjectAnimationModeByHandle                           @ 00645df8  body=58, c=0/4
//   GetGameObjectAnimationModeIntByHandle                        @ 00645e94  body=42, c=0/3
//   SetGameObjectAnimationControlerEnabledByHandle               @ 006460e0  body=38, c=0/3
//   SetGameObjectAnimationCyclesListByHandle                     @ 00656c80  body=108, c=0/3
//   SetGameObjectAnimationCyclesModeByHandle                     @ 00649db4  body=49, c=0/4
//   SetGameObjectAnimationModeByHandle                           @ 00645e64  body=45, c=0/4
//   SetGameObjectAnimationModeIntByHandle                        @ 00645ec0  body=32, c=0/3
//
// =============================================================== //

// --- GameObjectAnimationControllerStatesExclude  @00653304  body=87  c=0/3 ---
//   callees: FUN_00403eec, GetDMScriptRoot, ValidateGameObjectHandle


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
  iVar3 = ValidateGameObjectHandle(uVar2,gohandle);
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


// --- GameObjectAnimationControllerStatesInclude  @006532ac  body=85  c=0/3 ---
//   callees: FUN_00403eec, GetDMScriptRoot, ValidateGameObjectHandle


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
  iVar3 = ValidateGameObjectHandle(uVar2,gohandle);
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


// --- GetGameObjectAnimationControlerEnabledByHandle  @00646088  body=39  c=0/3 ---
//   callees: FUN_0086ee24, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer): Boolean
    */

bool __stdcall GetGameObjectAnimationControlerEnabledByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0086ee24(*(undefined4 *)(iVar3 + 0xd4));
  }
  return (bool)uVar1;
}


// --- GetGameObjectAnimationCycleCountFrameByHandle  @00656330  body=181  c=0/7 ---
//   callees: FUN_005515a8, FUN_007c76a8, FUN_0086e560, FUN_0086e5e4, FUN_0086eb38, GetDMScriptRoot, ValidateGameObjectHandle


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
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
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


// --- GetGameObjectAnimationCycleIndexByName  @0064ee38  body=48  c=0/4 ---
//   callees: FUN_007cbe5c, FUN_0086eb58, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectAnimationCycleIndexByName(gohandle: Integer; const animname:
   String): Integer */

int __stdcall GetGameObjectAnimationCycleIndexByName(int gohandle,char *animname)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    uVar1 = FUN_007cbe5c(iVar2);
    iVar2 = FUN_0086eb58(uVar1,animname);
  }
  return iVar2;
}


// --- GetGameObjectAnimationCycleLeftFrameByHandle  @006563e8  body=290  c=0/12 ---
//   callees: FUN_005515a8, FUN_007c76a8, FUN_007c76ec, FUN_007c770c, FUN_007c772c, FUN_0086e560, FUN_0086e5e4, FUN_0086f740, ... +4 more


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
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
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


// --- GetGameObjectAnimationCycleNameByHandle  @00646028  body=55  c=0/4 ---
//   callees: FUN_0086ee40, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr


/* DWS-native: function GetGameObjectAnimationCycleNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectAnimationCycleNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_0086ee40(*(undefined4 *)(iVar2 + 0xd4),gohandle);
  }
  return pcVar3;
}


// --- GetGameObjectAnimationCycleNameByIndex  @0064ee68  body=102  c=0/7 ---
//   callees: FUN_007cbe5c, FUN_0086e800, FUN_0086ead0, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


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
  iVar2 = ValidateGameObjectHandle(uVar1,animindex);
  if (((iVar2 != 0) && (iVar3 = FUN_007cbe5c(iVar2), iVar3 != 0)) && (-1 < in_stack_0000000c)) {
    FUN_007cbe5c(iVar2);
    iVar3 = FUN_0086ead0();
    if (in_stack_0000000c < iVar3) {
      uVar1 = FUN_007cbe5c(iVar2);
      iVar2 = FUN_0086e800(uVar1,in_stack_0000000c);
      pcVar4 = (char *)_System_LStrAsg(gohandle,*(undefined4 *)(iVar2 + 0x38));
      return pcVar4;
    }
  }
  pcVar4 = (char *)_System_LStrClr(gohandle);
  return pcVar4;
}


// --- GetGameObjectAnimationCyclesListByHandle  @00656cec  body=82  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectAnimationCyclesListByHandle(const gohnd: Integer): String */

char * __stdcall GetGameObjectAnimationCyclesListByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (((iVar2 == 0) || (*(int *)(iVar2 + 0xd4) == 0)) ||
     (*(int *)(*(int *)(iVar2 + 0xd4) + 0xc) == 0)) {
    pcVar3 = (char *)_System_LStrClr(gohnd);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(gohnd,*(undefined4 *)
                                            (*(int *)(*(int *)(iVar2 + 0xd4) + 0xc) + 0x14));
  }
  return pcVar3;
}


// --- GetGameObjectAnimationCyclesModeByHandle  @00649d78  body=58  c=0/4 ---
//   callees: FUN_00846e74, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr


/* DWS-native: function GetGameObjectAnimationCyclesModeByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectAnimationCyclesModeByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00846e74(CONCAT31((int3)((uint)*(int *)(iVar2 + 0xd4) >> 8),
                                           *(undefined1 *)(*(int *)(iVar2 + 0xd4) + 0x1c)),gohandle)
    ;
  }
  return pcVar3;
}


// --- GetGameObjectAnimationModeByHandle  @00645df8  body=58  c=0/4 ---
//   callees: FUN_007c7784, FUN_00846e1c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectAnimationModeByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectAnimationModeByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00846e1c(0,gohandle);
  }
  else {
    uVar1 = FUN_007c7784(iVar2);
    pcVar3 = (char *)FUN_00846e1c(uVar1,gohandle);
  }
  return pcVar3;
}


// --- GetGameObjectAnimationModeIntByHandle  @00645e94  body=42  c=0/3 ---
//   callees: FUN_007c7784, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectAnimationModeIntByHandle(hnd: Integer): Integer */

int __stdcall GetGameObjectAnimationModeIntByHandle(int hnd)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,hnd);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_007c7784(iVar2);
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


// --- SetGameObjectAnimationControlerEnabledByHandle  @006460e0  body=38  c=0/3 ---
//   callees: FUN_0086ee2c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectAnimationControlerEnabledByHandle(gohandle: Integer; enabled:
   Boolean) */

void __stdcall SetGameObjectAnimationControlerEnabledByHandle(int gohandle,bool enabled)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_0086ee2c(*(undefined4 *)(iVar2 + 0xd4),enabled);
  }
  return;
}


// --- SetGameObjectAnimationCyclesListByHandle  @00656c80  body=108  c=0/3 ---
//   callees: FUN_00870094, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectAnimationCyclesListByHandle(const gohnd: Integer; const
   animcycleslibname: String) */

void __stdcall SetGameObjectAnimationCyclesListByHandle(int gohnd,char *animcycleslibname)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohnd);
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


// --- SetGameObjectAnimationCyclesModeByHandle  @00649db4  body=49  c=0/4 ---
//   callees: FUN_00846e94, FUN_0086f168, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectAnimationCyclesModeByHandle(gohandle: Integer; const
   animationcyclesmode: String) */

void __stdcall SetGameObjectAnimationCyclesModeByHandle(int gohandle,char *animationcyclesmode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_00846e94(animationcyclesmode);
    FUN_0086f168(*(undefined4 *)(iVar2 + 0xd4),uVar1);
  }
  return;
}


// --- SetGameObjectAnimationModeByHandle  @00645e64  body=45  c=0/4 ---
//   callees: FUN_007c7794, FUN_00846e3c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectAnimationModeByHandle(gohandle: Integer; const animationmode:
   String) */

void __stdcall SetGameObjectAnimationModeByHandle(int gohandle,char *animationmode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_00846e3c(animationmode);
    FUN_007c7794(iVar2,uVar1);
  }
  return;
}


// --- SetGameObjectAnimationModeIntByHandle  @00645ec0  body=32  c=0/3 ---
//   callees: FUN_007c7794, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectAnimationModeIntByHandle(hnd, mode: Integer) */

void __stdcall SetGameObjectAnimationModeIntByHandle(int hnd,int mode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,hnd);
  if (iVar2 != 0) {
    FUN_007c7794(iVar2,mode & 0xff);
  }
  return;
}


