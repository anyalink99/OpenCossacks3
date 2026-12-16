// =============================================================== //
// Bucket: group/get
// Functions: 58
// =============================================================== //
//
// Table of contents:
//   GroupGetAbsoluteHeightByHandle                               @ 00661c74  body=38, c=0/3
//   GroupGetAbsoluteWidthByHandle                                @ 00661c9c  body=38, c=0/3
//   GroupGetAngleByHandle                                        @ 006616fc  body=38, c=0/2
//   GroupGetAngleToGroup                                         @ 00663ac4  body=70, c=0/3
//   GroupGetAngleViaCentralDirectionByHandle                     @ 00663a64  body=45, c=0/3
//   GroupGetBottomLeftCoordXByHandle                             @ 00661a28  body=52, c=0/3
//   GroupGetBottomLeftCoordYByHandle                             @ 00661a5c  body=52, c=0/3
//   GroupGetBottomLeftCoordZByHandle                             @ 00661a90  body=52, c=0/3
//   GroupGetBottomRightCoordXByHandle                            @ 00661ac4  body=52, c=0/3
//   GroupGetBottomRightCoordYByHandle                            @ 00661af8  body=52, c=0/3
//   GroupGetBottomRightCoordZByHandle                            @ 00661b2c  body=52, c=0/3
//   GroupGetCenterFirstColByHandle                               @ 006642b0  body=73, c=0/3
//   GroupGetCenterFirstRowByHandle                               @ 00664218  body=73, c=0/3
//   GroupGetCenterFirstRowXByHandle                              @ 00661f08  body=59, c=0/3
//   GroupGetCenterFirstRowZByHandle                              @ 00661f44  body=59, c=0/3
//   GroupGetCenterLastColByHandle                                @ 006642fc  body=73, c=0/3
//   GroupGetCenterLastRowByHandle                                @ 00664264  body=73, c=0/3
//   GroupGetCenterLastRowXByHandle                               @ 00661f80  body=59, c=0/3
//   GroupGetCenterLastRowZByHandle                               @ 00661fbc  body=59, c=0/3
//   GroupGetCentralPositionXByHandle                             @ 00661488  body=35, c=0/2
//   GroupGetCentralPositionYByHandle                             @ 006614ac  body=35, c=0/2
//   GroupGetCentralPositionZByHandle                             @ 006614d0  body=35, c=0/2
//   GroupGetDesignTimeByHandle                                   @ 006612cc  body=31, c=0/2
//   GroupGetDirectPathByHandle                                   @ 00661884  body=34, c=0/2
//   GroupGetDirectPathColPointCancel                             @ 006618a8  body=34, c=0/2
//   GroupGetDirectionXByHandle                                   @ 00661764  body=35, c=0/2
//   GroupGetDirectionYByHandle                                   @ 00661788  body=35, c=0/2
//   GroupGetDirectionZByHandle                                   @ 006617ac  body=35, c=0/2
//   GroupGetDistanceByHandle                                     @ 00661cc4  body=70, c=0/3
//   GroupGetFindPathByHandle                                     @ 00661860  body=34, c=0/2
//   GroupGetInvertAngleViaCentralDirectionByHandle               @ 00663a94  body=47, c=0/3
//   GroupGetIsEnemyByHandle                                      @ 00662018  body=78, c=0/4
//   GroupGetMinXByHandle                                         @ 00660fac  body=38, c=0/2
//   GroupGetMinYByHandle                                         @ 00660fd4  body=38, c=0/2
//   GroupGetMovementModeByHandle                                 @ 0066104c  body=42, c=0/3
//   GroupGetNearestObjectsInAreaByHandle                         @ 006621a4  body=41, c=0/3
//   GroupGetNearestPointByHandle                                 @ 00661744  body=31, c=0/2
//   GroupGetOffsetXByHandle                                      @ 00660ffc  body=38, c=0/2
//   GroupGetOffsetYByHandle                                      @ 00661024  body=38, c=0/2
//   GroupGetPermitHeightReflectionByHandle                       @ 006617f4  body=34, c=0/2
//   GroupGetPermitWidthReflectionByHandle                        @ 006617d0  body=34, c=0/2
//   GroupGetPickedByHandle                                       @ 00661db8  body=34, c=0/2
//   GroupGetPositionXByHandle                                    @ 00661b88  body=42, c=0/2
//   GroupGetPositionYByHandle                                    @ 00661bb4  body=42, c=0/2
//   GroupGetPositionZByHandle                                    @ 00661be0  body=42, c=0/2
//   GroupGetRadiusByHandle                                       @ 00661b60  body=38, c=0/3
//   GroupGetRandomOffsetByHandle                                 @ 00661514  body=34, c=0/2
//   GroupGetStaticGridByHandle                                   @ 00665b9c  body=34, c=0/2
//   GroupGetTopLeftCoordXByHandle                                @ 006618f0  body=52, c=0/3
//   GroupGetTopLeftCoordYByHandle                                @ 00661924  body=52, c=0/3
//   GroupGetTopLeftCoordZByHandle                                @ 00661958  body=52, c=0/3
//   GroupGetTopRightCoordXByHandle                               @ 0066198c  body=52, c=0/3
//   GroupGetTopRightCoordYByHandle                               @ 006619c0  body=52, c=0/3
//   GroupGetTopRightCoordZByHandle                               @ 006619f4  body=52, c=0/3
//   GroupGetTrackAngleByIndex                                    @ 006650b0  body=53, c=0/3
//   GroupGetTrackColsByIndex                                     @ 006650e8  body=53, c=0/3
//   GroupGetTrackPositionByIndex                                 @ 00665048  body=101, c=0/3
//   GroupGetTrackPositionCount                                   @ 00665120  body=33, c=0/3
//
// =============================================================== //

// --- GroupGetAbsoluteHeightByHandle  @00661c74  body=38  c=0/3 ---
//   callees: FUN_007beac4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetAbsoluteHeightByHandle(grhandle: Integer): Float */

float __stdcall GroupGetAbsoluteHeightByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = (float)FUN_007beac4();
  }
  return fVar2;
}


// --- GroupGetAbsoluteWidthByHandle  @00661c9c  body=38  c=0/3 ---
//   callees: FUN_007beaec, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetAbsoluteWidthByHandle(grhandle: Integer): Float */

float __stdcall GroupGetAbsoluteWidthByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = (float)FUN_007beaec();
  }
  return fVar2;
}


// --- GroupGetAngleByHandle  @006616fc  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetAngleByHandle(grhandle: Integer): Float */

float __stdcall GroupGetAngleByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(puVar1 + 0x9c);
  }
  return fVar2;
}


// --- GroupGetAngleToGroup  @00663ac4  body=70  c=0/3 ---
//   callees: FUN_007b480c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetAngleToGroup(grhandle: Integer; togrhandle: Integer): Float */

float __stdcall GroupGetAngleToGroup(int grhandle,int togrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  float fVar4;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,togrhandle);
  if ((puVar2 == (undefined *)0x0) || (puVar3 == (undefined *)0x0)) {
    fVar4 = 0.0;
  }
  else {
    fVar4 = (float)FUN_007b480c(puVar2,puVar3);
  }
  return fVar4;
}


// --- GroupGetAngleViaCentralDirectionByHandle  @00663a64  body=45  c=0/3 ---
//   callees: FUN_007b48c8, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetAngleViaCentralDirectionByHandle(grhandle: Integer): Float */

float __stdcall GroupGetAngleViaCentralDirectionByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_007b48c8();
  }
  return fVar2;
}


// --- GroupGetBottomLeftCoordXByHandle  @00661a28  body=52  c=0/3 ---
//   callees: FUN_007be398, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetBottomLeftCoordXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetBottomLeftCoordXByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  float local_14 [4];
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    FUN_007be398(puVar1,local_14);
    fVar2 = local_14[0];
  }
  return fVar2;
}


// --- GroupGetBottomLeftCoordYByHandle  @00661a5c  body=52  c=0/3 ---
//   callees: FUN_007be398, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetBottomLeftCoordYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetBottomLeftCoordYByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  undefined1 local_14 [4];
  float local_10;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    FUN_007be398(puVar1,local_14);
    fVar2 = local_10;
  }
  return fVar2;
}


// --- GroupGetBottomLeftCoordZByHandle  @00661a90  body=52  c=0/3 ---
//   callees: FUN_007be398, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetBottomLeftCoordZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetBottomLeftCoordZByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  undefined1 local_14 [8];
  float local_c;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    FUN_007be398(puVar1,local_14);
    fVar2 = local_c;
  }
  return fVar2;
}


// --- GroupGetBottomRightCoordXByHandle  @00661ac4  body=52  c=0/3 ---
//   callees: FUN_007be484, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetBottomRightCoordXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetBottomRightCoordXByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  float local_14 [4];
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    FUN_007be484(puVar1,local_14);
    fVar2 = local_14[0];
  }
  return fVar2;
}


// --- GroupGetBottomRightCoordYByHandle  @00661af8  body=52  c=0/3 ---
//   callees: FUN_007be484, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetBottomRightCoordYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetBottomRightCoordYByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  undefined1 local_14 [4];
  float local_10;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    FUN_007be484(puVar1,local_14);
    fVar2 = local_10;
  }
  return fVar2;
}


// --- GroupGetBottomRightCoordZByHandle  @00661b2c  body=52  c=0/3 ---
//   callees: FUN_007be484, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetBottomRightCoordZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetBottomRightCoordZByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  undefined1 local_14 [8];
  float local_c;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    FUN_007be484(puVar1,local_14);
    fVar2 = local_c;
  }
  return fVar2;
}


// --- GroupGetCenterFirstColByHandle  @006642b0  body=73  c=0/3 ---
//   callees: FUN_007b436c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupGetCenterFirstColByHandle(grhandle: Integer; var x: Float; var z:
   Float) */

void __stdcall GroupGetCenterFirstColByHandle(int grhandle,float *x,float *z)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float local_10 [2];
  float local_8;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    *x = 0.0;
    *z = 0.0;
  }
  else {
    FUN_007b436c(puVar1,local_10);
    *x = local_10[0];
    *z = local_8;
  }
  return;
}


// --- GroupGetCenterFirstRowByHandle  @00664218  body=73  c=0/3 ---
//   callees: FUN_007b40c4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupGetCenterFirstRowByHandle(grhandle: Integer; var x: Float; var z:
   Float) */

void __stdcall GroupGetCenterFirstRowByHandle(int grhandle,float *x,float *z)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float local_10 [2];
  float local_8;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    *x = 0.0;
    *z = 0.0;
  }
  else {
    FUN_007b40c4(puVar1,local_10);
    *x = local_10[0];
    *z = local_8;
  }
  return;
}


// --- GroupGetCenterFirstRowXByHandle  @00661f08  body=59  c=0/3 ---
//   callees: FUN_007b40c4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetCenterFirstRowXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetCenterFirstRowXByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float local_14 [4];
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    local_14[0] = 0.0;
  }
  else {
    FUN_007b40c4(puVar1,local_14);
  }
  return local_14[0];
}


// --- GroupGetCenterFirstRowZByHandle  @00661f44  body=59  c=0/3 ---
//   callees: FUN_007b40c4, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetCenterFirstRowZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetCenterFirstRowZByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined1 local_14 [8];
  float local_c;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    local_c = 0.0;
  }
  else {
    FUN_007b40c4(puVar1,local_14);
  }
  return local_c;
}


// --- GroupGetCenterLastColByHandle  @006642fc  body=73  c=0/3 ---
//   callees: FUN_007b4414, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupGetCenterLastColByHandle(grhandle: Integer; var x: Float; var z:
   Float) */

void __stdcall GroupGetCenterLastColByHandle(int grhandle,float *x,float *z)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float local_10 [2];
  float local_8;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    *x = 0.0;
    *z = 0.0;
  }
  else {
    FUN_007b4414(puVar1,local_10);
    *x = local_10[0];
    *z = local_8;
  }
  return;
}


// --- GroupGetCenterLastRowByHandle  @00664264  body=73  c=0/3 ---
//   callees: FUN_007b4218, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupGetCenterLastRowByHandle(grhandle: Integer; var x: Float; var z:
   Float) */

void __stdcall GroupGetCenterLastRowByHandle(int grhandle,float *x,float *z)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float local_10 [2];
  float local_8;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    *x = 0.0;
    *z = 0.0;
  }
  else {
    FUN_007b4218(puVar1,local_10);
    *x = local_10[0];
    *z = local_8;
  }
  return;
}


// --- GroupGetCenterLastRowXByHandle  @00661f80  body=59  c=0/3 ---
//   callees: FUN_007b4218, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetCenterLastRowXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetCenterLastRowXByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float local_14 [4];
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    local_14[0] = 0.0;
  }
  else {
    FUN_007b4218(puVar1,local_14);
  }
  return local_14[0];
}


// --- GroupGetCenterLastRowZByHandle  @00661fbc  body=59  c=0/3 ---
//   callees: FUN_007b4218, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetCenterLastRowZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetCenterLastRowZByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined1 local_14 [8];
  float local_c;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    local_c = 0.0;
  }
  else {
    FUN_007b4218(puVar1,local_14);
  }
  return local_c;
}


// --- GroupGetCentralPositionXByHandle  @00661488  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetCentralPositionXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetCentralPositionXByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(puVar1 + 0x48);
  }
  return fVar2;
}


// --- GroupGetCentralPositionYByHandle  @006614ac  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetCentralPositionYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetCentralPositionYByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(puVar1 + 0x4c);
  }
  return fVar2;
}


// --- GroupGetCentralPositionZByHandle  @006614d0  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetCentralPositionZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetCentralPositionZByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(puVar1 + 0x50);
  }
  return fVar2;
}


// --- GroupGetDesignTimeByHandle  @006612cc  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetDesignTimeByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetDesignTimeByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined1 unaff_BL;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    unaff_BL = puVar1[0x61];
  }
  return (bool)unaff_BL;
}


// --- GroupGetDirectPathByHandle  @00661884  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetDirectPathByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetDirectPathByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0xa1];
  }
  return (bool)uVar1;
}


// --- GroupGetDirectPathColPointCancel  @006618a8  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetDirectPathColPointCancel(grhandle: Integer): Boolean */

bool __stdcall GroupGetDirectPathColPointCancel(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0xa2];
  }
  return (bool)uVar1;
}


// --- GroupGetDirectionXByHandle  @00661764  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetDirectionXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetDirectionXByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(puVar1 + 0x70);
  }
  return fVar2;
}


// --- GroupGetDirectionYByHandle  @00661788  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetDirectionYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetDirectionYByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(puVar1 + 0x74);
  }
  return fVar2;
}


// --- GroupGetDirectionZByHandle  @006617ac  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetDirectionZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetDirectionZByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(puVar1 + 0x78);
  }
  return fVar2;
}


// --- GroupGetDistanceByHandle  @00661cc4  body=70  c=0/3 ---
//   callees: FUN_007beb40, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetDistanceByHandle(grhandle: Integer; grhandletarget: Integer): Float
    */

float __stdcall GroupGetDistanceByHandle(int grhandle,int grhandletarget)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  float fVar4;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,grhandletarget);
  if ((puVar2 == (undefined *)0x0) || (puVar3 == (undefined *)0x0)) {
    fVar4 = 0.0;
  }
  else {
    fVar4 = (float)FUN_007beb40(puVar2,puVar3);
  }
  return fVar4;
}


// --- GroupGetFindPathByHandle  @00661860  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetFindPathByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetFindPathByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0xa0];
  }
  return (bool)uVar1;
}


// --- GroupGetInvertAngleViaCentralDirectionByHandle  @00663a94  body=47  c=0/3 ---
//   callees: FUN_007b4644, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetInvertAngleViaCentralDirectionByHandle(grhandle: Integer): Float */

float __stdcall GroupGetInvertAngleViaCentralDirectionByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_007b4644();
  }
  return fVar2;
}


// --- GroupGetIsEnemyByHandle  @00662018  body=78  c=0/4 ---
//   callees: FUN_0078ebd8, FUN_007b049c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetIsEnemyByHandle(grhandle: Integer; enemygrhandle: Integer): Boolean
    */

bool __stdcall GroupGetIsEnemyByHandle(int grhandle,int enemygrhandle)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  undefined *puVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  
  uVar1 = 0;
  pDVar2 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar2,grhandle);
  pDVar2 = GetDMScriptRoot();
  puVar4 = ResolveTaggedHandle((undefined *)pDVar2,enemygrhandle);
  if ((puVar3 != (undefined *)0x0) && (puVar4 != (undefined *)0x0)) {
    uVar5 = FUN_007b049c(puVar4);
    uVar6 = FUN_007b049c(puVar3);
    uVar1 = FUN_0078ebd8(uVar6,uVar5);
  }
  return (bool)uVar1;
}


// --- GroupGetMinXByHandle  @00660fac  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetMinXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetMinXByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(puVar1 + 0x88);
  }
  return fVar2;
}


// --- GroupGetMinYByHandle  @00660fd4  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetMinYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetMinYByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(puVar1 + 0x8c);
  }
  return fVar2;
}


// --- GroupGetMovementModeByHandle  @0066104c  body=42  c=0/3 ---
//   callees: FUN_0084707c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetMovementModeByHandle(grhandle: Integer): String */

char * __stdcall GroupGetMovementModeByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,in_stack_00000008);
  pcVar2 = (char *)0x0;
  if (puVar1 != (undefined *)0x0) {
    pcVar2 = (char *)FUN_0084707c(puVar1[0x99],grhandle);
  }
  return pcVar2;
}


// --- GroupGetNearestObjectsInAreaByHandle  @006621a4  body=41  c=0/3 ---
//   callees: FUN_007bdf6c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure GroupGetNearestObjectsInAreaByHandle(grhandle: Integer; x: Float; y: Float;
   width: Float; height: Float) */

void __stdcall
GroupGetNearestObjectsInAreaByHandle(int grhandle,float x,float y,float width,float height)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_007bdf6c();
  }
  return;
}


// --- GroupGetNearestPointByHandle  @00661744  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetNearestPointByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetNearestPointByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined1 unaff_BL;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    unaff_BL = puVar1[0x60];
  }
  return (bool)unaff_BL;
}


// --- GroupGetOffsetXByHandle  @00660ffc  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetOffsetXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetOffsetXByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(puVar1 + 0x90);
  }
  return fVar2;
}


// --- GroupGetOffsetYByHandle  @00661024  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetOffsetYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetOffsetYByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = *(float *)(puVar1 + 0x94);
  }
  return fVar2;
}


// --- GroupGetPermitHeightReflectionByHandle  @006617f4  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetPermitHeightReflectionByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetPermitHeightReflectionByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined1 unaff_BL;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    unaff_BL = puVar1[0xb9];
  }
  return (bool)unaff_BL;
}


// --- GroupGetPermitWidthReflectionByHandle  @006617d0  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetPermitWidthReflectionByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetPermitWidthReflectionByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined1 unaff_BL;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    unaff_BL = puVar1[0xb8];
  }
  return (bool)unaff_BL;
}


// --- GroupGetPickedByHandle  @00661db8  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetPickedByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetPickedByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0xc9];
  }
  return (bool)uVar1;
}


// --- GroupGetPositionXByHandle  @00661b88  body=42  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetPositionXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetPositionXByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(puVar1 + 100);
  }
  return fVar2;
}


// --- GroupGetPositionYByHandle  @00661bb4  body=42  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetPositionYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetPositionYByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(puVar1 + 0x68);
  }
  return fVar2;
}


// --- GroupGetPositionZByHandle  @00661be0  body=42  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetPositionZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetPositionZByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(puVar1 + 0x6c);
  }
  return fVar2;
}


// --- GroupGetRadiusByHandle  @00661b60  body=38  c=0/3 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle, _Group_GetRadius


/* DWS-native: function GroupGetRadiusByHandle(grhandle: Integer): Float */

float __stdcall GroupGetRadiusByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    fVar2 = (float)_Group_GetRadius();
  }
  return fVar2;
}


// --- GroupGetRandomOffsetByHandle  @00661514  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetRandomOffsetByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetRandomOffsetByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  undefined1 unaff_BL;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    unaff_BL = puVar1[0x98];
  }
  return (bool)unaff_BL;
}


// --- GroupGetStaticGridByHandle  @00665b9c  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetStaticGridByHandle(grhandle: Integer): Boolean */

bool __stdcall GroupGetStaticGridByHandle(int grhandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)(puVar2 + 0x14) + 0x60);
  }
  return (bool)uVar1;
}


// --- GroupGetTopLeftCoordXByHandle  @006618f0  body=52  c=0/3 ---
//   callees: FUN_007be1c0, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetTopLeftCoordXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetTopLeftCoordXByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  float local_14 [4];
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    FUN_007be1c0(puVar1,local_14);
    fVar2 = local_14[0];
  }
  return fVar2;
}


// --- GroupGetTopLeftCoordYByHandle  @00661924  body=52  c=0/3 ---
//   callees: FUN_007be1c0, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetTopLeftCoordYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetTopLeftCoordYByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  undefined1 local_14 [4];
  float local_10;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    FUN_007be1c0(puVar1,local_14);
    fVar2 = local_10;
  }
  return fVar2;
}


// --- GroupGetTopLeftCoordZByHandle  @00661958  body=52  c=0/3 ---
//   callees: FUN_007be1c0, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetTopLeftCoordZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetTopLeftCoordZByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  undefined1 local_14 [8];
  float local_c;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    FUN_007be1c0(puVar1,local_14);
    fVar2 = local_c;
  }
  return fVar2;
}


// --- GroupGetTopRightCoordXByHandle  @0066198c  body=52  c=0/3 ---
//   callees: FUN_007be2ac, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetTopRightCoordXByHandle(grhandle: Integer): Float */

float __stdcall GroupGetTopRightCoordXByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  float local_14 [4];
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    FUN_007be2ac(puVar1,local_14);
    fVar2 = local_14[0];
  }
  return fVar2;
}


// --- GroupGetTopRightCoordYByHandle  @006619c0  body=52  c=0/3 ---
//   callees: FUN_007be2ac, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetTopRightCoordYByHandle(grhandle: Integer): Float */

float __stdcall GroupGetTopRightCoordYByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  undefined1 local_14 [4];
  float local_10;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    FUN_007be2ac(puVar1,local_14);
    fVar2 = local_10;
  }
  return fVar2;
}


// --- GroupGetTopRightCoordZByHandle  @006619f4  body=52  c=0/3 ---
//   callees: FUN_007be2ac, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetTopRightCoordZByHandle(grhandle: Integer): Float */

float __stdcall GroupGetTopRightCoordZByHandle(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float fVar2;
  undefined1 local_14 [8];
  float local_c;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    FUN_007be2ac(puVar1,local_14);
    fVar2 = local_c;
  }
  return fVar2;
}


// --- GroupGetTrackAngleByIndex  @006650b0  body=53  c=0/3 ---
//   callees: FUN_007b5364, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetTrackAngleByIndex(grhandle: Integer; aindex: Integer; var aangle:
   Float): Boolean */

bool __stdcall GroupGetTrackAngleByIndex(int grhandle,int aindex,float *aangle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  uVar1 = 0;
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    *aangle = 0.0;
  }
  else {
    uVar1 = FUN_007b5364(puVar2,aindex,aangle);
  }
  return (bool)uVar1;
}


// --- GroupGetTrackColsByIndex  @006650e8  body=53  c=0/3 ---
//   callees: FUN_007b53c0, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetTrackColsByIndex(grhandle: Integer; aindex: Integer; var acols:
   Integer): Boolean */

bool __stdcall GroupGetTrackColsByIndex(int grhandle,int aindex,int *acols)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  uVar1 = 0;
  root = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar2 == (undefined *)0x0) {
    *acols = 0;
  }
  else {
    uVar1 = FUN_007b53c0(puVar2,aindex,acols);
  }
  return (bool)uVar1;
}


// --- GroupGetTrackPositionByIndex  @00665048  body=101  c=0/3 ---
//   callees: FUN_007b52ec, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetTrackPositionByIndex(grhandle: Integer; aindex: Integer; var ax, az:
   Float): Boolean */

bool __stdcall GroupGetTrackPositionByIndex(int grhandle,int aindex,float *ax,float az)

{
  DMScriptRoot *root;
  undefined *puVar1;
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined1 local_5;
  
  *ax = 0.0;
  *(undefined4 *)az = 0;
  local_5 = 0;
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    local_14 = *(float *)PTR_DAT_008fc308;
    local_10 = *(undefined4 *)(PTR_DAT_008fc308 + 4);
    local_c = *(undefined4 *)(PTR_DAT_008fc308 + 8);
    local_5 = FUN_007b52ec(puVar1,aindex,&local_14);
    *ax = local_14;
    *(undefined4 *)az = local_c;
  }
  return (bool)local_5;
}


// --- GroupGetTrackPositionCount  @00665120  body=33  c=0/3 ---
//   callees: FUN_007b5424, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GroupGetTrackPositionCount(grhandle: Integer): Integer */

int __stdcall GroupGetTrackPositionCount(int grhandle)

{
  DMScriptRoot *root;
  undefined *puVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b5424();
  }
  return iVar2;
}


