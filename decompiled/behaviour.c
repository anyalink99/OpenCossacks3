// =============================================================== //
// Bucket: behaviour
// Functions: 38
// =============================================================== //
//
// Table of contents:
//   BehaviourClear                                               @ 006dd844  body=51, callers=0
//   BehaviourClearRequested                                      @ 006dd878  body=110, callers=0
//   BehaviourCreate                                              @ 006dd688  body=176, callers=0
//   BehaviourCreateWithKey                                       @ 006dd738  body=265, callers=0
//   BehaviourDestroy                                             @ 006dd66c  body=26, callers=0
//   BehaviourInertiaApplyForce                                   @ 006de9ac  body=83, callers=0
//   BehaviourInertiaApplyTorque                                  @ 006dea00  body=69, callers=0
//   BehaviourInertiaApplyTranslationAcceleration                 @ 006de958  body=83, callers=0
//   BehaviourInertiaMirrorTranslation                            @ 006dea48  body=24, callers=0
//   BehaviourInertiaSurfaceBounce                                @ 006dea60  body=61, callers=0
//   GetBehaviourAffineVectorProperty                             @ 006de884  body=60, callers=0
//   GetBehaviourBaseObject                                       @ 006de538  body=34, callers=0
//   GetBehaviourBoolProperty                                     @ 006de79c  body=31, callers=0
//   GetBehaviourByClassName                                      @ 006dd8e8  body=94, callers=0
//   GetBehaviourByIndex                                          @ 006dd9ac  body=86, callers=0
//   GetBehaviourByKey                                            @ 006dd948  body=98, callers=0
//   GetBehaviourClassName                                        @ 006de470  body=71, callers=0
//   GetBehaviourCount                                            @ 006dda04  body=53, callers=0
//   GetBehaviourFloatProperty                                    @ 006de7dc  body=43, callers=0
//   GetBehaviourIndex                                            @ 006de438  body=28, callers=0
//   GetBehaviourIntProperty                                      @ 006de7bc  body=31, callers=0
//   GetBehaviourKey                                              @ 006de4b8  body=47, callers=0
//   GetBehaviourPropertiesToParser                               @ 006de5a4  body=70, callers=0
//   GetBehaviourPropertiesToParserByHandle                       @ 006de628  body=63, callers=0
//   GetBehaviourStringProperty                                   @ 006de808  body=49, callers=0
//   GetBehaviourUniqueItem                                       @ 006dd638  body=49, callers=0
//   GetBehaviourVectorProperty                                   @ 006de83c  body=71, callers=0
//   IsBehaviour                                                  @ 006de580  body=33, callers=0
//   SetBehaviourAffineVectorProperty                             @ 006de778  body=36, callers=0
//   SetBehaviourBoolProperty                                     @ 006de69c  body=32, callers=0
//   SetBehaviourFloatProperty                                    @ 006de6dc  body=30, callers=0
//   SetBehaviourIndex                                            @ 006de454  body=27, callers=0
//   SetBehaviourIntProperty                                      @ 006de6bc  body=32, callers=0
//   SetBehaviourKey                                              @ 006de4e8  body=67, callers=0
//   SetBehaviourPropertiesFromParser                             @ 006de5ec  body=57, callers=0
//   SetBehaviourPropertiesFromParserByHandle                     @ 006de668  body=50, callers=0
//   SetBehaviourStringProperty                                   @ 006de6fc  body=71, callers=0
//   SetBehaviourVectorProperty                                   @ 006de750  body=39, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006dd844
// name:      BehaviourClear
// signature: DWS-native: procedure BehaviourClear(gohnd: Integer)
// body_size: 51
// callers (0): (none)
// callees (5): FUN_004c4b00, FUN_004cc3e4, FUN_004cc40c, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure BehaviourClear(gohnd: Integer) */

void __stdcall BehaviourClear(int gohnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_004cc40c(iVar3);
    if (cVar1 != '\0') {
      FUN_004cc3e4(iVar3);
      FUN_004c4b00();
    }
  }
  return;
}


// ====================================================================== //
// addr:      006dd878
// name:      BehaviourClearRequested
// signature: DWS-native: procedure BehaviourClearRequested(gohnd: Integer)
// body_size: 110
// callers (0): (none)
// callees (8): FUN_004c442c, FUN_004cc3e4, FUN_004cc40c, FUN_004cc8bc, FUN_00706090, FUN_00710238, FUN_00828728, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure BehaviourClearRequested(gohnd: Integer) */

void __stdcall BehaviourClearRequested(int gohnd)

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
    cVar1 = FUN_004cc40c(iVar3);
    if (cVar1 != '\0') {
      iVar4 = FUN_004cc3e4(iVar3);
      iVar4 = *(int *)(iVar4 + 0xc) + -1;
      if (-1 < iVar4) {
        do {
          uVar2 = FUN_004cc3e4(iVar3);
          uVar2 = FUN_004cc8bc(uVar2,iVar4);
          FUN_004c442c(uVar2,0);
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
// addr:      006dd688
// name:      BehaviourCreate
// signature: DWS-native: function BehaviourCreate(gohnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer
// body_size: 176
// callers (0): (none)
// callees (8): FUN_0040470c, FUN_004c4254, FUN_004c4a80, FUN_004c4ba0, FUN_004cc3e4, FUN_00706090, GetDMScriptRoot, thunk_FUN_004047b0
// ====================================================================== //


/* DWS-native: function BehaviourCreate(gohnd: Integer; const classname: String; uniq: Boolean;
   usecurrentparser: Boolean): Integer */

int __stdcall BehaviourCreate(int gohnd,char *classname,bool uniq,bool usecurrentparser)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  
  piVar5 = (int *)0x0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = FUN_004c4254(classname);
    if (iVar4 != 0) {
      cVar1 = thunk_FUN_004047b0(iVar4,&PTR_FUN_004c66f8);
      if (cVar1 != '\0') {
        uVar2 = FUN_004cc3e4(iVar3);
        piVar5 = (int *)FUN_004c4ba0(uVar2,iVar4);
        if ((piVar5 == (int *)0x0) || (!uniq)) {
          uVar2 = FUN_004cc3e4(iVar3);
          piVar5 = (int *)FUN_004c4a80(uVar2,iVar4);
        }
        cVar1 = FUN_0040470c(piVar5,&PTR_FUN_00612334);
        if (cVar1 != '\0') {
          iVar3 = GetDMScriptRoot();
          piVar5[7] = *(int *)(iVar3 + 0x4c);
          piVar5[6] = (int)FUN_007175f0;
        }
        if (usecurrentparser) {
          iVar3 = GetDMScriptRoot();
          (**(code **)(*piVar5 + 0x68))(piVar5,*(undefined4 *)(iVar3 + 0x74));
        }
        (**(code **)(*piVar5 + 0x70))();
      }
    }
  }
  return (int)piVar5;
}


// ====================================================================== //
// addr:      006dd738
// name:      BehaviourCreateWithKey
// signature: DWS-native: function BehaviourCreateWithKey(gohnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer
// body_size: 265
// callers (0): (none)
// callees (10): FUN_0040470c, FUN_004c4254, FUN_004c4a74, FUN_004c4a80, FUN_004c4c38, FUN_004cc3e4, FUN_004cc8bc, FUN_00706090, ... +2 more
// ====================================================================== //


/* DWS-native: function BehaviourCreateWithKey(gohnd: Integer; const classname, key: String;
   usecurrentparser: Boolean): Integer */

int __stdcall BehaviourCreateWithKey(int gohnd,char *classname,char *key,bool usecurrentparser)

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
          uVar2 = FUN_004cc3e4(iVar3);
          piVar7 = (int *)FUN_004c4a80(uVar2,iVar4);
        }
        else {
          uVar2 = FUN_004cc3e4(iVar3);
          iVar5 = FUN_004c4c38(uVar2,key,iVar4);
          if (iVar5 < 0) {
            piVar6 = (int *)FUN_004cc3e4(iVar3);
            cVar1 = (**(code **)(*piVar6 + 0x18))(piVar6,iVar4);
            if (cVar1 != '\0') {
              uVar2 = FUN_004cc3e4(iVar3);
              piVar7 = (int *)FUN_004c4a74(uVar2,iVar4);
              if (piVar7 != (int *)0x0) {
                (**(code **)(*piVar7 + 0xc))(piVar7,key);
              }
            }
          }
          else {
            uVar2 = FUN_004cc3e4(iVar3);
            piVar7 = (int *)FUN_004cc8bc(uVar2,iVar5);
          }
        }
        if (piVar7 != (int *)0x0) {
          cVar1 = FUN_0040470c(piVar7,&PTR_FUN_00612334);
          if (cVar1 != '\0') {
            iVar3 = GetDMScriptRoot();
            piVar7[7] = *(int *)(iVar3 + 0x4c);
            piVar7[6] = (int)FUN_007175f0;
          }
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
// addr:      006dd66c
// name:      BehaviourDestroy
// signature: DWS-native: procedure BehaviourDestroy(behaviour: Integer)
// body_size: 26
// callers (0): (none)
// callees (1): FUN_006d87ec
// ====================================================================== //


/* DWS-native: procedure BehaviourDestroy(behaviour: Integer) */

void __stdcall BehaviourDestroy(int behaviour)

{
  int *piVar1;
  
  piVar1 = (int *)FUN_006d87ec(behaviour);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + -4))(piVar1,1);
  }
  return;
}


// ====================================================================== //
// addr:      006de9ac
// name:      BehaviourInertiaApplyForce
// signature: DWS-native: procedure BehaviourInertiaApplyForce(behaviour: Integer; forcex, forcey, forcez, forcew: Float)
// body_size: 83
// callers (0): (none)
// callees (5): FUN_004a21e8, FUN_0050b6d4, FUN_005f2908, FUN_006d87a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure BehaviourInertiaApplyForce(behaviour: Integer; forcex, forcey, forcez,
   forcew: Float) */

void __stdcall
BehaviourInertiaApplyForce(int behaviour,float forcex,float forcey,float forcez,float forcew)

{
  int iVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined1 local_24 [16];
  undefined4 local_14;
  undefined4 local_10;
  
  iVar1 = FUN_006d87a4(behaviour);
  if (iVar1 != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_0050b6d4(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x70),&local_14);
    FUN_004a21e8(local_24);
    FUN_005f2908(iVar1,local_24,extraout_ECX,local_14,local_10);
  }
  return;
}


// ====================================================================== //
// addr:      006dea00
// name:      BehaviourInertiaApplyTorque
// signature: DWS-native: procedure BehaviourInertiaApplyTorque(behaviour: Integer; turntorque, rolltorque, pitchtorque: Float)
// body_size: 69
// callers (0): (none)
// callees (4): FUN_0050b6d4, FUN_005f295c, FUN_006d87a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure BehaviourInertiaApplyTorque(behaviour: Integer; turntorque, rolltorque,
   pitchtorque: Float) */

void __stdcall
BehaviourInertiaApplyTorque(int behaviour,float turntorque,float rolltorque,float pitchtorque)

{
  int iVar1;
  int iVar2;
  undefined1 local_14 [16];
  
  iVar1 = FUN_006d87a4(behaviour);
  if (iVar1 != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_0050b6d4(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x70),local_14);
    FUN_005f295c(iVar1);
  }
  return;
}


// ====================================================================== //
// addr:      006de958
// name:      BehaviourInertiaApplyTranslationAcceleration
// signature: DWS-native: procedure BehaviourInertiaApplyTranslationAcceleration(behaviour: Integer; accelx, accely, accelz, accelw: Float)
// body_size: 83
// callers (0): (none)
// callees (5): FUN_004a21e8, FUN_0050b6d4, FUN_005f28c8, FUN_006d87a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure BehaviourInertiaApplyTranslationAcceleration(behaviour: Integer; accelx,
   accely, accelz, accelw: Float) */

void __stdcall
BehaviourInertiaApplyTranslationAcceleration
          (int behaviour,float accelx,float accely,float accelz,float accelw)

{
  int iVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined1 local_24 [16];
  undefined4 local_14;
  undefined4 local_10;
  
  iVar1 = FUN_006d87a4(behaviour);
  if (iVar1 != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_0050b6d4(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x70),&local_14);
    FUN_004a21e8(local_24);
    FUN_005f28c8(iVar1,local_24,extraout_ECX,local_14,local_10);
  }
  return;
}


// ====================================================================== //
// addr:      006dea48
// name:      BehaviourInertiaMirrorTranslation
// signature: DWS-native: procedure BehaviourInertiaMirrorTranslation(behaviour: Integer)
// body_size: 24
// callers (0): (none)
// callees (2): FUN_005f29b0, FUN_006d87a4
// ====================================================================== //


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


// ====================================================================== //
// addr:      006dea60
// name:      BehaviourInertiaSurfaceBounce
// signature: DWS-native: procedure BehaviourInertiaSurfaceBounce(behaviour: Integer; surfacenormalx, surfacenormaly, surfacenormalz, surfacenormalw, restitution: Float)
// body_size: 61
// callers (0): (none)
// callees (3): FUN_004a21e8, FUN_005f29bc, FUN_006d87a4
// ====================================================================== //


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
    FUN_004a21e8(local_14);
    FUN_005f29bc(iVar1,local_14,extraout_ECX,restitution);
  }
  return;
}


// ====================================================================== //
// addr:      006de884
// name:      GetBehaviourAffineVectorProperty
// signature: DWS-native: procedure GetBehaviourAffineVectorProperty(behaviour: Integer; const name: String; var x, y, z: Float)
// body_size: 60
// callers (0): (none)
// callees (1): FUN_006d87ec
// ====================================================================== //


/* DWS-native: procedure GetBehaviourAffineVectorProperty(behaviour: Integer; const name: String;
   var x, y, z: Float) */

void __stdcall GetBehaviourAffineVectorProperty(int behaviour,char *name,float *x,float y,float z)

{
  int *piVar1;
  
  piVar1 = (int *)FUN_006d87ec(behaviour);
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


// ====================================================================== //
// addr:      006de538
// name:      GetBehaviourBaseObject
// signature: DWS-native: function GetBehaviourBaseObject(behaviour: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_004cc5c8, FUN_006d87ec
// ====================================================================== //


/* DWS-native: function GetBehaviourBaseObject(behaviour: Integer): Integer */

int __stdcall GetBehaviourBaseObject(int behaviour)

{
  int iVar1;
  
  iVar1 = FUN_006d87ec(behaviour);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_004cc5c8(iVar1);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006de79c
// name:      GetBehaviourBoolProperty
// signature: DWS-native: function GetBehaviourBoolProperty(behaviour: Integer; const name: String): Boolean
// body_size: 31
// callers (0): (none)
// callees (1): FUN_006d87ec
// ====================================================================== //


/* DWS-native: function GetBehaviourBoolProperty(behaviour: Integer; const name: String): Boolean */

bool __stdcall GetBehaviourBoolProperty(int behaviour,char *name)

{
  undefined1 uVar1;
  int *piVar2;
  
  piVar2 = (int *)FUN_006d87ec(behaviour);
  if (piVar2 == (int *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)(*piVar2 + 0x50))(piVar2,name);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006dd8e8
// name:      GetBehaviourByClassName
// signature: DWS-native: function GetBehaviourByClassName(gohnd: Integer; const classname: String): Integer
// body_size: 94
// callers (0): (none)
// callees (7): FUN_004c4254, FUN_004c4ba0, FUN_004cc3e4, FUN_004cc40c, FUN_00706090, GetDMScriptRoot, thunk_FUN_004047b0
// ====================================================================== //


/* DWS-native: function GetBehaviourByClassName(gohnd: Integer; const classname: String): Integer */

int __stdcall GetBehaviourByClassName(int gohnd,char *classname)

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
    cVar1 = FUN_004cc40c(iVar3);
    if (cVar1 != '\0') {
      iVar4 = FUN_004c4254(classname);
      if (iVar4 != 0) {
        cVar1 = thunk_FUN_004047b0(iVar4,&PTR_FUN_004c66f8);
        if (cVar1 != '\0') {
          uVar2 = FUN_004cc3e4(iVar3);
          iVar5 = FUN_004c4ba0(uVar2,iVar4);
        }
      }
    }
  }
  return iVar5;
}


// ====================================================================== //
// addr:      006dd9ac
// name:      GetBehaviourByIndex
// signature: DWS-native: function GetBehaviourByIndex(gohnd: Integer; const index: Integer): Integer
// body_size: 86
// callers (0): (none)
// callees (5): FUN_004cc3e4, FUN_004cc40c, FUN_004cc8bc, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetBehaviourByIndex(gohnd: Integer; const index: Integer): Integer */

int __stdcall GetBehaviourByIndex(int gohnd,int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if ((iVar3 != 0) && (cVar1 = FUN_004cc40c(iVar3), cVar1 != '\0')) {
    if ((index < 0) || (iVar4 = FUN_004cc3e4(iVar3), *(int *)(iVar4 + 0xc) <= index)) {
      iVar4 = 0;
    }
    else {
      uVar2 = FUN_004cc3e4(iVar3);
      iVar4 = FUN_004cc8bc(uVar2,index);
    }
  }
  return iVar4;
}


// ====================================================================== //
// addr:      006dd948
// name:      GetBehaviourByKey
// signature: DWS-native: function GetBehaviourByKey(gohnd: Integer; const key: String): Integer
// body_size: 98
// callers (0): (none)
// callees (6): FUN_004c4bf0, FUN_004cc3e4, FUN_004cc40c, FUN_004cc8bc, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetBehaviourByKey(gohnd: Integer; const key: String): Integer */

int __stdcall GetBehaviourByKey(int gohnd,char *key)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  iVar5 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if ((iVar3 != 0) && (cVar1 = FUN_004cc40c(iVar3), cVar1 != '\0')) {
    uVar2 = FUN_004cc3e4(iVar3);
    iVar5 = FUN_004c4bf0(uVar2,key);
    if ((iVar5 < 0) || (iVar4 = FUN_004cc3e4(iVar3), *(int *)(iVar4 + 0xc) <= iVar5)) {
      iVar5 = 0;
    }
    else {
      uVar2 = FUN_004cc3e4(iVar3);
      iVar5 = FUN_004cc8bc(uVar2,iVar5);
    }
  }
  return iVar5;
}


// ====================================================================== //
// addr:      006de470
// name:      GetBehaviourClassName
// signature: DWS-native: function GetBehaviourClassName(behaviour: Integer): String
// body_size: 71
// callers (0): (none)
// callees (4): FUN_004044c4, FUN_00405400, FUN_00405664, FUN_006d87ec
// ====================================================================== //


/* DWS-native: function GetBehaviourClassName(behaviour: Integer): String */

char * __stdcall GetBehaviourClassName(int behaviour)

{
  undefined4 *puVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  undefined1 local_104 [256];
  
  puVar1 = (undefined4 *)FUN_006d87ec(in_stack_00000008);
  if (puVar1 == (undefined4 *)0x0) {
    pcVar2 = (char *)FUN_00405400(behaviour);
  }
  else {
    FUN_004044c4(*puVar1,local_104);
    pcVar2 = (char *)FUN_00405664(behaviour,local_104);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006dda04
// name:      GetBehaviourCount
// signature: DWS-native: function GetBehaviourCount(gohnd: Integer): Integer
// body_size: 53
// callers (0): (none)
// callees (4): FUN_004cc3e4, FUN_004cc40c, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetBehaviourCount(gohnd: Integer): Integer */

int __stdcall GetBehaviourCount(int gohnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if ((iVar3 != 0) && (cVar1 = FUN_004cc40c(iVar3), cVar1 != '\0')) {
    iVar3 = FUN_004cc3e4(iVar3);
    return *(int *)(iVar3 + 0xc);
  }
  return 0;
}


// ====================================================================== //
// addr:      006de7dc
// name:      GetBehaviourFloatProperty
// signature: DWS-native: function GetBehaviourFloatProperty(behaviour: Integer; const name: String): Float
// body_size: 43
// callers (0): (none)
// callees (1): FUN_006d87ec
// ====================================================================== //


/* DWS-native: function GetBehaviourFloatProperty(behaviour: Integer; const name: String): Float */

float __stdcall GetBehaviourFloatProperty(int behaviour,char *name)

{
  int *piVar1;
  float fVar2;
  
  piVar1 = (int *)FUN_006d87ec(behaviour);
  if (piVar1 == (int *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)(**(code **)(*piVar1 + 0x58))(piVar1,name);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      006de438
// name:      GetBehaviourIndex
// signature: DWS-native: function GetBehaviourIndex(behaviour: Integer): Integer
// body_size: 28
// callers (0): (none)
// callees (2): FUN_004c45e8, FUN_006d87ec
// ====================================================================== //


/* DWS-native: function GetBehaviourIndex(behaviour: Integer): Integer */

int __stdcall GetBehaviourIndex(int behaviour)

{
  int iVar1;
  
  iVar1 = FUN_006d87ec(behaviour);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_004c45e8();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006de7bc
// name:      GetBehaviourIntProperty
// signature: DWS-native: function GetBehaviourIntProperty(behaviour: Integer; const name: String): Integer
// body_size: 31
// callers (0): (none)
// callees (1): FUN_006d87ec
// ====================================================================== //


/* DWS-native: function GetBehaviourIntProperty(behaviour: Integer; const name: String): Integer */

int __stdcall GetBehaviourIntProperty(int behaviour,char *name)

{
  int *piVar1;
  int iVar2;
  
  piVar1 = (int *)FUN_006d87ec(behaviour);
  if (piVar1 == (int *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = (**(code **)(*piVar1 + 0x54))(piVar1,name);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006de4b8
// name:      GetBehaviourKey
// signature: DWS-native: function GetBehaviourKey(behaviour: Integer): String
// body_size: 47
// callers (0): (none)
// callees (3): FUN_00405400, FUN_00405454, FUN_006d87ec
// ====================================================================== //


/* DWS-native: function GetBehaviourKey(behaviour: Integer): String */

char * __stdcall GetBehaviourKey(int behaviour)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = FUN_006d87ec(in_stack_00000008);
  if (iVar1 == 0) {
    pcVar2 = (char *)FUN_00405400(behaviour);
  }
  else {
    pcVar2 = (char *)FUN_00405454(behaviour,*(undefined4 *)(iVar1 + 8));
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006de5a4
// name:      GetBehaviourPropertiesToParser
// signature: DWS-native: function GetBehaviourPropertiesToParser(behaviour: Integer): Boolean
// body_size: 70
// callers (0): (none)
// callees (3): FUN_006d87ec, FUN_00895878, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetBehaviourPropertiesToParser(behaviour: Integer): Boolean */

bool __stdcall GetBehaviourPropertiesToParser(int behaviour)

{
  int iVar1;
  int *piVar2;
  bool bVar3;
  
  bVar3 = false;
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x74) != 0) {
    piVar2 = (int *)FUN_006d87ec(behaviour);
    if (piVar2 != (int *)0x0) {
      iVar1 = GetDMScriptRoot();
      FUN_00895878(*(undefined4 *)(iVar1 + 0x74));
      iVar1 = GetDMScriptRoot();
      (**(code **)(*piVar2 + 0x6c))(piVar2,*(undefined4 *)(iVar1 + 0x74));
      bVar3 = true;
    }
  }
  return bVar3;
}


// ====================================================================== //
// addr:      006de628
// name:      GetBehaviourPropertiesToParserByHandle
// signature: DWS-native: function GetBehaviourPropertiesToParserByHandle(behaviour, parser: Integer): Boolean
// body_size: 63
// callers (0): (none)
// callees (3): FUN_006d87ec, FUN_006d88c4, FUN_00895878
// ====================================================================== //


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
    piVar2 = (int *)FUN_006d87ec(behaviour);
    if (piVar2 != (int *)0x0) {
      FUN_00895878(iVar1);
      (**(code **)(*piVar2 + 0x6c))(piVar2,iVar1);
      bVar3 = true;
    }
  }
  return bVar3;
}


// ====================================================================== //
// addr:      006de808
// name:      GetBehaviourStringProperty
// signature: DWS-native: function GetBehaviourStringProperty(behaviour: Integer; const name: String): String
// body_size: 49
// callers (0): (none)
// callees (2): FUN_00405400, FUN_006d87ec
// ====================================================================== //


/* DWS-native: function GetBehaviourStringProperty(behaviour: Integer; const name: String): String
    */

char * __stdcall GetBehaviourStringProperty(int behaviour,char *name)

{
  int *piVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  piVar1 = (int *)FUN_006d87ec(name);
  if (piVar1 == (int *)0x0) {
    pcVar2 = (char *)FUN_00405400(behaviour);
  }
  else {
    pcVar2 = (char *)(**(code **)(*piVar1 + 0x5c))(piVar1,in_stack_0000000c,behaviour);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006dd638
// name:      GetBehaviourUniqueItem
// signature: DWS-native: function GetBehaviourUniqueItem(const classname: String): Boolean
// body_size: 49
// callers (0): (none)
// callees (2): FUN_004c4254, thunk_FUN_004047b0
// ====================================================================== //


/* DWS-native: function GetBehaviourUniqueItem(const classname: String): Boolean */

bool __stdcall GetBehaviourUniqueItem(char *classname)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  
  iVar3 = FUN_004c4254(classname);
  if ((iVar3 != 0) && (cVar1 = thunk_FUN_004047b0(iVar3,&PTR_FUN_004c66f8), cVar1 != '\0')) {
    uVar2 = (**(code **)(iVar3 + 0x2c))();
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      006de83c
// name:      GetBehaviourVectorProperty
// signature: DWS-native: procedure GetBehaviourVectorProperty(behaviour: Integer; const name: String; var x, y, z, w: Float)
// body_size: 71
// callers (0): (none)
// callees (1): FUN_006d87ec
// ====================================================================== //


/* DWS-native: procedure GetBehaviourVectorProperty(behaviour: Integer; const name: String; var x,
   y, z, w: Float) */

void __stdcall GetBehaviourVectorProperty(int behaviour,char *name,float *x,float y,float z,float w)

{
  int *piVar1;
  
  piVar1 = (int *)FUN_006d87ec(behaviour);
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


// ====================================================================== //
// addr:      006de580
// name:      IsBehaviour
// signature: DWS-native: function IsBehaviour(handle: Integer): Boolean
// body_size: 33
// callers (0): (none)
// callees (1): FUN_006d887c
// ====================================================================== //


/* DWS-native: function IsBehaviour(handle: Integer): Boolean */

bool __stdcall IsBehaviour(int handle)

{
  int iVar1;
  
  if ((handle != 0) && (iVar1 = FUN_006d887c(handle), iVar1 != 0)) {
    return true;
  }
  return false;
}


// ====================================================================== //
// addr:      006de778
// name:      SetBehaviourAffineVectorProperty
// signature: DWS-native: procedure SetBehaviourAffineVectorProperty(behaviour: Integer; const name: String; x, y, z: Float)
// body_size: 36
// callers (0): (none)
// callees (1): FUN_006d87ec
// ====================================================================== //


/* DWS-native: procedure SetBehaviourAffineVectorProperty(behaviour: Integer; const name: String; x,
   y, z: Float) */

void __stdcall SetBehaviourAffineVectorProperty(int behaviour,char *name,float x,float y,float z)

{
  int *piVar1;
  
  piVar1 = (int *)FUN_006d87ec(behaviour);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 0x4c))(piVar1,name,*piVar1,z,y,x);
  }
  return;
}


// ====================================================================== //
// addr:      006de69c
// name:      SetBehaviourBoolProperty
// signature: DWS-native: procedure SetBehaviourBoolProperty(behaviour: Integer; const name: String; value: Boolean)
// body_size: 32
// callers (0): (none)
// callees (1): FUN_006d87ec
// ====================================================================== //


/* DWS-native: procedure SetBehaviourBoolProperty(behaviour: Integer; const name: String; value:
   Boolean) */

void __stdcall SetBehaviourBoolProperty(int behaviour,char *name,bool value)

{
  int *piVar1;
  
  piVar1 = (int *)FUN_006d87ec(behaviour);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 0x38))(piVar1,name,value);
  }
  return;
}


// ====================================================================== //
// addr:      006de6dc
// name:      SetBehaviourFloatProperty
// signature: DWS-native: procedure SetBehaviourFloatProperty(behaviour: Integer; const name: String; value: Float)
// body_size: 30
// callers (0): (none)
// callees (1): FUN_006d87ec
// ====================================================================== //


/* DWS-native: procedure SetBehaviourFloatProperty(behaviour: Integer; const name: String; value:
   Float) */

void __stdcall SetBehaviourFloatProperty(int behaviour,char *name,float value)

{
  int *piVar1;
  
  piVar1 = (int *)FUN_006d87ec(behaviour);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 0x40))(piVar1,name,*piVar1,value);
  }
  return;
}


// ====================================================================== //
// addr:      006de454
// name:      SetBehaviourIndex
// signature: DWS-native: procedure SetBehaviourIndex(behaviour, index: Integer)
// body_size: 27
// callers (0): (none)
// callees (2): FUN_004c458c, FUN_006d87ec
// ====================================================================== //


/* DWS-native: procedure SetBehaviourIndex(behaviour, index: Integer) */

void __stdcall SetBehaviourIndex(int behaviour,int index)

{
  int iVar1;
  
  iVar1 = FUN_006d87ec(behaviour);
  if (iVar1 != 0) {
    FUN_004c458c(iVar1,index);
  }
  return;
}


// ====================================================================== //
// addr:      006de6bc
// name:      SetBehaviourIntProperty
// signature: DWS-native: procedure SetBehaviourIntProperty(behaviour: Integer; const name: String; value: Integer)
// body_size: 32
// callers (0): (none)
// callees (1): FUN_006d87ec
// ====================================================================== //


/* DWS-native: procedure SetBehaviourIntProperty(behaviour: Integer; const name: String; value:
   Integer) */

void __stdcall SetBehaviourIntProperty(int behaviour,char *name,int value)

{
  int *piVar1;
  
  piVar1 = (int *)FUN_006d87ec(behaviour);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 0x3c))(piVar1,name,value);
  }
  return;
}


// ====================================================================== //
// addr:      006de4e8
// name:      SetBehaviourKey
// signature: DWS-native: procedure SetBehaviourKey(behaviour: Integer; key: String)
// body_size: 67
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, FUN_006d87ec
// ====================================================================== //


/* DWS-native: procedure SetBehaviourKey(behaviour: Integer; key: String) */

void __stdcall SetBehaviourKey(int behaviour,char *key)

{
  undefined1 *puVar1;
  int *piVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6de4f3;
  FUN_004058b0(key);
  puStack_c = &LAB_006de52b;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  piVar2 = (int *)FUN_006d87ec(behaviour);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0xc))(piVar2,key);
  }
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_006de532;
  puStack_c = (undefined1 *)0x6de52a;
  FUN_00405400(&key,uStack_10,puVar1);
  return;
}


// ====================================================================== //
// addr:      006de5ec
// name:      SetBehaviourPropertiesFromParser
// signature: DWS-native: function SetBehaviourPropertiesFromParser(behaviour: Integer): Boolean
// body_size: 57
// callers (0): (none)
// callees (2): FUN_006d87ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function SetBehaviourPropertiesFromParser(behaviour: Integer): Boolean */

bool __stdcall SetBehaviourPropertiesFromParser(int behaviour)

{
  int iVar1;
  int *piVar2;
  bool bVar3;
  
  bVar3 = false;
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x74) != 0) {
    piVar2 = (int *)FUN_006d87ec(behaviour);
    if (piVar2 != (int *)0x0) {
      iVar1 = GetDMScriptRoot();
      (**(code **)(*piVar2 + 0x68))(piVar2,*(undefined4 *)(iVar1 + 0x74));
      bVar3 = true;
    }
  }
  return bVar3;
}


// ====================================================================== //
// addr:      006de668
// name:      SetBehaviourPropertiesFromParserByHandle
// signature: DWS-native: function SetBehaviourPropertiesFromParserByHandle(behaviour, parser: Integer): Boolean
// body_size: 50
// callers (0): (none)
// callees (2): FUN_006d87ec, FUN_006d88c4
// ====================================================================== //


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
    piVar2 = (int *)FUN_006d87ec(behaviour);
    if (piVar2 != (int *)0x0) {
      (**(code **)(*piVar2 + 0x68))(piVar2,iVar1);
      bVar3 = true;
    }
  }
  return bVar3;
}


// ====================================================================== //
// addr:      006de6fc
// name:      SetBehaviourStringProperty
// signature: DWS-native: procedure SetBehaviourStringProperty(behaviour: Integer; const name: String; value: String)
// body_size: 71
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, FUN_006d87ec
// ====================================================================== //


/* DWS-native: procedure SetBehaviourStringProperty(behaviour: Integer; const name: String; value:
   String) */

void __stdcall SetBehaviourStringProperty(int behaviour,char *name,char *value)

{
  undefined1 *puVar1;
  int *piVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6de708;
  FUN_004058b0(value);
  puStack_10 = &LAB_006de743;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  piVar2 = (int *)FUN_006d87ec(behaviour);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0x44))(piVar2,name,value);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006de74a;
  puStack_10 = (undefined1 *)0x6de742;
  FUN_00405400(&value,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      006de750
// name:      SetBehaviourVectorProperty
// signature: DWS-native: procedure SetBehaviourVectorProperty(behaviour: Integer; const name: String; x, y, z, w: Float)
// body_size: 39
// callers (0): (none)
// callees (1): FUN_006d87ec
// ====================================================================== //


/* DWS-native: procedure SetBehaviourVectorProperty(behaviour: Integer; const name: String; x, y, z,
   w: Float) */

void __stdcall SetBehaviourVectorProperty(int behaviour,char *name,float x,float y,float z,float w)

{
  int *piVar1;
  
  piVar1 = (int *)FUN_006d87ec(behaviour);
  if (piVar1 != (int *)0x0) {
    (**(code **)(*piVar1 + 0x48))(piVar1,name,*piVar1,w,z,y,x);
  }
  return;
}


