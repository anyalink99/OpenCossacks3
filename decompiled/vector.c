// =============================================================== //
// Bucket: vector
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   VectorAngle                                                  @ 0060e48c  body=88, callers=0
//   VectorCross                                                  @ 0060e524  body=84, callers=0
//   VectorDistance                                               @ 0060e578  body=64, callers=0
//   VectorDot                                                    @ 0060e4e4  body=64, callers=0
//   VectorLength                                                 @ 0060e5b8  body=30, callers=0
//   VectorNormalize                                              @ 0060e77c  body=107, callers=0
//   VectorReflect                                                @ 0060e7f4  body=89, callers=0
//   VectorRotateAxis                                             @ 0060e704  body=120, callers=0
//   VectorRotateX                                                @ 0060e5d8  body=100, callers=0
//   VectorRotateY                                                @ 0060e63c  body=100, callers=0
//   VectorRotateZ                                                @ 0060e6a0  body=100, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0060e48c
// name:      VectorAngle
// signature: DWS-native: function VectorAngle(x1, y1, z1: Float; x2, y2, z2: Float): Float
// body_size: 88
// callers (0): (none)
// callees (4): FUN_004a2144, FUN_004a3528, FUN_004a6520, FUN_004a67b8
// ====================================================================== //


/* DWS-native: function VectorAngle(x1, y1, z1: Float; x2, y2, z2: Float): Float */

float __stdcall VectorAngle(float x1,float y1,float z1,float x2,float y2,float z2)

{
  float fVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 local_20 [12];
  undefined1 local_14 [16];
  
  FUN_004a2144(local_14,in_EDX,in_ECX,z1,y1,x1);
  FUN_004a2144(local_20);
  FUN_004a3528(local_14,local_20);
  FUN_004a67b8();
  fVar1 = (float)FUN_004a6520();
  return fVar1;
}


// ====================================================================== //
// addr:      0060e524
// name:      VectorCross
// signature: DWS-native: procedure VectorCross(x1, y1, z1: Float; x2, y2, z2: Float; var rx, ry, rz: Float)
// body_size: 84
// callers (0): (none)
// callees (2): FUN_004a2144, FUN_004a2a60
// ====================================================================== //


/* DWS-native: procedure VectorCross(x1, y1, z1: Float; x2, y2, z2: Float; var rx, ry, rz: Float) */

void __stdcall
VectorCross(float x1,float y1,float z1,float x2,float y2,float z2,float *rx,float ry,float rz)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  float local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  FUN_004a2144(local_10,in_EDX,in_ECX,z1,y1,x1);
  FUN_004a2144(local_1c);
  FUN_004a2a60(local_10,local_1c,&local_28);
  *rx = local_28;
  *(undefined4 *)ry = local_24;
  *(undefined4 *)rz = local_20;
  return;
}


// ====================================================================== //
// addr:      0060e578
// name:      VectorDistance
// signature: DWS-native: function VectorDistance(x1, y1, z1: Float; x2, y2, z2: Float): Float
// body_size: 64
// callers (0): (none)
// callees (2): FUN_004a2144, FUN_004a3910
// ====================================================================== //


/* DWS-native: function VectorDistance(x1, y1, z1: Float; x2, y2, z2: Float): Float */

float __stdcall VectorDistance(float x1,float y1,float z1,float x2,float y2,float z2)

{
  float fVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 local_20 [12];
  undefined1 local_14 [16];
  
  FUN_004a2144(local_14,in_EDX,in_ECX,z1,y1,x1);
  FUN_004a2144(local_20);
  fVar1 = (float)FUN_004a3910(local_14,local_20);
  return fVar1;
}


// ====================================================================== //
// addr:      0060e4e4
// name:      VectorDot
// signature: DWS-native: function VectorDot(x1, y1, z1: Float; x2, y2, z2: Float): Float
// body_size: 64
// callers (0): (none)
// callees (2): FUN_004a2144, FUN_004a29d0
// ====================================================================== //


/* DWS-native: function VectorDot(x1, y1, z1: Float; x2, y2, z2: Float): Float */

float __stdcall VectorDot(float x1,float y1,float z1,float x2,float y2,float z2)

{
  float fVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 local_20 [12];
  undefined1 local_14 [16];
  
  FUN_004a2144(local_14,in_EDX,in_ECX,z1,y1,x1);
  FUN_004a2144(local_20);
  fVar1 = (float)FUN_004a29d0(local_14,local_20);
  return fVar1;
}


// ====================================================================== //
// addr:      0060e5b8
// name:      VectorLength
// signature: DWS-native: function VectorLength(x1, y1, z1: Float): Float
// body_size: 30
// callers (0): (none)
// callees (1): FUN_004a31e0
// ====================================================================== //


/* DWS-native: function VectorLength(x1, y1, z1: Float): Float */

float __stdcall VectorLength(float x1,float y1,float z1)

{
  float fVar1;
  
  fVar1 = (float)FUN_004a31e0();
  return fVar1;
}


// ====================================================================== //
// addr:      0060e77c
// name:      VectorNormalize
// signature: DWS-native: procedure VectorNormalize(var x, y, z: Float)
// body_size: 107
// callers (0): (none)
// callees (2): FUN_004a3264, FUN_004a3308
// ====================================================================== //


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: procedure VectorNormalize(var x, y, z: Float) */

void __stdcall VectorNormalize(float *x,float y,float z)

{
  float10 in_ST0;
  float local_1c;
  undefined4 local_18;
  undefined4 local_14;
  float local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  local_10 = *x;
  local_c = *(undefined4 *)y;
  local_8 = *(undefined4 *)z;
  FUN_004a3264(&local_10);
  if (_DAT_0060e7e8 < in_ST0) {
    FUN_004a3308(&local_10,&local_1c);
    local_10 = local_1c;
    local_c = local_18;
    local_8 = local_14;
  }
  *x = local_10;
  *(undefined4 *)y = local_c;
  *(undefined4 *)z = local_8;
  return;
}


// ====================================================================== //
// addr:      0060e7f4
// name:      VectorReflect
// signature: DWS-native: procedure VectorReflect(var vx, vy, vz: Float; nx, ny, nz: Float)
// body_size: 89
// callers (0): (none)
// callees (2): FUN_004a2144, FUN_004a3a10
// ====================================================================== //


/* DWS-native: procedure VectorReflect(var vx, vy, vz: Float; nx, ny, nz: Float) */

void __stdcall VectorReflect(float *vx,float vy,float vz,float nx,float ny,float nz)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 *puVar1;
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  float local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  FUN_004a2144(local_1c,in_EDX,in_ECX,nz,ny,nx);
  puVar1 = local_1c;
  FUN_004a2144(local_28);
  FUN_004a3a10(local_28,puVar1,&local_10);
  *vx = local_10;
  *(undefined4 *)vy = local_c;
  *(undefined4 *)vz = local_8;
  return;
}


// ====================================================================== //
// addr:      0060e704
// name:      VectorRotateAxis
// signature: DWS-native: procedure VectorRotateAxis(var x, y, z: Float; axisx, axisy, axisz: Float; angle: Float)
// body_size: 120
// callers (0): (none)
// callees (3): FUN_004a2144, FUN_004a3b34, FUN_004a64e4
// ====================================================================== //


/* DWS-native: procedure VectorRotateAxis(var x, y, z: Float; axisx, axisy, axisz: Float; angle:
   Float) */

void __stdcall
VectorRotateAxis(float *x,float y,float z,float axisx,float axisy,float axisz,float angle)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  float10 in_ST0;
  float local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined1 local_1c [12];
  undefined1 local_10 [12];
  
  FUN_004a2144(local_10,in_EDX,in_ECX,*(undefined4 *)z,*(undefined4 *)y,*x);
  FUN_004a2144(local_1c);
  FUN_004a64e4();
  FUN_004a3b34(local_10,local_1c,&local_28,(float)in_ST0);
  *x = local_28;
  *(undefined4 *)y = local_24;
  *(undefined4 *)z = local_20;
  return;
}


// ====================================================================== //
// addr:      0060e5d8
// name:      VectorRotateX
// signature: DWS-native: procedure VectorRotateX(var x1, y1, z1: Float; angle: Float)
// body_size: 100
// callers (0): (none)
// callees (3): FUN_004a2144, FUN_004a3be4, FUN_004a64e4
// ====================================================================== //


/* DWS-native: procedure VectorRotateX(var x1, y1, z1: Float; angle: Float) */

void __stdcall VectorRotateX(float *x1,float y1,float z1,float angle)

{
  undefined4 in_ECX;
  undefined4 extraout_ECX;
  undefined4 in_EDX;
  float10 in_ST0;
  float local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined1 local_10 [12];
  
  FUN_004a2144(local_10,in_EDX,in_ECX,*(undefined4 *)z1,*(undefined4 *)y1,*x1);
  FUN_004a64e4();
  FUN_004a3be4(local_10,&local_1c,extraout_ECX,(float)in_ST0);
  *x1 = local_1c;
  *(undefined4 *)y1 = local_18;
  *(undefined4 *)z1 = local_14;
  return;
}


// ====================================================================== //
// addr:      0060e63c
// name:      VectorRotateY
// signature: DWS-native: procedure VectorRotateY(var x1, y1, z1: Float; angle: Float)
// body_size: 100
// callers (0): (none)
// callees (3): FUN_004a2144, FUN_004a3c30, FUN_004a64e4
// ====================================================================== //


/* DWS-native: procedure VectorRotateY(var x1, y1, z1: Float; angle: Float) */

void __stdcall VectorRotateY(float *x1,float y1,float z1,float angle)

{
  undefined4 in_ECX;
  undefined4 extraout_ECX;
  undefined4 in_EDX;
  float10 in_ST0;
  float local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined1 local_10 [12];
  
  FUN_004a2144(local_10,in_EDX,in_ECX,*(undefined4 *)z1,*(undefined4 *)y1,*x1);
  FUN_004a64e4();
  FUN_004a3c30(local_10,&local_1c,extraout_ECX,(float)in_ST0);
  *x1 = local_1c;
  *(undefined4 *)y1 = local_18;
  *(undefined4 *)z1 = local_14;
  return;
}


// ====================================================================== //
// addr:      0060e6a0
// name:      VectorRotateZ
// signature: DWS-native: procedure VectorRotateZ(var x1, y1, z1: Float; angle: Float)
// body_size: 100
// callers (0): (none)
// callees (3): FUN_004a2144, FUN_004a3cc8, FUN_004a64e4
// ====================================================================== //


/* DWS-native: procedure VectorRotateZ(var x1, y1, z1: Float; angle: Float) */

void __stdcall VectorRotateZ(float *x1,float y1,float z1,float angle)

{
  undefined4 in_ECX;
  undefined4 extraout_ECX;
  undefined4 in_EDX;
  float10 in_ST0;
  float local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined1 local_10 [12];
  
  FUN_004a2144(local_10,in_EDX,in_ECX,*(undefined4 *)z1,*(undefined4 *)y1,*x1);
  FUN_004a64e4();
  FUN_004a3cc8(local_10,&local_1c,extraout_ECX,(float)in_ST0);
  *x1 = local_1c;
  *(undefined4 *)y1 = local_18;
  *(undefined4 *)z1 = local_14;
  return;
}


