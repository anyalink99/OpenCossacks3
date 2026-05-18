// =============================================================== //
// Bucket: base
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   BaseObjectBehaviourClear                                     @ 006ddbec  body=46, c=0/4
//   BaseObjectBehaviourCreate                                    @ 006dda3c  body=171, c=0/8
//   BaseObjectBehaviourCreateWithKey                             @ 006ddae8  body=260, c=0/10
//   BaseObjectBehavioursAssign                                   @ 006ddc1c  body=60, c=0/2
//   BaseObjectEffectClear                                        @ 006de2c8  body=46, c=0/4
//   BaseObjectEffectCreate                                       @ 006de14c  body=152, c=0/7
//   BaseObjectEffectCreateWithKey                                @ 006de1e4  body=225, c=0/9
//   BaseObjectEffectsAssign                                      @ 006ddc58  body=60, c=0/2
//   GetBaseNameOfObjectByIndex                                   @ 006aa68c  body=62, c=0/5
//   GetBaseObjectBehaviourByClassName                            @ 006ddc94  body=89, c=0/6
//   GetBaseObjectBehaviourByIndex                                @ 006ddd50  body=81, c=0/4
//   GetBaseObjectBehaviourByKey                                  @ 006ddcf0  body=93, c=0/5
//   GetBaseObjectBehaviourCount                                  @ 006ddda4  body=48, c=0/3
//   GetBaseObjectEffectByClassName                               @ 006de2f8  body=89, c=0/6
//   GetBaseObjectEffectByIndex                                   @ 006de3b4  body=81, c=0/4
//   GetBaseObjectEffectByKey                                     @ 006de354  body=93, c=0/5
//   GetBaseObjectEffectCount                                     @ 006de408  body=48, c=0/3
//
// =============================================================== //

// --- BaseObjectBehaviourClear  @006ddbec  body=46  c=0/4 ---
//   callees: FUN_004c4b00, FUN_006d890c, GameObjectHasBehaviours, GetGameObjectBehaviours


/* DWS-native: procedure BaseObjectBehaviourClear(const objhnd: Integer) */

void __stdcall BaseObjectBehaviourClear(int objhnd)

{
  char cVar1;
  int iVar2;
  
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    cVar1 = GameObjectHasBehaviours(iVar2);
    if (cVar1 != '\0') {
      GetGameObjectBehaviours(iVar2);
      FUN_004c4b00();
    }
  }
  return;
}


// --- BaseObjectBehaviourCreate  @006dda3c  body=171  c=0/8 ---
//   callees: FUN_004c4254, FUN_004c4a80, FUN_004c4ba0, FUN_006d890c, GetDMScriptRoot, GetGameObjectBehaviours, _System_IsClass, thunk_FUN_004047b0


/* DWS-native: function BaseObjectBehaviourCreate(const objhnd: Integer; const classname: String;
   uniq: Boolean; usecurrentparser: Boolean): Integer */

int __stdcall BaseObjectBehaviourCreate(int objhnd,char *classname,bool uniq,bool usecurrentparser)

{
  char cVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  undefined *puVar6;
  int *obj;
  
  obj = (int *)0x0;
  iVar3 = FUN_006d890c(objhnd);
  if (iVar3 != 0) {
    iVar4 = FUN_004c4254(classname);
    if (iVar4 != 0) {
      cVar1 = thunk_FUN_004047b0(iVar4,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        uVar5 = GetGameObjectBehaviours(iVar3);
        obj = (int *)FUN_004c4ba0(uVar5,iVar4);
        if ((obj == (int *)0x0) || (!uniq)) {
          uVar5 = GetGameObjectBehaviours(iVar3);
          obj = (int *)FUN_004c4a80(uVar5,iVar4);
        }
        bVar2 = _System_IsClass((undefined *)obj,(undefined *)&PTR_FUN_00612334);
        if (bVar2) {
          puVar6 = GetDMScriptRoot();
          obj[7] = *(int *)(puVar6 + 0x4c);
          obj[6] = (int)FUN_007175f0;
        }
        if (usecurrentparser) {
          puVar6 = GetDMScriptRoot();
          (**(code **)(*obj + 0x68))(obj,*(undefined4 *)(puVar6 + 0x74));
        }
        (**(code **)(*obj + 0x70))();
      }
    }
  }
  return (int)obj;
}


// --- BaseObjectBehaviourCreateWithKey  @006ddae8  body=260  c=0/10 ---
//   callees: BehaviourListItemAt, FUN_004c4254, FUN_004c4a74, FUN_004c4a80, FUN_004c4c38, FUN_006d890c, GetDMScriptRoot, GetGameObjectBehaviours, ... +2 more


/* DWS-native: function BaseObjectBehaviourCreateWithKey(const objhnd: Integer; const classname,
   key: String; usecurrentparser: Boolean): Integer */

int __stdcall
BaseObjectBehaviourCreateWithKey(int objhnd,char *classname,char *key,bool usecurrentparser)

{
  char cVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  int *piVar7;
  undefined *puVar8;
  int *obj;
  
  obj = (int *)0x0;
  iVar3 = FUN_006d890c(objhnd);
  if (iVar3 != 0) {
    iVar4 = FUN_004c4254(classname);
    if (iVar4 != 0) {
      cVar1 = thunk_FUN_004047b0(iVar4,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (key == (char *)0x0) {
          uVar5 = GetGameObjectBehaviours(iVar3);
          obj = (int *)FUN_004c4a80(uVar5,iVar4);
        }
        else {
          uVar5 = GetGameObjectBehaviours(iVar3);
          iVar6 = FUN_004c4c38(uVar5,key,iVar4);
          if (iVar6 < 0) {
            piVar7 = (int *)GetGameObjectBehaviours(iVar3);
            cVar1 = (**(code **)(*piVar7 + 0x18))(piVar7,iVar4);
            if (cVar1 != '\0') {
              uVar5 = GetGameObjectBehaviours(iVar3);
              obj = (int *)FUN_004c4a74(uVar5,iVar4);
              if (obj != (int *)0x0) {
                (**(code **)(*obj + 0xc))(obj,key);
              }
            }
          }
          else {
            uVar5 = GetGameObjectBehaviours(iVar3);
            obj = (int *)BehaviourListItemAt(uVar5,iVar6);
          }
        }
        if (obj != (int *)0x0) {
          bVar2 = _System_IsClass((undefined *)obj,(undefined *)&PTR_FUN_00612334);
          if (bVar2) {
            puVar8 = GetDMScriptRoot();
            obj[7] = *(int *)(puVar8 + 0x4c);
            obj[6] = (int)FUN_007175f0;
          }
          if (usecurrentparser) {
            puVar8 = GetDMScriptRoot();
            (**(code **)(*obj + 0x68))(obj,*(undefined4 *)(puVar8 + 0x74));
          }
          (**(code **)(*obj + 0x70))();
        }
      }
    }
  }
  return (int)obj;
}


// --- BaseObjectBehavioursAssign  @006ddc1c  body=60  c=0/2 ---
//   callees: FUN_006d890c, GetGameObjectBehaviours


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
    uVar3 = GetGameObjectBehaviours(iVar1);
    piVar4 = (int *)GetGameObjectBehaviours(iVar2);
    (**(code **)(*piVar4 + 8))(piVar4,uVar3);
  }
  return;
}


// --- BaseObjectEffectClear  @006de2c8  body=46  c=0/4 ---
//   callees: FUN_004c4b00, FUN_004cc430, FUN_004cc458, FUN_006d890c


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


// --- BaseObjectEffectCreate  @006de14c  body=152  c=0/7 ---
//   callees: FUN_004c4254, FUN_004c4a74, FUN_004c4a80, FUN_004cc430, FUN_006d890c, GetDMScriptRoot, thunk_FUN_004047b0


/* DWS-native: function BaseObjectEffectCreate(objhnd: Integer; const classname: String; uniq:
   Boolean; usecurrentparser: Boolean): Integer */

int __stdcall BaseObjectEffectCreate(int objhnd,char *classname,bool uniq,bool usecurrentparser)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int *piVar5;
  undefined *puVar6;
  int *piVar7;
  
  piVar7 = (int *)0x0;
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    iVar3 = FUN_004c4254(classname);
    if (iVar3 != 0) {
      cVar1 = thunk_FUN_004047b0(iVar3,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (uniq) {
          uVar4 = FUN_004cc430(iVar2);
          piVar7 = (int *)FUN_004c4a80(uVar4,iVar3);
        }
        else {
          piVar5 = (int *)FUN_004cc430(iVar2);
          cVar1 = (**(code **)(*piVar5 + 0x18))(piVar5,iVar3);
          if (cVar1 != '\0') {
            uVar4 = FUN_004cc430(iVar2);
            piVar7 = (int *)FUN_004c4a74(uVar4,iVar3);
          }
        }
        if (piVar7 != (int *)0x0) {
          if (usecurrentparser) {
            puVar6 = GetDMScriptRoot();
            (**(code **)(*piVar7 + 0x68))(piVar7,*(undefined4 *)(puVar6 + 0x74));
          }
          (**(code **)(*piVar7 + 0x70))();
        }
      }
    }
  }
  return (int)piVar7;
}


// --- BaseObjectEffectCreateWithKey  @006de1e4  body=225  c=0/9 ---
//   callees: FUN_004c4254, FUN_004c4a74, FUN_004c4a80, FUN_004c4c38, FUN_004cc430, FUN_004ccca0, FUN_006d890c, GetDMScriptRoot, ... +1 more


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
  undefined *puVar7;
  int *piVar8;
  
  piVar8 = (int *)0x0;
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    iVar3 = FUN_004c4254(classname);
    if (iVar3 != 0) {
      cVar1 = thunk_FUN_004047b0(iVar3,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (key == (char *)0x0) {
          uVar4 = FUN_004cc430(iVar2);
          piVar8 = (int *)FUN_004c4a80(uVar4,iVar3);
        }
        else {
          uVar4 = FUN_004cc430(iVar2);
          iVar5 = FUN_004c4c38(uVar4,key,iVar3);
          if (iVar5 < 0) {
            piVar6 = (int *)FUN_004cc430(iVar2);
            cVar1 = (**(code **)(*piVar6 + 0x18))(piVar6,iVar3);
            if (cVar1 != '\0') {
              uVar4 = FUN_004cc430(iVar2);
              piVar8 = (int *)FUN_004c4a74(uVar4,iVar3);
              if (piVar8 != (int *)0x0) {
                (**(code **)(*piVar8 + 0xc))(piVar8,key);
              }
            }
          }
          else {
            uVar4 = FUN_004cc430(iVar2);
            piVar8 = (int *)FUN_004ccca0(uVar4,iVar5);
          }
        }
        if (piVar8 != (int *)0x0) {
          if (usecurrentparser) {
            puVar7 = GetDMScriptRoot();
            (**(code **)(*piVar8 + 0x68))(piVar8,*(undefined4 *)(puVar7 + 0x74));
          }
          (**(code **)(*piVar8 + 0x70))();
        }
      }
    }
  }
  return (int)piVar8;
}


// --- BaseObjectEffectsAssign  @006ddc58  body=60  c=0/2 ---
//   callees: FUN_004cc430, FUN_006d890c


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


// --- GetBaseNameOfObjectByIndex  @006aa68c  body=62  c=0/5 ---
//   callees: FUN_00572aac, FUN_00572df0, FUN_00710068, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetBaseNameOfObjectByIndex(const racename: String; index: Integer): String
    */

char * __stdcall GetBaseNameOfObjectByIndex(char *racename,int index)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_0000000c;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(puVar1 + 0x4c));
  iVar3 = FUN_00572df0(uVar2,index);
  if (iVar3 == 0) {
    pcVar4 = _System_LStrClr((char **)racename);
  }
  else {
    pcVar4 = (char *)FUN_00572aac(iVar3,in_stack_0000000c,racename);
  }
  return pcVar4;
}


// --- GetBaseObjectBehaviourByClassName  @006ddc94  body=89  c=0/6 ---
//   callees: FUN_004c4254, FUN_004c4ba0, FUN_006d890c, GameObjectHasBehaviours, GetGameObjectBehaviours, thunk_FUN_004047b0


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
    cVar1 = GameObjectHasBehaviours(iVar2);
    if (cVar1 != '\0') {
      iVar3 = FUN_004c4254(classname);
      if (iVar3 != 0) {
        cVar1 = thunk_FUN_004047b0(iVar3,&PTR_FUN_004c66f8);
        if (cVar1 != '\0') {
          uVar4 = GetGameObjectBehaviours(iVar2);
          iVar5 = FUN_004c4ba0(uVar4,iVar3);
        }
      }
    }
  }
  return iVar5;
}


// --- GetBaseObjectBehaviourByIndex  @006ddd50  body=81  c=0/4 ---
//   callees: BehaviourListItemAt, FUN_006d890c, GameObjectHasBehaviours, GetGameObjectBehaviours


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
  if ((iVar2 != 0) && (cVar1 = GameObjectHasBehaviours(iVar2), cVar1 != '\0')) {
    if ((index < 0) || (iVar4 = GetGameObjectBehaviours(iVar2), *(int *)(iVar4 + 0xc) <= index)) {
      iVar4 = 0;
    }
    else {
      uVar3 = GetGameObjectBehaviours(iVar2);
      iVar4 = BehaviourListItemAt(uVar3,index);
    }
  }
  return iVar4;
}


// --- GetBaseObjectBehaviourByKey  @006ddcf0  body=93  c=0/5 ---
//   callees: BehaviourListItemAt, FUN_004c4bf0, FUN_006d890c, GameObjectHasBehaviours, GetGameObjectBehaviours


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
  if ((iVar2 != 0) && (cVar1 = GameObjectHasBehaviours(iVar2), cVar1 != '\0')) {
    uVar3 = GetGameObjectBehaviours(iVar2);
    iVar5 = FUN_004c4bf0(uVar3,key);
    if ((iVar5 < 0) || (iVar4 = GetGameObjectBehaviours(iVar2), *(int *)(iVar4 + 0xc) <= iVar5)) {
      iVar5 = 0;
    }
    else {
      uVar3 = GetGameObjectBehaviours(iVar2);
      iVar5 = BehaviourListItemAt(uVar3,iVar5);
    }
  }
  return iVar5;
}


// --- GetBaseObjectBehaviourCount  @006ddda4  body=48  c=0/3 ---
//   callees: FUN_006d890c, GameObjectHasBehaviours, GetGameObjectBehaviours


/* DWS-native: function GetBaseObjectBehaviourCount(const objhnd: Integer): Integer */

int __stdcall GetBaseObjectBehaviourCount(int objhnd)

{
  char cVar1;
  int iVar2;
  
  iVar2 = FUN_006d890c(objhnd);
  if ((iVar2 != 0) && (cVar1 = GameObjectHasBehaviours(iVar2), cVar1 != '\0')) {
    iVar2 = GetGameObjectBehaviours(iVar2);
    return *(int *)(iVar2 + 0xc);
  }
  return 0;
}


// --- GetBaseObjectEffectByClassName  @006de2f8  body=89  c=0/6 ---
//   callees: FUN_004c4254, FUN_004c4ba0, FUN_004cc430, FUN_004cc458, FUN_006d890c, thunk_FUN_004047b0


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


// --- GetBaseObjectEffectByIndex  @006de3b4  body=81  c=0/4 ---
//   callees: FUN_004cc430, FUN_004cc458, FUN_004ccca0, FUN_006d890c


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


// --- GetBaseObjectEffectByKey  @006de354  body=93  c=0/5 ---
//   callees: FUN_004c4bf0, FUN_004cc430, FUN_004cc458, FUN_004ccca0, FUN_006d890c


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


// --- GetBaseObjectEffectCount  @006de408  body=48  c=0/3 ---
//   callees: FUN_004cc430, FUN_004cc458, FUN_006d890c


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


