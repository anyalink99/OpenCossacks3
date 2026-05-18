// =============================================================== //
// Bucket: group/ext
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GetGroupExtPointsAngle                                       @ 00664fb4  body=45, c=0/2
//   GetGroupExtPointsBuild                                       @ 00664f30  body=34, c=0/2
//   GetGroupExtPointsMaxDist                                     @ 00664f84  body=45, c=0/2
//   GetGroupExtPointsMinDist                                     @ 00664f54  body=45, c=0/2
//   SetGroupExtPointsAngle                                       @ 00664f0c  body=33, c=0/2
//   SetGroupExtPointsBuild                                       @ 00664ea0  body=33, c=0/2
//   SetGroupExtPointsMaxDist                                     @ 00664ee8  body=33, c=0/2
//   SetGroupExtPointsMinDist                                     @ 00664ec4  body=33, c=0/2
//
// =============================================================== //

// --- GetGroupExtPointsAngle  @00664fb4  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupExtPointsAngle(grhandle: Integer): Float) */

int __stdcall GetGroupExtPointsAngle(int grhandle)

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
    iVar2 = *(int *)(puVar1 + 0x178);
  }
  return iVar2;
}


// --- GetGroupExtPointsBuild  @00664f30  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupExtPointsBuild(grhandle: Integer): Boolean) */

int __stdcall GetGroupExtPointsBuild(int grhandle)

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
    iVar2 = CONCAT31((int3)((uint)puVar1 >> 8),puVar1[0x16c]);
  }
  return iVar2;
}


// --- GetGroupExtPointsMaxDist  @00664f84  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupExtPointsMaxDist(grhandle: Integer): Float) */

int __stdcall GetGroupExtPointsMaxDist(int grhandle)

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
    iVar2 = *(int *)(puVar1 + 0x174);
  }
  return iVar2;
}


// --- GetGroupExtPointsMinDist  @00664f54  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function GetGroupExtPointsMinDist(grhandle: Integer): Float) */

int __stdcall GetGroupExtPointsMinDist(int grhandle)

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
    iVar2 = *(int *)(puVar1 + 0x170);
  }
  return iVar2;
}


// --- SetGroupExtPointsAngle  @00664f0c  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupExtPointsAngle(grhandle: Integer; avalue: Float) */

void __stdcall SetGroupExtPointsAngle(int grhandle,float avalue)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(float *)(puVar1 + 0x178) = avalue;
  }
  return;
}


// --- SetGroupExtPointsBuild  @00664ea0  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupExtPointsBuild(grhandle: Integer; avalue: Boolean) */

void __stdcall SetGroupExtPointsBuild(int grhandle,bool avalue)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar1[0x16c] = avalue;
  }
  return;
}


// --- SetGroupExtPointsMaxDist  @00664ee8  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupExtPointsMaxDist(grhandle: Integer; avalue: Float) */

void __stdcall SetGroupExtPointsMaxDist(int grhandle,float avalue)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(float *)(puVar1 + 0x174) = avalue;
  }
  return;
}


// --- SetGroupExtPointsMinDist  @00664ec4  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure SetGroupExtPointsMinDist(grhandle: Integer; avalue: Float) */

void __stdcall SetGroupExtPointsMinDist(int grhandle,float avalue)

{
  DMScriptRoot *root;
  undefined *puVar1;
  
  root = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle((undefined *)root,grhandle);
  if (puVar1 != (undefined *)0x0) {
    *(float *)(puVar1 + 0x170) = avalue;
  }
  return;
}


