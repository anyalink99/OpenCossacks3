// =============================================================== //
// Bucket: behaviour
// Functions: 38
// =============================================================== //
//
// Table of contents:
//   BehaviourClear                                               @ 006dd844  body=51, c=0/5
//   BehaviourClearRequested                                      @ 006dd878  body=110, c=0/8
//   BehaviourCreate                                              @ 006dd688  body=176, c=0/8
//   BehaviourCreateWithKey                                       @ 006dd738  body=265, c=0/10
//   BehaviourDestroy                                             @ 006dd66c  body=26, c=0/1
//   BehaviourInertiaApplyForce                                   @ 006de9ac  body=83, c=0/5
//   BehaviourInertiaApplyTorque                                  @ 006dea00  body=69, c=0/4
//   BehaviourInertiaApplyTranslationAcceleration                 @ 006de958  body=83, c=0/5
//   BehaviourInertiaMirrorTranslation                            @ 006dea48  body=24, c=0/2
//   BehaviourInertiaSurfaceBounce                                @ 006dea60  body=61, c=0/3
//   GetBehaviourAffineVectorProperty                             @ 006de884  body=60, c=0/1
//   GetBehaviourBaseObject                                       @ 006de538  body=34, c=0/2
//   GetBehaviourBoolProperty                                     @ 006de79c  body=31, c=0/1
//   GetBehaviourByClassName                                      @ 006dd8e8  body=94, c=0/7
//   GetBehaviourByIndex                                          @ 006dd9ac  body=86, c=0/5
//   GetBehaviourByKey                                            @ 006dd948  body=98, c=0/6
//   GetBehaviourClassName                                        @ 006de470  body=71, c=0/4
//   GetBehaviourCount                                            @ 006dda04  body=53, c=0/4
//   GetBehaviourFloatProperty                                    @ 006de7dc  body=43, c=0/1
//   GetBehaviourIndex                                            @ 006de438  body=28, c=0/2
//   GetBehaviourIntProperty                                      @ 006de7bc  body=31, c=0/1
//   GetBehaviourKey                                              @ 006de4b8  body=47, c=0/3
//   GetBehaviourPropertiesToParser                               @ 006de5a4  body=70, c=0/3
//   GetBehaviourPropertiesToParserByHandle                       @ 006de628  body=63, c=0/3
//   GetBehaviourStringProperty                                   @ 006de808  body=49, c=0/2
//   GetBehaviourUniqueItem                                       @ 006dd638  body=49, c=0/2
//   GetBehaviourVectorProperty                                   @ 006de83c  body=71, c=0/1
//   IsBehaviour                                                  @ 006de580  body=33, c=0/1
//   SetBehaviourAffineVectorProperty                             @ 006de778  body=36, c=0/1
//   SetBehaviourBoolProperty                                     @ 006de69c  body=32, c=0/1
//   SetBehaviourFloatProperty                                    @ 006de6dc  body=30, c=0/1
//   SetBehaviourIndex                                            @ 006de454  body=27, c=0/2
//   SetBehaviourIntProperty                                      @ 006de6bc  body=32, c=0/1
//   SetBehaviourKey                                              @ 006de4e8  body=67, c=0/3
//   SetBehaviourPropertiesFromParser                             @ 006de5ec  body=57, c=0/2
//   SetBehaviourPropertiesFromParserByHandle                     @ 006de668  body=50, c=0/2
//   SetBehaviourStringProperty                                   @ 006de6fc  body=71, c=0/3
//   SetBehaviourVectorProperty                                   @ 006de750  body=39, c=0/1
//
// =============================================================== //

// --- BehaviourClear  @006dd844  body=51  c=0/5 ---
//   callees: BehaviourListClear, GameObjectHasBehaviours, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: procedure BehaviourClear(gohnd: Integer) */

void __stdcall BehaviourClear(int gohnd)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined *self;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    cVar1 = GameObjectHasBehaviours(pTVar2);
    if (cVar1 != '\0') {
      self = (undefined *)GetGameObjectBehaviours(pTVar2);
      BehaviourListClear(self);
    }
  }
  return;
}


// --- BehaviourClearRequested  @006dd878  body=110  c=0/8 ---
//   callees: BehaviourListItemAt, FUN_004c442c, FUN_00828728, GameObjectHasBehaviours, GetDMScriptRoot, GetGameObjectBehaviours, GetSoundManager, ValidateGameObjectHandle


/* DWS-native: procedure BehaviourClearRequested(gohnd: Integer) */

void __stdcall BehaviourClearRequested(int gohnd)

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
    cVar1 = GameObjectHasBehaviours(pTVar3);
    if (cVar1 != '\0') {
      iVar4 = GetGameObjectBehaviours(pTVar3);
      iVar4 = *(int *)(iVar4 + 0xc) + -1;
      if (-1 < iVar4) {
        do {
          uVar5 = GetGameObjectBehaviours(pTVar3);
          uVar5 = BehaviourListItemAt(uVar5,iVar4);
          FUN_004c442c(uVar5,0);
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


// --- BehaviourCreate  @006dd688  body=176  c=0/8 ---
//   callees: BehaviourClassByName, BehaviourListAdd, BehaviourListFindByClass, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle, _System_IsClass, thunk_FUN_004047b0


/* DWS-native: function BehaviourCreate(gohnd: Integer; const classname: String; uniq: Boolean;
   usecurrentparser: Boolean): Integer */

int __stdcall BehaviourCreate(int gohnd,char *classname,bool uniq,bool usecurrentparser)

{
  char cVar1;
  bool bVar2;
  DMScriptRoot *pDVar3;
  TGameObject *pTVar4;
  undefined *classref;
  undefined *obj;
  int *list;
  
  list = (int *)0x0;
  pDVar3 = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)pDVar3,gohnd);
  if (pTVar4 != (TGameObject *)0x0) {
    classref = BehaviourClassByName(classname);
    if (classref != (undefined *)0x0) {
      cVar1 = thunk_FUN_004047b0(classref,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        obj = (undefined *)GetGameObjectBehaviours(pTVar4);
        list = (int *)BehaviourListFindByClass(obj,classref);
        if ((list == (int *)0x0) || (!uniq)) {
          list = (int *)GetGameObjectBehaviours(pTVar4);
          BehaviourListAdd((undefined *)list,classref);
        }
        bVar2 = _System_IsClass((undefined *)list,(undefined *)&PTR_FUN_00612334);
        if (bVar2) {
          pDVar3 = GetDMScriptRoot();
          list[7] = (int)pDVar3->submanager;
          list[6] = (int)FUN_007175f0;
        }
        if (usecurrentparser) {
          pDVar3 = GetDMScriptRoot();
          (**(code **)(*list + 0x68))(list,*(undefined4 *)&pDVar3->field_0x74);
        }
        (**(code **)(*list + 0x70))();
      }
    }
  }
  return (int)list;
}


// --- BehaviourCreateWithKey  @006dd738  body=265  c=0/10 ---
//   callees: BehaviourClassByName, BehaviourListAdd, BehaviourListItemAt, FUN_004c4a74, FUN_004c4c38, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle, ... +2 more


/* DWS-native: function BehaviourCreateWithKey(gohnd: Integer; const classname, key: String;
   usecurrentparser: Boolean): Integer */

int __stdcall BehaviourCreateWithKey(int gohnd,char *classname,char *key,bool usecurrentparser)

{
  char cVar1;
  bool bVar2;
  DMScriptRoot *pDVar3;
  TGameObject *pTVar4;
  undefined *behaviour;
  undefined4 uVar5;
  int iVar6;
  int *piVar7;
  int *list;
  
  list = (int *)0x0;
  pDVar3 = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)pDVar3,gohnd);
  if (pTVar4 != (TGameObject *)0x0) {
    behaviour = BehaviourClassByName(classname);
    if (behaviour != (undefined *)0x0) {
      cVar1 = thunk_FUN_004047b0(behaviour,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        if (key == (char *)0x0) {
          list = (int *)GetGameObjectBehaviours(pTVar4);
          BehaviourListAdd((undefined *)list,behaviour);
        }
        else {
          uVar5 = GetGameObjectBehaviours(pTVar4);
          iVar6 = FUN_004c4c38(uVar5,key,behaviour);
          if (iVar6 < 0) {
            piVar7 = (int *)GetGameObjectBehaviours(pTVar4);
            cVar1 = (**(code **)(*piVar7 + 0x18))(piVar7,behaviour);
            if (cVar1 != '\0') {
              uVar5 = GetGameObjectBehaviours(pTVar4);
              list = (int *)FUN_004c4a74(uVar5,behaviour);
              if (list != (int *)0x0) {
                (**(code **)(*list + 0xc))(list,key);
              }
            }
          }
          else {
            uVar5 = GetGameObjectBehaviours(pTVar4);
            list = (int *)BehaviourListItemAt(uVar5,iVar6);
          }
        }
        if (list != (int *)0x0) {
          bVar2 = _System_IsClass((undefined *)list,(undefined *)&PTR_FUN_00612334);
          if (bVar2) {
            pDVar3 = GetDMScriptRoot();
            list[7] = (int)pDVar3->submanager;
            list[6] = (int)FUN_007175f0;
          }
          if (usecurrentparser) {
            pDVar3 = GetDMScriptRoot();
            (**(code **)(*list + 0x68))(list,*(undefined4 *)&pDVar3->field_0x74);
          }
          (**(code **)(*list + 0x70))();
        }
      }
    }
  }
  return (int)list;
}


// --- BehaviourDestroy  @006dd66c  body=26  c=0/1 ---
//   callees: _ResolveBehaviourHandle


/* DWS-native: procedure BehaviourDestroy(behaviour: Integer) */

void __stdcall BehaviourDestroy(int behaviour)

{
  int *piVar1;
  
  piVar1 = (int *)_ResolveBehaviourHandle(behaviour);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + -4))(piVar1,1);
  }
  return;
}


// --- BehaviourInertiaApplyForce  @006de9ac  body=83  c=0/5 ---
//   callees: FUN_005f2908, FUN_006d87a4, GetDMScriptRoot, _TCadencer_GetCurrentDelta, _Vector_Init4Reversed


/* DWS-native: procedure BehaviourInertiaApplyForce(behaviour: Integer; forcex, forcey, forcez,
   forcew: Float) */

void __stdcall
BehaviourInertiaApplyForce(int behaviour,float forcex,float forcey,float forcez,float forcew)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  undefined4 extraout_ECX;
  undefined1 local_24 [16];
  undefined4 local_14;
  undefined4 local_10;
  
  iVar1 = FUN_006d87a4(behaviour);
  if (iVar1 != 0) {
    pDVar2 = GetDMScriptRoot();
    _TCadencer_GetCurrentDelta(pDVar2->submanager->cadencer,&local_14);
    _Vector_Init4Reversed(local_24);
    FUN_005f2908(iVar1,local_24,extraout_ECX,local_14,local_10);
  }
  return;
}


// --- BehaviourInertiaApplyTorque  @006dea00  body=69  c=0/4 ---
//   callees: FUN_005f295c, FUN_006d87a4, GetDMScriptRoot, _TCadencer_GetCurrentDelta


/* DWS-native: procedure BehaviourInertiaApplyTorque(behaviour: Integer; turntorque, rolltorque,
   pitchtorque: Float) */

void __stdcall
BehaviourInertiaApplyTorque(int behaviour,float turntorque,float rolltorque,float pitchtorque)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  undefined1 local_14 [16];
  
  iVar1 = FUN_006d87a4(behaviour);
  if (iVar1 != 0) {
    pDVar2 = GetDMScriptRoot();
    _TCadencer_GetCurrentDelta(pDVar2->submanager->cadencer,local_14);
    FUN_005f295c(iVar1);
  }
  return;
}


// --- BehaviourInertiaApplyTranslationAcceleration  @006de958  body=83  c=0/5 ---
//   callees: FUN_005f28c8, FUN_006d87a4, GetDMScriptRoot, _TCadencer_GetCurrentDelta, _Vector_Init4Reversed


/* DWS-native: procedure BehaviourInertiaApplyTranslationAcceleration(behaviour: Integer; accelx,
   accely, accelz, accelw: Float) */

void __stdcall
BehaviourInertiaApplyTranslationAcceleration
          (int behaviour,float accelx,float accely,float accelz,float accelw)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  undefined4 extraout_ECX;
  undefined1 local_24 [16];
  undefined4 local_14;
  undefined4 local_10;
  
  iVar1 = FUN_006d87a4(behaviour);
  if (iVar1 != 0) {
    pDVar2 = GetDMScriptRoot();
    _TCadencer_GetCurrentDelta(pDVar2->submanager->cadencer,&local_14);
    _Vector_Init4Reversed(local_24);
    FUN_005f28c8(iVar1,local_24,extraout_ECX,local_14,local_10);
  }
  return;
}


// --- BehaviourInertiaMirrorTranslation  @006dea48  body=24  c=0/2 ---
//   callees: FUN_005f29b0, FUN_006d87a4


/* DWS-native: procedure BehaviourInertiaMirrorTranslation(behaviour: Integer) */

void __stdcall BehaviourInertiaMirrorTranslation(int behaviour)

{
  int iVar1;
  
  iVar1 = FUN_006d87a4(behaviour);
  if (iVar1 != 0) {
    FUN_005f29b0();
  }
  return;
}


// --- BehaviourInertiaSurfaceBounce  @006dea60  body=61  c=0/3 ---
//   callees: FUN_005f29bc, FUN_006d87a4, _Vector_Init4Reversed


/* DWS-native: procedure BehaviourInertiaSurfaceBounce(behaviour: Integer; surfacenormalx,
   surfacenormaly, surfacenormalz, surfacenormalw, restitution: Float) */

void __stdcall
BehaviourInertiaSurfaceBounce
          (int behaviour,float surfacenormalx,float surfacenormaly,float surfacenormalz,
          float surfacenormalw,float restitution)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined1 local_14 [16];
  
  iVar1 = FUN_006d87a4(behaviour);
  if (iVar1 != 0) {
    _Vector_Init4Reversed(local_14);
    FUN_005f29bc(iVar1,local_14,extraout_ECX,restitution);
  }
  return;
}


// --- GetBehaviourAffineVectorProperty  @006de884  body=60  c=0/1 ---
//   callees: _ResolveBehaviourHandle


/* DWS-native: procedure GetBehaviourAffineVectorProperty(behaviour: Integer; const name: String;
   var x, y, z: Float) */

void __stdcall GetBehaviourAffineVectorProperty(int behaviour,char *name,float *x,float y,float z)

{
  int *piVar1;
  
  piVar1 = (int *)_ResolveBehaviourHandle(behaviour);
  if (piVar1 == (int *)0x0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    (**(code **)(*piVar1 + 100))(piVar1,name,x,z,y);
  }
  return;
}


// --- GetBehaviourBaseObject  @006de538  body=34  c=0/2 ---
//   callees: _Behaviour_GetBaseObject, _ResolveBehaviourHandle


/* DWS-native: function GetBehaviourBaseObject(behaviour: Integer): Integer */

int __stdcall GetBehaviourBaseObject(int behaviour)

{
  int iVar1;
  
  iVar1 = _ResolveBehaviourHandle(behaviour);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = _Behaviour_GetBaseObject(iVar1);
  }
  return iVar1;
}


// --- GetBehaviourBoolProperty  @006de79c  body=31  c=0/1 ---
//   callees: _ResolveBehaviourHandle


/* DWS-native: function GetBehaviourBoolProperty(behaviour: Integer; const name: String): Boolean */

bool __stdcall GetBehaviourBoolProperty(int behaviour,char *name)

{
  undefined1 uVar1;
  int *piVar2;
  
  piVar2 = (int *)_ResolveBehaviourHandle(behaviour);
  if (piVar2 == (int *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)(*piVar2 + 0x50))(piVar2,name);
  }
  return (bool)uVar1;
}


// --- GetBehaviourByClassName  @006dd8e8  body=94  c=0/7 ---
//   callees: BehaviourClassByName, BehaviourListFindByClass, GameObjectHasBehaviours, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle, thunk_FUN_004047b0


/* DWS-native: function GetBehaviourByClassName(gohnd: Integer; const classname: String): Integer */

int __stdcall GetBehaviourByClassName(int gohnd,char *classname)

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
    cVar1 = GameObjectHasBehaviours(pTVar2);
    if (cVar1 != '\0') {
      classref = BehaviourClassByName(classname);
      if (classref != (undefined *)0x0) {
        cVar1 = thunk_FUN_004047b0(classref,&PTR_FUN_004c66f8);
        if (cVar1 != '\0') {
          puVar3 = (undefined *)GetGameObjectBehaviours(pTVar2);
          puVar3 = BehaviourListFindByClass(puVar3,classref);
        }
      }
    }
  }
  return (int)puVar3;
}


// --- GetBehaviourByIndex  @006dd9ac  body=86  c=0/5 ---
//   callees: BehaviourListItemAt, GameObjectHasBehaviours, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GetBehaviourByIndex(gohnd: Integer; const index: Integer): Integer */

int __stdcall GetBehaviourByIndex(int gohnd,int index)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  undefined4 uVar3;
  int iVar4;
  
  iVar4 = 0;
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar2 != (TGameObject *)0x0) && (cVar1 = GameObjectHasBehaviours(pTVar2), cVar1 != '\0')) {
    if ((index < 0) || (iVar4 = GetGameObjectBehaviours(pTVar2), *(int *)(iVar4 + 0xc) <= index)) {
      iVar4 = 0;
    }
    else {
      uVar3 = GetGameObjectBehaviours(pTVar2);
      iVar4 = BehaviourListItemAt(uVar3,index);
    }
  }
  return iVar4;
}


// --- GetBehaviourByKey  @006dd948  body=98  c=0/6 ---
//   callees: BehaviourListItemAt, FUN_004c4bf0, GameObjectHasBehaviours, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GetBehaviourByKey(gohnd: Integer; const key: String): Integer */

int __stdcall GetBehaviourByKey(int gohnd,char *key)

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
  if ((pTVar2 != (TGameObject *)0x0) && (cVar1 = GameObjectHasBehaviours(pTVar2), cVar1 != '\0')) {
    uVar3 = GetGameObjectBehaviours(pTVar2);
    iVar5 = FUN_004c4bf0(uVar3,key);
    if ((iVar5 < 0) || (iVar4 = GetGameObjectBehaviours(pTVar2), *(int *)(iVar4 + 0xc) <= iVar5)) {
      iVar5 = 0;
    }
    else {
      uVar3 = GetGameObjectBehaviours(pTVar2);
      iVar5 = BehaviourListItemAt(uVar3,iVar5);
    }
  }
  return iVar5;
}


// --- GetBehaviourClassName  @006de470  body=71  c=0/4 ---
//   callees: FUN_004044c4, FUN_00405664, _ResolveBehaviourHandle, _System_LStrClr


/* DWS-native: function GetBehaviourClassName(behaviour: Integer): String */

char * __stdcall GetBehaviourClassName(int behaviour)

{
  undefined4 *puVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  undefined1 local_104 [256];
  
  puVar1 = (undefined4 *)_ResolveBehaviourHandle(in_stack_00000008);
  if (puVar1 == (undefined4 *)0x0) {
    pcVar2 = _System_LStrClr((char **)behaviour);
  }
  else {
    FUN_004044c4(*puVar1,local_104);
    pcVar2 = (char *)FUN_00405664(behaviour,local_104);
  }
  return pcVar2;
}


// --- GetBehaviourCount  @006dda04  body=53  c=0/4 ---
//   callees: GameObjectHasBehaviours, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GetBehaviourCount(gohnd: Integer): Integer */

int __stdcall GetBehaviourCount(int gohnd)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  int iVar3;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar2 != (TGameObject *)0x0) && (cVar1 = GameObjectHasBehaviours(pTVar2), cVar1 != '\0')) {
    iVar3 = GetGameObjectBehaviours(pTVar2);
    return *(int *)(iVar3 + 0xc);
  }
  return 0;
}


// --- GetBehaviourFloatProperty  @006de7dc  body=43  c=0/1 ---
//   callees: _ResolveBehaviourHandle


/* DWS-native: function GetBehaviourFloatProperty(behaviour: Integer; const name: String): Float */

float __stdcall GetBehaviourFloatProperty(int behaviour,char *name)

{
  int *piVar1;
  float fVar2;
  
  piVar1 = (int *)_ResolveBehaviourHandle(behaviour);
  if (piVar1 == (int *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)(**(code **)(*piVar1 + 0x58))(piVar1,name);
  }
  return fVar2;
}


// --- GetBehaviourIndex  @006de438  body=28  c=0/2 ---
//   callees: _Behaviour_GetIndex, _ResolveBehaviourHandle


/* DWS-native: function GetBehaviourIndex(behaviour: Integer): Integer */

int __stdcall GetBehaviourIndex(int behaviour)

{
  int iVar1;
  
  iVar1 = _ResolveBehaviourHandle(behaviour);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = _Behaviour_GetIndex();
  }
  return iVar1;
}


// --- GetBehaviourIntProperty  @006de7bc  body=31  c=0/1 ---
//   callees: _ResolveBehaviourHandle


/* DWS-native: function GetBehaviourIntProperty(behaviour: Integer; const name: String): Integer */

int __stdcall GetBehaviourIntProperty(int behaviour,char *name)

{
  int *piVar1;
  int iVar2;
  
  piVar1 = (int *)_ResolveBehaviourHandle(behaviour);
  if (piVar1 == (int *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = (**(code **)(*piVar1 + 0x54))(piVar1,name);
  }
  return iVar2;
}


// --- GetBehaviourKey  @006de4b8  body=47  c=0/3 ---
//   callees: _ResolveBehaviourHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetBehaviourKey(behaviour: Integer): String */

char * __stdcall GetBehaviourKey(int behaviour)

{
  int iVar1;
  undefined4 in_stack_00000008;
  
  iVar1 = _ResolveBehaviourHandle(in_stack_00000008);
  if (iVar1 == 0) {
    behaviour = (int)_System_LStrClr((char **)behaviour);
  }
  else {
    _System_LStrAsg((char **)behaviour,*(char **)(iVar1 + 8));
  }
  return (char *)behaviour;
}


// --- GetBehaviourPropertiesToParser  @006de5a4  body=70  c=0/3 ---
//   callees: FUN_00895878, GetDMScriptRoot, _ResolveBehaviourHandle


/* DWS-native: function GetBehaviourPropertiesToParser(behaviour: Integer): Boolean */

bool __stdcall GetBehaviourPropertiesToParser(int behaviour)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  bool bVar3;
  
  bVar3 = false;
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0x74 != 0) {
    piVar2 = (int *)_ResolveBehaviourHandle(behaviour);
    if (piVar2 != (int *)0x0) {
      pDVar1 = GetDMScriptRoot();
      FUN_00895878(*(undefined4 *)&pDVar1->field_0x74);
      pDVar1 = GetDMScriptRoot();
      (**(code **)(*piVar2 + 0x6c))(piVar2,*(undefined4 *)&pDVar1->field_0x74);
      bVar3 = true;
    }
  }
  return bVar3;
}


// --- GetBehaviourPropertiesToParserByHandle  @006de628  body=63  c=0/3 ---
//   callees: FUN_006d88c4, FUN_00895878, _ResolveBehaviourHandle


/* DWS-native: function GetBehaviourPropertiesToParserByHandle(behaviour, parser: Integer): Boolean
    */

bool __stdcall GetBehaviourPropertiesToParserByHandle(int behaviour,int parser)

{
  int iVar1;
  int *piVar2;
  bool bVar3;
  
  bVar3 = false;
  iVar1 = FUN_006d88c4(parser);
  if (iVar1 != 0) {
    piVar2 = (int *)_ResolveBehaviourHandle(behaviour);
    if (piVar2 != (int *)0x0) {
      FUN_00895878(iVar1);
      (**(code **)(*piVar2 + 0x6c))(piVar2,iVar1);
      bVar3 = true;
    }
  }
  return bVar3;
}


// --- GetBehaviourStringProperty  @006de808  body=49  c=0/2 ---
//   callees: _ResolveBehaviourHandle, _System_LStrClr


/* DWS-native: function GetBehaviourStringProperty(behaviour: Integer; const name: String): String
    */

char * __stdcall GetBehaviourStringProperty(int behaviour,char *name)

{
  int *piVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  piVar1 = (int *)_ResolveBehaviourHandle(name);
  if (piVar1 == (int *)0x0) {
    pcVar2 = _System_LStrClr((char **)behaviour);
  }
  else {
    pcVar2 = (char *)(**(code **)(*piVar1 + 0x5c))(piVar1,in_stack_0000000c,behaviour);
  }
  return pcVar2;
}


// --- GetBehaviourUniqueItem  @006dd638  body=49  c=0/2 ---
//   callees: BehaviourClassByName, thunk_FUN_004047b0


/* DWS-native: function GetBehaviourUniqueItem(const classname: String): Boolean */

bool __stdcall GetBehaviourUniqueItem(char *classname)

{
  char cVar1;
  undefined1 uVar2;
  undefined *puVar3;
  
  puVar3 = BehaviourClassByName(classname);
  if ((puVar3 != (undefined *)0x0) &&
     (cVar1 = thunk_FUN_004047b0(puVar3,&PTR_FUN_004c66f8), cVar1 != '\0')) {
    uVar2 = (**(code **)(puVar3 + 0x2c))();
    return (bool)uVar2;
  }
  return false;
}


// --- GetBehaviourVectorProperty  @006de83c  body=71  c=0/1 ---
//   callees: _ResolveBehaviourHandle


/* DWS-native: procedure GetBehaviourVectorProperty(behaviour: Integer; const name: String; var x,
   y, z, w: Float) */

void __stdcall GetBehaviourVectorProperty(int behaviour,char *name,float *x,float y,float z,float w)

{
  int *piVar1;
  
  piVar1 = (int *)_ResolveBehaviourHandle(behaviour);
  if (piVar1 == (int *)0x0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
    *(undefined4 *)w = 0;
  }
  else {
    (**(code **)(*piVar1 + 0x60))(piVar1,name,x,w,z,y);
  }
  return;
}


// --- IsBehaviour  @006de580  body=33  c=0/1 ---
//   callees: FUN_006d887c


/* DWS-native: function IsBehaviour(handle: Integer): Boolean */

bool __stdcall IsBehaviour(int handle)

{
  int iVar1;
  
  if ((handle != 0) && (iVar1 = FUN_006d887c(handle), iVar1 != 0)) {
    return true;
  }
  return false;
}


// --- SetBehaviourAffineVectorProperty  @006de778  body=36  c=0/1 ---
//   callees: _ResolveBehaviourHandle


/* DWS-native: procedure SetBehaviourAffineVectorProperty(behaviour: Integer; const name: String; x,
   y, z: Float) */

void __stdcall SetBehaviourAffineVectorProperty(int behaviour,char *name,float x,float y,float z)

{
  int *piVar1;
  
  piVar1 = (int *)_ResolveBehaviourHandle(behaviour);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 0x4c))(piVar1,name,*piVar1,z,y,x);
  }
  return;
}


// --- SetBehaviourBoolProperty  @006de69c  body=32  c=0/1 ---
//   callees: _ResolveBehaviourHandle


/* DWS-native: procedure SetBehaviourBoolProperty(behaviour: Integer; const name: String; value:
   Boolean) */

void __stdcall SetBehaviourBoolProperty(int behaviour,char *name,bool value)

{
  int *piVar1;
  
  piVar1 = (int *)_ResolveBehaviourHandle(behaviour);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 0x38))(piVar1,name,value);
  }
  return;
}


// --- SetBehaviourFloatProperty  @006de6dc  body=30  c=0/1 ---
//   callees: _ResolveBehaviourHandle


/* DWS-native: procedure SetBehaviourFloatProperty(behaviour: Integer; const name: String; value:
   Float) */

void __stdcall SetBehaviourFloatProperty(int behaviour,char *name,float value)

{
  int *piVar1;
  
  piVar1 = (int *)_ResolveBehaviourHandle(behaviour);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 0x40))(piVar1,name,*piVar1,value);
  }
  return;
}


// --- SetBehaviourIndex  @006de454  body=27  c=0/2 ---
//   callees: FUN_004c458c, _ResolveBehaviourHandle


/* DWS-native: procedure SetBehaviourIndex(behaviour, index: Integer) */

void __stdcall SetBehaviourIndex(int behaviour,int index)

{
  int iVar1;
  
  iVar1 = _ResolveBehaviourHandle(behaviour);
  if (iVar1 != 0) {
    FUN_004c458c(iVar1,index);
  }
  return;
}


// --- SetBehaviourIntProperty  @006de6bc  body=32  c=0/1 ---
//   callees: _ResolveBehaviourHandle


/* DWS-native: procedure SetBehaviourIntProperty(behaviour: Integer; const name: String; value:
   Integer) */

void __stdcall SetBehaviourIntProperty(int behaviour,char *name,int value)

{
  int *piVar1;
  
  piVar1 = (int *)_ResolveBehaviourHandle(behaviour);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 0x3c))(piVar1,name,value);
  }
  return;
}


// --- SetBehaviourKey  @006de4e8  body=67  c=0/3 ---
//   callees: _ResolveBehaviourHandle, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure SetBehaviourKey(behaviour: Integer; key: String) */

void __stdcall SetBehaviourKey(int behaviour,char *key)

{
  int *piVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6de4f3;
  _System_LStrAddRef(key);
  puStack_c = &LAB_006de52b;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  piVar1 = (int *)_ResolveBehaviourHandle(behaviour);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 0xc))(piVar1,key);
  }
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_006de532;
  puStack_c = (undefined1 *)0x6de52a;
  _System_LStrClr(&key);
  return;
}


// --- SetBehaviourPropertiesFromParser  @006de5ec  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, _ResolveBehaviourHandle


/* DWS-native: function SetBehaviourPropertiesFromParser(behaviour: Integer): Boolean */

bool __stdcall SetBehaviourPropertiesFromParser(int behaviour)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  bool bVar3;
  
  bVar3 = false;
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0x74 != 0) {
    piVar2 = (int *)_ResolveBehaviourHandle(behaviour);
    if (piVar2 != (int *)0x0) {
      pDVar1 = GetDMScriptRoot();
      (**(code **)(*piVar2 + 0x68))(piVar2,*(undefined4 *)&pDVar1->field_0x74);
      bVar3 = true;
    }
  }
  return bVar3;
}


// --- SetBehaviourPropertiesFromParserByHandle  @006de668  body=50  c=0/2 ---
//   callees: FUN_006d88c4, _ResolveBehaviourHandle


/* DWS-native: function SetBehaviourPropertiesFromParserByHandle(behaviour, parser: Integer):
   Boolean */

bool __stdcall SetBehaviourPropertiesFromParserByHandle(int behaviour,int parser)

{
  int iVar1;
  int *piVar2;
  bool bVar3;
  
  bVar3 = false;
  iVar1 = FUN_006d88c4(parser);
  if (iVar1 != 0) {
    piVar2 = (int *)_ResolveBehaviourHandle(behaviour);
    if (piVar2 != (int *)0x0) {
      (**(code **)(*piVar2 + 0x68))(piVar2,iVar1);
      bVar3 = true;
    }
  }
  return bVar3;
}


// --- SetBehaviourStringProperty  @006de6fc  body=71  c=0/3 ---
//   callees: _ResolveBehaviourHandle, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure SetBehaviourStringProperty(behaviour: Integer; const name: String; value:
   String) */

void __stdcall SetBehaviourStringProperty(int behaviour,char *name,char *value)

{
  int *piVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6de708;
  _System_LStrAddRef(value);
  puStack_10 = &LAB_006de743;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  piVar1 = (int *)_ResolveBehaviourHandle(behaviour);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 0x44))(piVar1,name,value);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006de74a;
  puStack_10 = (undefined1 *)0x6de742;
  _System_LStrClr(&value);
  return;
}


// --- SetBehaviourVectorProperty  @006de750  body=39  c=0/1 ---
//   callees: _ResolveBehaviourHandle


/* DWS-native: procedure SetBehaviourVectorProperty(behaviour: Integer; const name: String; x, y, z,
   w: Float) */

void __stdcall SetBehaviourVectorProperty(int behaviour,char *name,float x,float y,float z,float w)

{
  int *piVar1;
  
  piVar1 = (int *)_ResolveBehaviourHandle(behaviour);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 0x48))(piVar1,name,*piVar1,w,z,y,x);
  }
  return;
}


