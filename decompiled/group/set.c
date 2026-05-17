// =============================================================== //
// Bucket: group/set
// Functions: 20
// =============================================================== //
//
// Table of contents:
//   GroupSetAngleByHandle                                        @ 006616dc  body=32, callers=0
//   GroupSetDesignTimeByHandle                                   @ 006612ac  body=32, callers=0
//   GroupSetDirectPathColPointCancel                             @ 006618cc  body=33, callers=0
//   GroupSetDirectPosAndDirByHandle                              @ 006613c0  body=80, callers=0
//   GroupSetDirectionByHandle                                    @ 0066137c  body=65, callers=0
//   GroupSetDirectionViaAngleByHandle                            @ 006621fc  body=62, callers=0
//   GroupSetMinXByHandle                                         @ 00661448  body=32, callers=0
//   GroupSetMinYByHandle                                         @ 00661468  body=32, callers=0
//   GroupSetMovementModeByHandle                                 @ 00660f7c  body=45, callers=0
//   GroupSetNearestPointByHandle                                 @ 00661724  body=30, callers=0
//   GroupSetObjectsDirectionByHandle                             @ 00661410  body=55, callers=0
//   GroupSetOffsetXByHandle                                      @ 0066169c  body=32, callers=0
//   GroupSetOffsetyByHandle                                      @ 006616bc  body=32, callers=0
//   GroupSetPermitHeightReflectionByHandle                       @ 0066183c  body=33, callers=0
//   GroupSetPermitWidthReflectionByHandle                        @ 00661818  body=33, callers=0
//   GroupSetPickedByHandle                                       @ 00661d40  body=118, callers=0
//   GroupSetPositionByHandle                                     @ 006612ec  body=55, callers=0
//   GroupSetPositionTrackNodesByHandle                           @ 00661324  body=85, callers=0
//   GroupSetRandomOffsetByHandle                                 @ 006614f4  body=32, callers=0
//   GroupSetStaticGridByHandle                                   @ 00665b78  body=33, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006616dc
// name:      GroupSetAngleByHandle
// signature: DWS-native: procedure GroupSetAngleByHandle(grhandle: Integer; angle: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bdf18, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetAngleByHandle(grhandle: Integer; angle: Float) */

void __stdcall GroupSetAngleByHandle(int grhandle,float angle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007bdf18();
  }
  return;
}


// ====================================================================== //
// addr:      006612ac
// name:      GroupSetDesignTimeByHandle
// signature: DWS-native: procedure GroupSetDesignTimeByHandle(grhandle: Integer; designtime: Boolean)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b5430, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetDesignTimeByHandle(grhandle: Integer; designtime: Boolean) */

void __stdcall GroupSetDesignTimeByHandle(int grhandle,bool designtime)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007b5430(iVar2,designtime);
  }
  return;
}


// ====================================================================== //
// addr:      006618cc
// name:      GroupSetDirectPathColPointCancel
// signature: DWS-native: procedure GroupSetDirectPathColPointCancel(grhandle: Integer; directpathcolpointcancel: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetDirectPathColPointCancel(grhandle: Integer;
   directpathcolpointcancel: Boolean) */

void __stdcall GroupSetDirectPathColPointCancel(int grhandle,bool directpathcolpointcancel)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0xa2) = directpathcolpointcancel;
  }
  return;
}


// ====================================================================== //
// addr:      006613c0
// name:      GroupSetDirectPosAndDirByHandle
// signature: DWS-native: procedure GroupSetDirectPosAndDirByHandle(grhandle: Integer; x, y, z, dirx, diry, dirz: Float)
// body_size: 80
// callers (0): (none)
// callees (4): FUN_004a2144, FUN_007060d8, FUN_007bfed8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetDirectPosAndDirByHandle(grhandle: Integer; x, y, z, dirx, diry,
   dirz: Float) */

void __stdcall
GroupSetDirectPosAndDirByHandle
          (int grhandle,float x,float y,float z,float dirx,float diry,float dirz)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_004a2144(local_10);
    FUN_004a2144(local_1c);
    FUN_007bfed8(iVar2,local_10,local_1c);
  }
  return;
}


// ====================================================================== //
// addr:      0066137c
// name:      GroupSetDirectionByHandle
// signature: DWS-native: procedure GroupSetDirectionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)
// body_size: 65
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetDirectionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)
    */

void __stdcall GroupSetDirectionByHandle(int grhandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(float *)(iVar2 + 0x70) = x;
    *(float *)(iVar2 + 0x74) = y;
    *(float *)(iVar2 + 0x78) = z;
  }
  return;
}


// ====================================================================== //
// addr:      006621fc
// name:      GroupSetDirectionViaAngleByHandle
// signature: DWS-native: procedure GroupSetDirectionViaAngleByHandle(grhandle: Integer; angle: Float)
// body_size: 62
// callers (0): (none)
// callees (3): FUN_00510464, FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetDirectionViaAngleByHandle(grhandle: Integer; angle: Float) */

void __stdcall GroupSetDirectionViaAngleByHandle(int grhandle,float angle)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_00510464(&local_10);
    *(undefined4 *)(iVar2 + 0x70) = local_10;
    *(undefined4 *)(iVar2 + 0x74) = local_c;
    *(undefined4 *)(iVar2 + 0x78) = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      00661448
// name:      GroupSetMinXByHandle
// signature: DWS-native: procedure GroupSetMinXByHandle(grhandle: Integer; minx: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bde58, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetMinXByHandle(grhandle: Integer; minx: Float) */

void __stdcall GroupSetMinXByHandle(int grhandle,float minx)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007bde58();
  }
  return;
}


// ====================================================================== //
// addr:      00661468
// name:      GroupSetMinYByHandle
// signature: DWS-native: procedure GroupSetMinYByHandle(grhandle: Integer; miny: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bde80, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetMinYByHandle(grhandle: Integer; miny: Float) */

void __stdcall GroupSetMinYByHandle(int grhandle,float miny)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007bde80();
  }
  return;
}


// ====================================================================== //
// addr:      00660f7c
// name:      GroupSetMovementModeByHandle
// signature: DWS-native: procedure GroupSetMovementModeByHandle(grhandle: Integer; const movementmode: String)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_007bdf10, FUN_0084709c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetMovementModeByHandle(grhandle: Integer; const movementmode: String)
    */

void __stdcall GroupSetMovementModeByHandle(int grhandle,char *movementmode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    uVar1 = FUN_0084709c(movementmode);
    FUN_007bdf10(iVar2,uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      00661724
// name:      GroupSetNearestPointByHandle
// signature: DWS-native: procedure GroupSetNearestPointByHandle(grhandle: Integer; nearestpoint: Boolean)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetNearestPointByHandle(grhandle: Integer; nearestpoint: Boolean) */

void __stdcall GroupSetNearestPointByHandle(int grhandle,bool nearestpoint)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x60) = nearestpoint;
  }
  return;
}


// ====================================================================== //
// addr:      00661410
// name:      GroupSetObjectsDirectionByHandle
// signature: DWS-native: procedure GroupSetObjectsDirectionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)
// body_size: 55
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bdcfc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetObjectsDirectionByHandle(grhandle: Integer; x: Float; y: Float; z:
   Float) */

void __stdcall GroupSetObjectsDirectionByHandle(int grhandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  float local_10;
  float local_c;
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    local_10 = x;
    local_c = y;
    local_8 = z;
    FUN_007bdcfc(iVar2,&local_10);
  }
  return;
}


// ====================================================================== //
// addr:      0066169c
// name:      GroupSetOffsetXByHandle
// signature: DWS-native: procedure GroupSetOffsetXByHandle(grhandle: Integer; offsetx: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bdea8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetOffsetXByHandle(grhandle: Integer; offsetx: Float) */

void __stdcall GroupSetOffsetXByHandle(int grhandle,float offsetx)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007bdea8();
  }
  return;
}


// ====================================================================== //
// addr:      006616bc
// name:      GroupSetOffsetyByHandle
// signature: DWS-native: procedure GroupSetOffsetyByHandle(grhandle: Integer; offsety: Float)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bded0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetOffsetyByHandle(grhandle: Integer; offsety: Float) */

void __stdcall GroupSetOffsetyByHandle(int grhandle,float offsety)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007bded0();
  }
  return;
}


// ====================================================================== //
// addr:      0066183c
// name:      GroupSetPermitHeightReflectionByHandle
// signature: DWS-native: procedure GroupSetPermitHeightReflectionByHandle(grhandle: Integer; permitheightreflection: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetPermitHeightReflectionByHandle(grhandle: Integer;
   permitheightreflection: Boolean) */

void __stdcall GroupSetPermitHeightReflectionByHandle(int grhandle,bool permitheightreflection)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0xb9) = permitheightreflection;
  }
  return;
}


// ====================================================================== //
// addr:      00661818
// name:      GroupSetPermitWidthReflectionByHandle
// signature: DWS-native: procedure GroupSetPermitWidthReflectionByHandle(grhandle: Integer; permitwidthreflection: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetPermitWidthReflectionByHandle(grhandle: Integer;
   permitwidthreflection: Boolean) */

void __stdcall GroupSetPermitWidthReflectionByHandle(int grhandle,bool permitwidthreflection)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0xb8) = permitwidthreflection;
  }
  return;
}


// ====================================================================== //
// addr:      00661d40
// name:      GroupSetPickedByHandle
// signature: DWS-native: procedure GroupSetPickedByHandle(grhandle: Integer; picked: Boolean)
// body_size: 118
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007be014, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetPickedByHandle(grhandle: Integer; picked: Boolean) */

void __stdcall GroupSetPickedByHandle(int grhandle,bool picked)

{
  int *piVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if ((iVar3 != 0) && (picked != (bool)*(char *)(iVar3 + 0xc9))) {
    FUN_007be014(iVar3,picked);
    iVar4 = GetDMScriptRoot();
    if (*(char *)(*(int *)(iVar4 + 0x4c) + 0x74) == '\x02') {
      if (picked) {
        iVar4 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x68) + 0xf0);
        (**(code **)(*piVar1 + 4))(piVar1,iVar3);
      }
      else {
        iVar4 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x68) + 0xf0);
        (**(code **)(*piVar1 + 8))(piVar1,iVar3);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006612ec
// name:      GroupSetPositionByHandle
// signature: DWS-native: procedure GroupSetPositionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)
// body_size: 55
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b7d4c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetPositionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)
    */

void __stdcall GroupSetPositionByHandle(int grhandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  float local_10;
  float local_c;
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    local_10 = x;
    local_c = y;
    local_8 = z;
    FUN_007b7d4c(iVar2,&local_10);
  }
  return;
}


// ====================================================================== //
// addr:      00661324
// name:      GroupSetPositionTrackNodesByHandle
// signature: DWS-native: procedure GroupSetPositionTrackNodesByHandle(grhandle: Integer; x: Float; y: Float; z: Float)
// body_size: 85
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_007bff98, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetPositionTrackNodesByHandle(grhandle: Integer; x: Float; y: Float;
   z: Float) */

void __stdcall GroupSetPositionTrackNodesByHandle(int grhandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float local_10;
  float local_c;
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    local_10 = x;
    local_c = y;
    local_8 = z;
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_007e5fa8(*(undefined4 *)
                          (*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 0x5c));
    FUN_007bff98(iVar2,&local_10,uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      006614f4
// name:      GroupSetRandomOffsetByHandle
// signature: DWS-native: procedure GroupSetRandomOffsetByHandle(grhandle: Integer; randomoffset: Boolean)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007bdef8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetRandomOffsetByHandle(grhandle: Integer; randomoffset: Boolean) */

void __stdcall GroupSetRandomOffsetByHandle(int grhandle,bool randomoffset)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_007bdef8(iVar2,randomoffset);
  }
  return;
}


// ====================================================================== //
// addr:      00665b78
// name:      GroupSetStaticGridByHandle
// signature: DWS-native: procedure GroupSetStaticGridByHandle(grhandle: Integer; staticgrid: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GroupSetStaticGridByHandle(grhandle: Integer; staticgrid: Boolean) */

void __stdcall GroupSetStaticGridByHandle(int grhandle,bool staticgrid)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(*(int *)(iVar2 + 0x14) + 0x60) = staticgrid;
  }
  return;
}


