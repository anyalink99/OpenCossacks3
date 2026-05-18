// =============================================================== //
// Bucket: group/set
// Functions: 20
// =============================================================== //
//
// Table of contents:
//   GroupSetAngleByHandle                                        @ 006616dc  body=32, c=0/3
//   GroupSetDesignTimeByHandle                                   @ 006612ac  body=32, c=0/3
//   GroupSetDirectPathColPointCancel                             @ 006618cc  body=33, c=0/2
//   GroupSetDirectPosAndDirByHandle                              @ 006613c0  body=80, c=0/4
//   GroupSetDirectionByHandle                                    @ 0066137c  body=65, c=0/2
//   GroupSetDirectionViaAngleByHandle                            @ 006621fc  body=62, c=0/3
//   GroupSetMinXByHandle                                         @ 00661448  body=32, c=0/3
//   GroupSetMinYByHandle                                         @ 00661468  body=32, c=0/3
//   GroupSetMovementModeByHandle                                 @ 00660f7c  body=45, c=0/4
//   GroupSetNearestPointByHandle                                 @ 00661724  body=30, c=0/2
//   GroupSetObjectsDirectionByHandle                             @ 00661410  body=55, c=0/3
//   GroupSetOffsetXByHandle                                      @ 0066169c  body=32, c=0/3
//   GroupSetOffsetyByHandle                                      @ 006616bc  body=32, c=0/3
//   GroupSetPermitHeightReflectionByHandle                       @ 0066183c  body=33, c=0/2
//   GroupSetPermitWidthReflectionByHandle                        @ 00661818  body=33, c=0/2
//   GroupSetPickedByHandle                                       @ 00661d40  body=118, c=0/3
//   GroupSetPositionByHandle                                     @ 006612ec  body=55, c=0/3
//   GroupSetPositionTrackNodesByHandle                           @ 00661324  body=85, c=0/4
//   GroupSetRandomOffsetByHandle                                 @ 006614f4  body=32, c=0/3
//   GroupSetStaticGridByHandle                                   @ 00665b78  body=33, c=0/2
//
// =============================================================== //

// --- GroupSetAngleByHandle  @006616dc  body=32  c=0/3 ---
//   callees: FUN_007bdf18, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetAngleByHandle(grhandle: Integer; angle: Float) */

void __stdcall GroupSetAngleByHandle(int grhandle,float angle)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007bdf18();
  }
  return;
}


// --- GroupSetDesignTimeByHandle  @006612ac  body=32  c=0/3 ---
//   callees: FUN_007b5430, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetDesignTimeByHandle(grhandle: Integer; designtime: Boolean) */

void __stdcall GroupSetDesignTimeByHandle(int grhandle,bool designtime)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007b5430(puVar1,designtime);
  }
  return;
}


// --- GroupSetDirectPathColPointCancel  @006618cc  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetDirectPathColPointCancel(grhandle: Integer;
   directpathcolpointcancel: Boolean) */

void __stdcall GroupSetDirectPathColPointCancel(int grhandle,bool directpathcolpointcancel)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0xa2] = directpathcolpointcancel;
  }
  return;
}


// --- GroupSetDirectPosAndDirByHandle  @006613c0  body=80  c=0/4 ---
//   callees: FUN_004a2144, FUN_007bfed8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetDirectPosAndDirByHandle(grhandle: Integer; x, y, z, dirx, diry,
   dirz: Float) */

void __stdcall
GroupSetDirectPosAndDirByHandle
          (int grhandle,float x,float y,float z,float dirx,float diry,float dirz)

{
  undefined *puVar1;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_004a2144(local_10);
    FUN_004a2144(local_1c);
    FUN_007bfed8(puVar1,local_10,local_1c);
  }
  return;
}


// --- GroupSetDirectionByHandle  @0066137c  body=65  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetDirectionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)
    */

void __stdcall GroupSetDirectionByHandle(int grhandle,float x,float y,float z)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(float *)(puVar1 + 0x70) = x;
    *(float *)(puVar1 + 0x74) = y;
    *(float *)(puVar1 + 0x78) = z;
  }
  return;
}


// --- GroupSetDirectionViaAngleByHandle  @006621fc  body=62  c=0/3 ---
//   callees: FUN_00510464, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetDirectionViaAngleByHandle(grhandle: Integer; angle: Float) */

void __stdcall GroupSetDirectionViaAngleByHandle(int grhandle,float angle)

{
  undefined *puVar1;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_00510464(&local_10);
    *(undefined4 *)(puVar1 + 0x70) = local_10;
    *(undefined4 *)(puVar1 + 0x74) = local_c;
    *(undefined4 *)(puVar1 + 0x78) = local_8;
  }
  return;
}


// --- GroupSetMinXByHandle  @00661448  body=32  c=0/3 ---
//   callees: FUN_007bde58, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetMinXByHandle(grhandle: Integer; minx: Float) */

void __stdcall GroupSetMinXByHandle(int grhandle,float minx)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007bde58();
  }
  return;
}


// --- GroupSetMinYByHandle  @00661468  body=32  c=0/3 ---
//   callees: FUN_007bde80, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetMinYByHandle(grhandle: Integer; miny: Float) */

void __stdcall GroupSetMinYByHandle(int grhandle,float miny)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007bde80();
  }
  return;
}


// --- GroupSetMovementModeByHandle  @00660f7c  body=45  c=0/4 ---
//   callees: FUN_007bdf10, FUN_0084709c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetMovementModeByHandle(grhandle: Integer; const movementmode: String)
    */

void __stdcall GroupSetMovementModeByHandle(int grhandle,char *movementmode)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    uVar2 = FUN_0084709c(movementmode);
    FUN_007bdf10(puVar1,uVar2);
  }
  return;
}


// --- GroupSetNearestPointByHandle  @00661724  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetNearestPointByHandle(grhandle: Integer; nearestpoint: Boolean) */

void __stdcall GroupSetNearestPointByHandle(int grhandle,bool nearestpoint)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0x60] = nearestpoint;
  }
  return;
}


// --- GroupSetObjectsDirectionByHandle  @00661410  body=55  c=0/3 ---
//   callees: FUN_007bdcfc, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetObjectsDirectionByHandle(grhandle: Integer; x: Float; y: Float; z:
   Float) */

void __stdcall GroupSetObjectsDirectionByHandle(int grhandle,float x,float y,float z)

{
  undefined *puVar1;
  float local_10;
  float local_c;
  float local_8;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    local_10 = x;
    local_c = y;
    local_8 = z;
    FUN_007bdcfc(puVar1,&local_10);
  }
  return;
}


// --- GroupSetOffsetXByHandle  @0066169c  body=32  c=0/3 ---
//   callees: FUN_007bdea8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetOffsetXByHandle(grhandle: Integer; offsetx: Float) */

void __stdcall GroupSetOffsetXByHandle(int grhandle,float offsetx)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007bdea8();
  }
  return;
}


// --- GroupSetOffsetyByHandle  @006616bc  body=32  c=0/3 ---
//   callees: FUN_007bded0, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetOffsetyByHandle(grhandle: Integer; offsety: Float) */

void __stdcall GroupSetOffsetyByHandle(int grhandle,float offsety)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007bded0();
  }
  return;
}


// --- GroupSetPermitHeightReflectionByHandle  @0066183c  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetPermitHeightReflectionByHandle(grhandle: Integer;
   permitheightreflection: Boolean) */

void __stdcall GroupSetPermitHeightReflectionByHandle(int grhandle,bool permitheightreflection)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0xb9] = permitheightreflection;
  }
  return;
}


// --- GroupSetPermitWidthReflectionByHandle  @00661818  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetPermitWidthReflectionByHandle(grhandle: Integer;
   permitwidthreflection: Boolean) */

void __stdcall GroupSetPermitWidthReflectionByHandle(int grhandle,bool permitwidthreflection)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0xb8] = permitwidthreflection;
  }
  return;
}


// --- GroupSetPickedByHandle  @00661d40  body=118  c=0/3 ---
//   callees: FUN_007be014, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetPickedByHandle(grhandle: Integer; picked: Boolean) */

void __stdcall GroupSetPickedByHandle(int grhandle,bool picked)

{
  int *piVar1;
  undefined *puVar2;
  undefined *puVar3;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle(puVar2,grhandle);
  if ((puVar2 != (undefined *)0x0) && (picked != (bool)puVar2[0xc9])) {
    FUN_007be014(puVar2,picked);
    puVar3 = GetDMScriptRoot();
    if (*(char *)(*(int *)(puVar3 + 0x4c) + 0x74) == '\x02') {
      if (picked) {
        puVar3 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x68) + 0xf0);
        (**(code **)(*piVar1 + 4))(piVar1,puVar2);
      }
      else {
        puVar3 = GetDMScriptRoot();
        piVar1 = *(int **)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x68) + 0xf0);
        (**(code **)(*piVar1 + 8))(piVar1,puVar2);
      }
    }
  }
  return;
}


// --- GroupSetPositionByHandle  @006612ec  body=55  c=0/3 ---
//   callees: FUN_007b7d4c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetPositionByHandle(grhandle: Integer; x: Float; y: Float; z: Float)
    */

void __stdcall GroupSetPositionByHandle(int grhandle,float x,float y,float z)

{
  undefined *puVar1;
  float local_10;
  float local_c;
  float local_8;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    local_10 = x;
    local_c = y;
    local_8 = z;
    FUN_007b7d4c(puVar1,&local_10);
  }
  return;
}


// --- GroupSetPositionTrackNodesByHandle  @00661324  body=85  c=0/4 ---
//   callees: FUN_007bff98, FUN_007e5fa8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetPositionTrackNodesByHandle(grhandle: Integer; x: Float; y: Float;
   z: Float) */

void __stdcall GroupSetPositionTrackNodesByHandle(int grhandle,float x,float y,float z)

{
  undefined *puVar1;
  undefined *puVar2;
  undefined4 uVar3;
  float local_10;
  float local_c;
  float local_8;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    local_10 = x;
    local_c = y;
    local_8 = z;
    puVar2 = GetDMScriptRoot();
    uVar3 = FUN_007e5fa8(*(undefined4 *)
                          (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x5c) + 4) + 0x5c));
    FUN_007bff98(puVar1,&local_10,uVar3);
  }
  return;
}


// --- GroupSetRandomOffsetByHandle  @006614f4  body=32  c=0/3 ---
//   callees: FUN_007bdef8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetRandomOffsetByHandle(grhandle: Integer; randomoffset: Boolean) */

void __stdcall GroupSetRandomOffsetByHandle(int grhandle,bool randomoffset)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007bdef8(puVar1,randomoffset);
  }
  return;
}


// --- GroupSetStaticGridByHandle  @00665b78  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupSetStaticGridByHandle(grhandle: Integer; staticgrid: Boolean) */

void __stdcall GroupSetStaticGridByHandle(int grhandle,bool staticgrid)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(bool *)(*(int *)(puVar1 + 0x14) + 0x60) = staticgrid;
  }
  return;
}


