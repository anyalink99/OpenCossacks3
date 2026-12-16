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
//   callees: BehaviourListClear, FUN_006d890c, GameObjectHasBehaviours, GetGameObjectBehaviours


/* DWS-native: procedure BaseObjectBehaviourClear(const objhnd: Integer) */

void __stdcall BaseObjectBehaviourClear(int objhnd)

{
  char cVar1;
  int iVar2;
  undefined *self;
  
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    cVar1 = GameObjectHasBehaviours(iVar2);
    if (cVar1 != '\0') {
      self = (undefined *)GetGameObjectBehaviours(iVar2);
      BehaviourListClear(self);
    }
  }
  return;
}


// --- BaseObjectBehaviourCreate  @006dda3c  body=171  c=0/8 ---
//   callees: BehaviourClassByName, BehaviourListAdd, BehaviourListFindByClass, FUN_006d890c, GetDMScriptRoot, GetGameObjectBehaviours, _System_IsClass, thunk_FUN_004047b0


/* DWS-native: function BaseObjectBehaviourCreate(const objhnd: Integer; const classname: String;
   uniq: Boolean; usecurrentparser: Boolean): Integer */

int __stdcall BaseObjectBehaviourCreate(int objhnd,char *classname,bool uniq,bool usecurrentparser)

{
  char cVar1;
  bool bVar2;
  int iVar3;
  undefined *classref;
  undefined *obj;
  DMScriptRoot *pDVar4;
  int *list;
  
  list = (int *)0x0;
  iVar3 = FUN_006d890c(objhnd);
  if (iVar3 != 0) {
    classref = BehaviourClassByName(classname);
    if (classref != (undefined *)0x0) {
      cVar1 = thunk_FUN_004047b0(classref,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        obj = (undefined *)GetGameObjectBehaviours(iVar3);
        list = (int *)BehaviourListFindByClass(obj,classref);
        if ((list == (int *)0x0) || (!uniq)) {
          list = (int *)GetGameObjectBehaviours(iVar3);
          BehaviourListAdd((undefined *)list,classref);
        }
        bVar2 = _System_IsClass((undefined *)list,(undefined *)&PTR_FUN_00612334);
        if (bVar2) {
          pDVar4 = GetDMScriptRoot();
          list[7] = (int)pDVar4->submanager;
          list[6] = (int)FUN_007175f0;
        }
        if (usecurrentparser) {
          pDVar4 = GetDMScriptRoot();
          (**(code **)(*list + 0x68))(list,*(undefined4 *)&pDVar4->field_0x74);
        }
        (**(code **)(*list + 0x70))();
      }
    }
  }
  return (int)list;
}


// --- BaseObjectBehaviourCreateWithKey  @006ddae8  body=260  c=0/10 ---
//   callees: BehaviourClassByName, BehaviourListAdd, BehaviourListItemAt, FUN_004c4a74, FUN_004c4c38, FUN_006d890c, GetDMScriptRoot, GetGameObjectBehaviours, ... +2 more


/* DWS-native: function BaseObjectBehaviourCreateWithKey(const objhnd: Integer; const classname,
   key: String; usecurrentparser: Boolean): Integer */

int __stdcall
BaseObjectBehaviourCreateWithKey(int objhnd,char *classname,char *key,bool usecurrentparser)

{
  char cVar1;
  bool bVar2;
  int iVar3;
  undefined *behaviour;
  undefined4 uVar4;
  int iVar5;
  int *piVar6;
  DMScriptRoot *pDVar7;
  int *list;
  
  list = (int *)0x0;
  iVar3 = FUN_006d890c(objhnd);
  if (iVar3 != 0) {
    behaviour = BehaviourClassByName(classname);
    if (behaviour != (undefined *)0x0) {
      cVar1 = thunk_FUN_004047b0(behaviour,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (key == (char *)0x0) {
          list = (int *)GetGameObjectBehaviours(iVar3);
          BehaviourListAdd((undefined *)list,behaviour);
        }
        else {
          uVar4 = GetGameObjectBehaviours(iVar3);
          iVar5 = FUN_004c4c38(uVar4,key,behaviour);
          if (iVar5 < 0) {
            piVar6 = (int *)GetGameObjectBehaviours(iVar3);
            cVar1 = (**(code **)(*piVar6 + 0x18))(piVar6,behaviour);
            if (cVar1 != '\0') {
              uVar4 = GetGameObjectBehaviours(iVar3);
              list = (int *)FUN_004c4a74(uVar4,behaviour);
              if (list != (int *)0x0) {
                (**(code **)(*list + 0xc))(list,key);
              }
            }
          }
          else {
            uVar4 = GetGameObjectBehaviours(iVar3);
            list = (int *)BehaviourListItemAt(uVar4,iVar5);
          }
        }
        if (list != (int *)0x0) {
          bVar2 = _System_IsClass((undefined *)list,(undefined *)&PTR_FUN_00612334);
          if (bVar2) {
            pDVar7 = GetDMScriptRoot();
            list[7] = (int)pDVar7->submanager;
            list[6] = (int)FUN_007175f0;
          }
          if (usecurrentparser) {
            pDVar7 = GetDMScriptRoot();
            (**(code **)(*list + 0x68))(list,*(undefined4 *)&pDVar7->field_0x74);
          }
          (**(code **)(*list + 0x70))();
        }
      }
    }
  }
  return (int)list;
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
//   callees: BehaviourListClear, FUN_004cc430, FUN_004cc458, FUN_006d890c


/* DWS-native: procedure BaseObjectEffectClear(objhnd: Integer) */

void __stdcall BaseObjectEffectClear(int objhnd)

{
  char cVar1;
  int iVar2;
  undefined *self;
  
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    cVar1 = FUN_004cc458(iVar2);
    if (cVar1 != '\0') {
      self = (undefined *)FUN_004cc430(iVar2);
      BehaviourListClear(self);
    }
  }
  return;
}


// --- BaseObjectEffectCreate  @006de14c  body=152  c=0/7 ---
//   callees: BehaviourClassByName, BehaviourListAdd, FUN_004c4a74, FUN_004cc430, FUN_006d890c, GetDMScriptRoot, thunk_FUN_004047b0


/* DWS-native: function BaseObjectEffectCreate(objhnd: Integer; const classname: String; uniq:
   Boolean; usecurrentparser: Boolean): Integer */

int __stdcall BaseObjectEffectCreate(int objhnd,char *classname,bool uniq,bool usecurrentparser)

{
  char cVar1;
  int iVar2;
  undefined *behaviour;
  int *piVar3;
  undefined4 uVar4;
  DMScriptRoot *pDVar5;
  int *list;
  
  list = (int *)0x0;
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    behaviour = BehaviourClassByName(classname);
    if (behaviour != (undefined *)0x0) {
      cVar1 = thunk_FUN_004047b0(behaviour,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (uniq) {
          list = (int *)FUN_004cc430(iVar2);
          BehaviourListAdd((undefined *)list,behaviour);
        }
        else {
          piVar3 = (int *)FUN_004cc430(iVar2);
          cVar1 = (**(code **)(*piVar3 + 0x18))(piVar3,behaviour);
          if (cVar1 != '\0') {
            uVar4 = FUN_004cc430(iVar2);
            list = (int *)FUN_004c4a74(uVar4,behaviour);
          }
        }
        if (list != (int *)0x0) {
          if (usecurrentparser) {
            pDVar5 = GetDMScriptRoot();
            (**(code **)(*list + 0x68))(list,*(undefined4 *)&pDVar5->field_0x74);
          }
          (**(code **)(*list + 0x70))();
        }
      }
    }
  }
  return (int)list;
}


// --- BaseObjectEffectCreateWithKey  @006de1e4  body=225  c=0/9 ---
//   callees: BehaviourClassByName, BehaviourListAdd, FUN_004c4a74, FUN_004c4c38, FUN_004cc430, FUN_004ccca0, FUN_006d890c, GetDMScriptRoot, ... +1 more


/* DWS-native: function BaseObjectEffectCreateWithKey(objhnd: Integer; const classname, key: String;
   usecurrentparser: Boolean): Integer */

int __stdcall
BaseObjectEffectCreateWithKey(int objhnd,char *classname,char *key,bool usecurrentparser)

{
  char cVar1;
  int iVar2;
  undefined *behaviour;
  undefined4 uVar3;
  int iVar4;
  int *piVar5;
  DMScriptRoot *pDVar6;
  int *list;
  
  list = (int *)0x0;
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    behaviour = BehaviourClassByName(classname);
    if (behaviour != (undefined *)0x0) {
      cVar1 = thunk_FUN_004047b0(behaviour,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (key == (char *)0x0) {
          list = (int *)FUN_004cc430(iVar2);
          BehaviourListAdd((undefined *)list,behaviour);
        }
        else {
          uVar3 = FUN_004cc430(iVar2);
          iVar4 = FUN_004c4c38(uVar3,key,behaviour);
          if (iVar4 < 0) {
            piVar5 = (int *)FUN_004cc430(iVar2);
            cVar1 = (**(code **)(*piVar5 + 0x18))(piVar5,behaviour);
            if (cVar1 != '\0') {
              uVar3 = FUN_004cc430(iVar2);
              list = (int *)FUN_004c4a74(uVar3,behaviour);
              if (list != (int *)0x0) {
                (**(code **)(*list + 0xc))(list,key);
              }
            }
          }
          else {
            uVar3 = FUN_004cc430(iVar2);
            list = (int *)FUN_004ccca0(uVar3,iVar4);
          }
        }
        if (list != (int *)0x0) {
          if (usecurrentparser) {
            pDVar6 = GetDMScriptRoot();
            (**(code **)(*list + 0x68))(list,*(undefined4 *)&pDVar6->field_0x74);
          }
          (**(code **)(*list + 0x70))();
        }
      }
    }
  }
  return (int)list;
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
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_0000000c;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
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
//   callees: BehaviourClassByName, BehaviourListFindByClass, FUN_006d890c, GameObjectHasBehaviours, GetGameObjectBehaviours, thunk_FUN_004047b0


/* DWS-native: function GetBaseObjectBehaviourByClassName(const objhnd: Integer; const classname:
   String): Integer */

int __stdcall GetBaseObjectBehaviourByClassName(int objhnd,char *classname)

{
  char cVar1;
  int iVar2;
  undefined *classref;
  undefined *puVar3;
  
  puVar3 = (undefined *)0x0;
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    cVar1 = GameObjectHasBehaviours(iVar2);
    if (cVar1 != '\0') {
      classref = BehaviourClassByName(classname);
      if (classref != (undefined *)0x0) {
        cVar1 = thunk_FUN_004047b0(classref,&PTR_FUN_004c66f8);
        if (cVar1 != '\0') {
          puVar3 = (undefined *)GetGameObjectBehaviours(iVar2);
          puVar3 = BehaviourListFindByClass(puVar3,classref);
        }
      }
    }
  }
  return (int)puVar3;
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
//   callees: BehaviourClassByName, BehaviourListFindByClass, FUN_004cc430, FUN_004cc458, FUN_006d890c, thunk_FUN_004047b0


/* DWS-native: function GetBaseObjectEffectByClassName(objhnd: Integer; const classname: String):
   Integer */

int __stdcall GetBaseObjectEffectByClassName(int objhnd,char *classname)

{
  char cVar1;
  int iVar2;
  undefined *classref;
  undefined *puVar3;
  
  puVar3 = (undefined *)0x0;
  iVar2 = FUN_006d890c(objhnd);
  if (iVar2 != 0) {
    cVar1 = FUN_004cc458(iVar2);
    if (cVar1 != '\0') {
      classref = BehaviourClassByName(classname);
      if (classref != (undefined *)0x0) {
        cVar1 = thunk_FUN_004047b0(classref,&PTR_FUN_004c66f8);
        if (cVar1 != '\0') {
          puVar3 = (undefined *)FUN_004cc430(iVar2);
          puVar3 = BehaviourListFindByClass(puVar3,classref);
        }
      }
    }
  }
  return (int)puVar3;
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


