// =============================================================== //
// Bucket: base
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   BaseObjectBehaviourClear                                     @ 006ddbec  body=46, callers=0
//   BaseObjectBehaviourCreate                                    @ 006dda3c  body=171, callers=0
//   BaseObjectBehaviourCreateWithKey                             @ 006ddae8  body=260, callers=0
//   BaseObjectBehavioursAssign                                   @ 006ddc1c  body=60, callers=0
//   BaseObjectEffectClear                                        @ 006de2c8  body=46, callers=0
//   BaseObjectEffectCreate                                       @ 006de14c  body=152, callers=0
//   BaseObjectEffectCreateWithKey                                @ 006de1e4  body=225, callers=0
//   BaseObjectEffectsAssign                                      @ 006ddc58  body=60, callers=0
//   GetBaseNameOfObjectByIndex                                   @ 006aa68c  body=62, callers=0
//   GetBaseObjectBehaviourByClassName                            @ 006ddc94  body=89, callers=0
//   GetBaseObjectBehaviourByIndex                                @ 006ddd50  body=81, callers=0
//   GetBaseObjectBehaviourByKey                                  @ 006ddcf0  body=93, callers=0
//   GetBaseObjectBehaviourCount                                  @ 006ddda4  body=48, callers=0
//   GetBaseObjectEffectByClassName                               @ 006de2f8  body=89, callers=0
//   GetBaseObjectEffectByIndex                                   @ 006de3b4  body=81, callers=0
//   GetBaseObjectEffectByKey                                     @ 006de354  body=93, callers=0
//   GetBaseObjectEffectCount                                     @ 006de408  body=48, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006ddbec
// name:      BaseObjectBehaviourClear
// signature: DWS-native: procedure BaseObjectBehaviourClear(const objhnd: Integer)
// body_size: 46
// callers (0): (none)
// callees (4): FUN_004c4b00, FUN_004cc3e4, FUN_004cc40c, FUN_006d890c
// ====================================================================== //


/* DWS-native: procedure BaseObjectBehaviourClear(const objhnd: Integer) */

void __stdcall BaseObjectBehaviourClear(int objhnd)

{
  char cVar1;
  int iVar2;
  
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    cVar1 = FUN_004cc40c(iVar2);
    if (cVar1 != '\0') {
      FUN_004cc3e4(iVar2);
      FUN_004c4b00();
    }
  }
  return;
}


// ====================================================================== //
// addr:      006dda3c
// name:      BaseObjectBehaviourCreate
// signature: DWS-native: function BaseObjectBehaviourCreate(const objhnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer
// body_size: 171
// callers (0): (none)
// callees (8): FUN_0040470c, FUN_004c4254, FUN_004c4a80, FUN_004c4ba0, FUN_004cc3e4, FUN_006d890c, GetDMScriptRoot, thunk_FUN_004047b0
// ====================================================================== //


/* DWS-native: function BaseObjectBehaviourCreate(const objhnd: Integer; const classname: String;
   uniq: Boolean; usecurrentparser: Boolean): Integer */

int __stdcall BaseObjectBehaviourCreate(int objhnd,char *classname,bool uniq,bool usecurrentparser)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int *piVar5;
  
  piVar5 = (int *)0x0;
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    iVar3 = FUN_004c4254(classname);
    if (iVar3 != 0) {
      cVar1 = thunk_FUN_004047b0(iVar3,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        uVar4 = FUN_004cc3e4(iVar2);
        piVar5 = (int *)FUN_004c4ba0(uVar4,iVar3);
        if ((piVar5 == (int *)0x0) || (!uniq)) {
          uVar4 = FUN_004cc3e4(iVar2);
          piVar5 = (int *)FUN_004c4a80(uVar4,iVar3);
        }
        cVar1 = FUN_0040470c(piVar5,&PTR_FUN_00612334);
        if (cVar1 != '\0') {
          iVar2 = GetDMScriptRoot();
          piVar5[7] = *(int *)(iVar2 + 0x4c);
          piVar5[6] = (int)FUN_007175f0;
        }
        if (usecurrentparser) {
          iVar2 = GetDMScriptRoot();
          (**(code **)(*piVar5 + 0x68))(piVar5,*(undefined4 *)(iVar2 + 0x74));
        }
        (**(code **)(*piVar5 + 0x70))();
      }
    }
  }
  return (int)piVar5;
}


// ====================================================================== //
// addr:      006ddae8
// name:      BaseObjectBehaviourCreateWithKey
// signature: DWS-native: function BaseObjectBehaviourCreateWithKey(const objhnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer
// body_size: 260
// callers (0): (none)
// callees (10): FUN_0040470c, FUN_004c4254, FUN_004c4a74, FUN_004c4a80, FUN_004c4c38, FUN_004cc3e4, FUN_004cc8bc, FUN_006d890c, ... +2 more
// ====================================================================== //


/* DWS-native: function BaseObjectBehaviourCreateWithKey(const objhnd: Integer; const classname,
   key: String; usecurrentparser: Boolean): Integer */

int __stdcall
BaseObjectBehaviourCreateWithKey(int objhnd,char *classname,char *key,bool usecurrentparser)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int *piVar6;
  int *piVar7;
  
  piVar7 = (int *)0x0;
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    iVar3 = FUN_004c4254(classname);
    if (iVar3 != 0) {
      cVar1 = thunk_FUN_004047b0(iVar3,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (key == (char *)0x0) {
          uVar4 = FUN_004cc3e4(iVar2);
          piVar7 = (int *)FUN_004c4a80(uVar4,iVar3);
        }
        else {
          uVar4 = FUN_004cc3e4(iVar2);
          iVar5 = FUN_004c4c38(uVar4,key,iVar3);
          if (iVar5 < 0) {
            piVar6 = (int *)FUN_004cc3e4(iVar2);
            cVar1 = (**(code **)(*piVar6 + 0x18))(piVar6,iVar3);
            if (cVar1 != '\0') {
              uVar4 = FUN_004cc3e4(iVar2);
              piVar7 = (int *)FUN_004c4a74(uVar4,iVar3);
              if (piVar7 != (int *)0x0) {
                (**(code **)(*piVar7 + 0xc))(piVar7,key);
              }
            }
          }
          else {
            uVar4 = FUN_004cc3e4(iVar2);
            piVar7 = (int *)FUN_004cc8bc(uVar4,iVar5);
          }
        }
        if (piVar7 != (int *)0x0) {
          cVar1 = FUN_0040470c(piVar7,&PTR_FUN_00612334);
          if (cVar1 != '\0') {
            iVar2 = GetDMScriptRoot();
            piVar7[7] = *(int *)(iVar2 + 0x4c);
            piVar7[6] = (int)FUN_007175f0;
          }
          if (usecurrentparser) {
            iVar2 = GetDMScriptRoot();
            (**(code **)(*piVar7 + 0x68))(piVar7,*(undefined4 *)(iVar2 + 0x74));
          }
          (**(code **)(*piVar7 + 0x70))();
        }
      }
    }
  }
  return (int)piVar7;
}


// ====================================================================== //
// addr:      006ddc1c
// name:      BaseObjectBehavioursAssign
// signature: DWS-native: procedure BaseObjectBehavioursAssign(const srchnd, dsthnd: Integer)
// body_size: 60
// callers (0): (none)
// callees (2): FUN_004cc3e4, FUN_006d890c
// ====================================================================== //


/* DWS-native: procedure BaseObjectBehavioursAssign(const srchnd, dsthnd: Integer) */

void __stdcall BaseObjectBehavioursAssign(int srchnd,int dsthnd)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  int *piVar4;
  
  iVar1 = FUN_006d890c(srchnd);
  iVar2 = FUN_006d890c(dsthnd);
  if ((iVar1 != 0) && (iVar2 != 0)) {
    uVar3 = FUN_004cc3e4(iVar1);
    piVar4 = (int *)FUN_004cc3e4(iVar2);
    (**(code **)(*piVar4 + 8))(piVar4,uVar3);
  }
  return;
}


// ====================================================================== //
// addr:      006de2c8
// name:      BaseObjectEffectClear
// signature: DWS-native: procedure BaseObjectEffectClear(objhnd: Integer)
// body_size: 46
// callers (0): (none)
// callees (4): FUN_004c4b00, FUN_004cc430, FUN_004cc458, FUN_006d890c
// ====================================================================== //


/* DWS-native: procedure BaseObjectEffectClear(objhnd: Integer) */

void __stdcall BaseObjectEffectClear(int objhnd)

{
  char cVar1;
  int iVar2;
  
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    cVar1 = FUN_004cc458(iVar2);
    if (cVar1 != '\0') {
      FUN_004cc430(iVar2);
      FUN_004c4b00();
    }
  }
  return;
}


// ====================================================================== //
// addr:      006de14c
// name:      BaseObjectEffectCreate
// signature: DWS-native: function BaseObjectEffectCreate(objhnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer
// body_size: 152
// callers (0): (none)
// callees (7): FUN_004c4254, FUN_004c4a74, FUN_004c4a80, FUN_004cc430, FUN_006d890c, GetDMScriptRoot, thunk_FUN_004047b0
// ====================================================================== //


/* DWS-native: function BaseObjectEffectCreate(objhnd: Integer; const classname: String; uniq:
   Boolean; usecurrentparser: Boolean): Integer */

int __stdcall BaseObjectEffectCreate(int objhnd,char *classname,bool uniq,bool usecurrentparser)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int *piVar5;
  int *piVar6;
  
  piVar6 = (int *)0x0;
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    iVar3 = FUN_004c4254(classname);
    if (iVar3 != 0) {
      cVar1 = thunk_FUN_004047b0(iVar3,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (uniq) {
          uVar4 = FUN_004cc430(iVar2);
          piVar6 = (int *)FUN_004c4a80(uVar4,iVar3);
        }
        else {
          piVar5 = (int *)FUN_004cc430(iVar2);
          cVar1 = (**(code **)(*piVar5 + 0x18))(piVar5,iVar3);
          if (cVar1 != '\0') {
            uVar4 = FUN_004cc430(iVar2);
            piVar6 = (int *)FUN_004c4a74(uVar4,iVar3);
          }
        }
        if (piVar6 != (int *)0x0) {
          if (usecurrentparser) {
            iVar2 = GetDMScriptRoot();
            (**(code **)(*piVar6 + 0x68))(piVar6,*(undefined4 *)(iVar2 + 0x74));
          }
          (**(code **)(*piVar6 + 0x70))();
        }
      }
    }
  }
  return (int)piVar6;
}


// ====================================================================== //
// addr:      006de1e4
// name:      BaseObjectEffectCreateWithKey
// signature: DWS-native: function BaseObjectEffectCreateWithKey(objhnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer
// body_size: 225
// callers (0): (none)
// callees (9): FUN_004c4254, FUN_004c4a74, FUN_004c4a80, FUN_004c4c38, FUN_004cc430, FUN_004ccca0, FUN_006d890c, GetDMScriptRoot, ... +1 more
// ====================================================================== //


/* DWS-native: function BaseObjectEffectCreateWithKey(objhnd: Integer; const classname, key: String;
   usecurrentparser: Boolean): Integer */

int __stdcall
BaseObjectEffectCreateWithKey(int objhnd,char *classname,char *key,bool usecurrentparser)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int *piVar6;
  int *piVar7;
  
  piVar7 = (int *)0x0;
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    iVar3 = FUN_004c4254(classname);
    if (iVar3 != 0) {
      cVar1 = thunk_FUN_004047b0(iVar3,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (key == (char *)0x0) {
          uVar4 = FUN_004cc430(iVar2);
          piVar7 = (int *)FUN_004c4a80(uVar4,iVar3);
        }
        else {
          uVar4 = FUN_004cc430(iVar2);
          iVar5 = FUN_004c4c38(uVar4,key,iVar3);
          if (iVar5 < 0) {
            piVar6 = (int *)FUN_004cc430(iVar2);
            cVar1 = (**(code **)(*piVar6 + 0x18))(piVar6,iVar3);
            if (cVar1 != '\0') {
              uVar4 = FUN_004cc430(iVar2);
              piVar7 = (int *)FUN_004c4a74(uVar4,iVar3);
              if (piVar7 != (int *)0x0) {
                (**(code **)(*piVar7 + 0xc))(piVar7,key);
              }
            }
          }
          else {
            uVar4 = FUN_004cc430(iVar2);
            piVar7 = (int *)FUN_004ccca0(uVar4,iVar5);
          }
        }
        if (piVar7 != (int *)0x0) {
          if (usecurrentparser) {
            iVar2 = GetDMScriptRoot();
            (**(code **)(*piVar7 + 0x68))(piVar7,*(undefined4 *)(iVar2 + 0x74));
          }
          (**(code **)(*piVar7 + 0x70))();
        }
      }
    }
  }
  return (int)piVar7;
}


// ====================================================================== //
// addr:      006ddc58
// name:      BaseObjectEffectsAssign
// signature: DWS-native: procedure BaseObjectEffectsAssign(const srchnd, dsthnd: Integer)
// body_size: 60
// callers (0): (none)
// callees (2): FUN_004cc430, FUN_006d890c
// ====================================================================== //


/* DWS-native: procedure BaseObjectEffectsAssign(const srchnd, dsthnd: Integer) */

void __stdcall BaseObjectEffectsAssign(int srchnd,int dsthnd)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  int *piVar4;
  
  iVar1 = FUN_006d890c(srchnd);
  iVar2 = FUN_006d890c(dsthnd);
  if ((iVar1 != 0) && (iVar2 != 0)) {
    uVar3 = FUN_004cc430(iVar1);
    piVar4 = (int *)FUN_004cc430(iVar2);
    (**(code **)(*piVar4 + 8))(piVar4,uVar3);
  }
  return;
}


// ====================================================================== //
// addr:      006aa68c
// name:      GetBaseNameOfObjectByIndex
// signature: DWS-native: function GetBaseNameOfObjectByIndex(const racename: String; index: Integer): String
// body_size: 62
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00572aac, FUN_00572df0, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetBaseNameOfObjectByIndex(const racename: String; index: Integer): String
    */

char * __stdcall GetBaseNameOfObjectByIndex(char *racename,int index)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572df0(uVar2,index);
  if (iVar1 == 0) {
    pcVar3 = (char *)FUN_00405400(racename);
  }
  else {
    pcVar3 = (char *)FUN_00572aac(iVar1,in_stack_0000000c,racename);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006ddc94
// name:      GetBaseObjectBehaviourByClassName
// signature: DWS-native: function GetBaseObjectBehaviourByClassName(const objhnd: Integer; const classname: String): Integer
// body_size: 89
// callers (0): (none)
// callees (6): FUN_004c4254, FUN_004c4ba0, FUN_004cc3e4, FUN_004cc40c, FUN_006d890c, thunk_FUN_004047b0
// ====================================================================== //


/* DWS-native: function GetBaseObjectBehaviourByClassName(const objhnd: Integer; const classname:
   String): Integer */

int __stdcall GetBaseObjectBehaviourByClassName(int objhnd,char *classname)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  
  iVar5 = 0;
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    cVar1 = FUN_004cc40c(iVar2);
    if (cVar1 != '\0') {
      iVar3 = FUN_004c4254(classname);
      if (iVar3 != 0) {
        cVar1 = thunk_FUN_004047b0(iVar3,&PTR_FUN_004c66f8);
        if (cVar1 != '\0') {
          uVar4 = FUN_004cc3e4(iVar2);
          iVar5 = FUN_004c4ba0(uVar4,iVar3);
        }
      }
    }
  }
  return iVar5;
}


// ====================================================================== //
// addr:      006ddd50
// name:      GetBaseObjectBehaviourByIndex
// signature: DWS-native: function GetBaseObjectBehaviourByIndex(const objhnd: Integer; const index: Integer): Integer
// body_size: 81
// callers (0): (none)
// callees (4): FUN_004cc3e4, FUN_004cc40c, FUN_004cc8bc, FUN_006d890c
// ====================================================================== //


/* DWS-native: function GetBaseObjectBehaviourByIndex(const objhnd: Integer; const index: Integer):
   Integer */

int __stdcall GetBaseObjectBehaviourByIndex(int objhnd,int index)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  
  iVar4 = 0;
  iVar2 = FUN_006d890c(objhnd);
  if ((iVar2 != 0) && (cVar1 = FUN_004cc40c(iVar2), cVar1 != '\0')) {
    if ((index < 0) || (iVar4 = FUN_004cc3e4(iVar2), *(int *)(iVar4 + 0xc) <= index)) {
      iVar4 = 0;
    }
    else {
      uVar3 = FUN_004cc3e4(iVar2);
      iVar4 = FUN_004cc8bc(uVar3,index);
    }
  }
  return iVar4;
}


// ====================================================================== //
// addr:      006ddcf0
// name:      GetBaseObjectBehaviourByKey
// signature: DWS-native: function GetBaseObjectBehaviourByKey(const objhnd: Integer; const key: String): Integer
// body_size: 93
// callers (0): (none)
// callees (5): FUN_004c4bf0, FUN_004cc3e4, FUN_004cc40c, FUN_004cc8bc, FUN_006d890c
// ====================================================================== //


/* DWS-native: function GetBaseObjectBehaviourByKey(const objhnd: Integer; const key: String):
   Integer */

int __stdcall GetBaseObjectBehaviourByKey(int objhnd,char *key)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  iVar5 = 0;
  iVar2 = FUN_006d890c(objhnd);
  if ((iVar2 != 0) && (cVar1 = FUN_004cc40c(iVar2), cVar1 != '\0')) {
    uVar3 = FUN_004cc3e4(iVar2);
    iVar5 = FUN_004c4bf0(uVar3,key);
    if ((iVar5 < 0) || (iVar4 = FUN_004cc3e4(iVar2), *(int *)(iVar4 + 0xc) <= iVar5)) {
      iVar5 = 0;
    }
    else {
      uVar3 = FUN_004cc3e4(iVar2);
      iVar5 = FUN_004cc8bc(uVar3,iVar5);
    }
  }
  return iVar5;
}


// ====================================================================== //
// addr:      006ddda4
// name:      GetBaseObjectBehaviourCount
// signature: DWS-native: function GetBaseObjectBehaviourCount(const objhnd: Integer): Integer
// body_size: 48
// callers (0): (none)
// callees (3): FUN_004cc3e4, FUN_004cc40c, FUN_006d890c
// ====================================================================== //


/* DWS-native: function GetBaseObjectBehaviourCount(const objhnd: Integer): Integer */

int __stdcall GetBaseObjectBehaviourCount(int objhnd)

{
  char cVar1;
  int iVar2;
  
  iVar2 = FUN_006d890c(objhnd);
  if ((iVar2 != 0) && (cVar1 = FUN_004cc40c(iVar2), cVar1 != '\0')) {
    iVar2 = FUN_004cc3e4(iVar2);
    return *(int *)(iVar2 + 0xc);
  }
  return 0;
}


// ====================================================================== //
// addr:      006de2f8
// name:      GetBaseObjectEffectByClassName
// signature: DWS-native: function GetBaseObjectEffectByClassName(objhnd: Integer; const classname: String): Integer
// body_size: 89
// callers (0): (none)
// callees (6): FUN_004c4254, FUN_004c4ba0, FUN_004cc430, FUN_004cc458, FUN_006d890c, thunk_FUN_004047b0
// ====================================================================== //


/* DWS-native: function GetBaseObjectEffectByClassName(objhnd: Integer; const classname: String):
   Integer */

int __stdcall GetBaseObjectEffectByClassName(int objhnd,char *classname)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  
  iVar5 = 0;
  iVar2 = FUN_006d890c(objhnd);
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


// ====================================================================== //
// addr:      006de3b4
// name:      GetBaseObjectEffectByIndex
// signature: DWS-native: function GetBaseObjectEffectByIndex(objhnd: Integer; const index: Integer): Integer
// body_size: 81
// callers (0): (none)
// callees (4): FUN_004cc430, FUN_004cc458, FUN_004ccca0, FUN_006d890c
// ====================================================================== //


/* DWS-native: function GetBaseObjectEffectByIndex(objhnd: Integer; const index: Integer): Integer
    */

int __stdcall GetBaseObjectEffectByIndex(int objhnd,int index)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  
  iVar4 = 0;
  iVar2 = FUN_006d890c(objhnd);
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


// ====================================================================== //
// addr:      006de354
// name:      GetBaseObjectEffectByKey
// signature: DWS-native: function GetBaseObjectEffectByKey(objhnd: Integer; const key: String): Integer
// body_size: 93
// callers (0): (none)
// callees (5): FUN_004c4bf0, FUN_004cc430, FUN_004cc458, FUN_004ccca0, FUN_006d890c
// ====================================================================== //


/* DWS-native: function GetBaseObjectEffectByKey(objhnd: Integer; const key: String): Integer */

int __stdcall GetBaseObjectEffectByKey(int objhnd,char *key)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  iVar5 = 0;
  iVar2 = FUN_006d890c(objhnd);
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


// ====================================================================== //
// addr:      006de408
// name:      GetBaseObjectEffectCount
// signature: DWS-native: function GetBaseObjectEffectCount(objhnd: Integer): Integer
// body_size: 48
// callers (0): (none)
// callees (3): FUN_004cc430, FUN_004cc458, FUN_006d890c
// ====================================================================== //


/* DWS-native: function GetBaseObjectEffectCount(objhnd: Integer): Integer */

int __stdcall GetBaseObjectEffectCount(int objhnd)

{
  char cVar1;
  int iVar2;
  
  iVar2 = FUN_006d890c(objhnd);
  if ((iVar2 != 0) && (cVar1 = FUN_004cc458(iVar2), cVar1 != '\0')) {
    iVar2 = FUN_004cc430(iVar2);
    return *(int *)(iVar2 + 0xc);
  }
  return 0;
}


