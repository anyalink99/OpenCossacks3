// =============================================================== //
// Bucket: gui/add
// Functions: 10
// =============================================================== //
//
// Table of contents:
//   GUIAddDataViewerZone                                         @ 0067b93c  body=36, c=0/4
//   GUIAddDataViewerZoneColor                                    @ 0067b960  body=117, c=0/5
//   GUIAddDataViewerZoneColorExt                                 @ 0067ba50  body=123, c=0/5
//   GUIAddDelayState                                             @ 0067c9ac  body=35, c=0/3
//   GUIAddGroupDataViewer                                        @ 00678d24  body=61, c=0/4
//   GUIAddGroupDataViewerCurrentSelection                        @ 006790a4  body=84, c=0/4
//   GUIAddGroupDataViewerFixed                                   @ 00678de8  body=61, c=0/4
//   GUIAddGroupDataViewerZone                                    @ 00678f30  body=60, c=0/4
//   GUIAddPlayerDataViewerZone                                   @ 0067b78c  body=60, c=0/4
//   GUIAddPlayerWithColorDataViewerZone                          @ 0067b7c8  body=131, c=0/5
//
// =============================================================== //

// --- GUIAddDataViewerZone  @0067b93c  body=36  c=0/4 ---
//   callees: FUN_00425a7c, FUN_005d90bc, FUN_007101f0, GetDMScriptRoot


/* DWS-native: function GUIAddDataViewerZone: Integer */

int __stdcall GUIAddDataViewerZone(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_005d90bc(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xb8));
  iVar1 = FUN_00425a7c();
  return iVar1;
}


// --- GUIAddDataViewerZoneColor  @0067b960  body=117  c=0/5 ---
//   callees: FUN_00425a7c, FUN_004a21e8, FUN_005d90bc, FUN_007101f0, GetDMScriptRoot


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: function GUIAddDataViewerZoneColor(cinr, cing, cinb, cina, coutr, coutg, coutb,
   couta: Float): Integer */

int __stdcall
GUIAddDataViewerZoneColor
          (float cinr,float cing,float cinb,float cina,float coutr,float coutg,float coutb,
          float couta)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  undefined4 *puVar2;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStackY_17f0 [1520];
  undefined4 local_14;
  
  bVar4 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005d90bc(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xb8));
  FUN_004a21e8(&stack0xffffffec,extraout_EDX,extraout_ECX,cina,cinb,cing,cinr);
  puVar2 = (undefined4 *)(iVar1 + 0x14 + (uint)bVar4 * -8);
  *(undefined4 *)(iVar1 + 0x10) = local_14;
  puVar3 = puVar2 + (uint)bVar4 * -2 + 1;
  *puVar2 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
  *puVar3 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
  puVar3[(uint)bVar4 * -2 + 1] =
       *(undefined4 *)
        ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) + ((uint)bVar4 * -2 + 1) * 4)
  ;
  FUN_004a21e8(&stack0xffffffec,extraout_EDX_00,extraout_ECX_00,couta,coutb,coutg,coutr);
  puVar2 = (undefined4 *)(iVar1 + 0x24 + (uint)bVar4 * -8);
  *(undefined4 *)(iVar1 + 0x20) = local_14;
  puVar3 = puVar2 + (uint)bVar4 * -2 + 1;
  *puVar2 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
  *puVar3 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
  puVar3[(uint)bVar4 * -2 + 1] =
       *(undefined4 *)
        ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) + ((uint)bVar4 * -2 + 1) * 4)
  ;
  iVar1 = FUN_00425a7c(iVar1);
  return iVar1;
}


// --- GUIAddDataViewerZoneColorExt  @0067ba50  body=123  c=0/5 ---
//   callees: FUN_00425a7c, FUN_004a21e8, FUN_005d90bc, FUN_007101f0, GetDMScriptRoot


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: function GUIAddDataViewerZoneColorExt(csizescale, cinr, cing, cinb, cina, coutr,
   coutg, coutb, couta: Float): Integer */

int __stdcall
GUIAddDataViewerZoneColorExt
          (float csizescale,float cinr,float cing,float cinb,float cina,float coutr,float coutg,
          float coutb,float couta)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  undefined4 *puVar2;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStackY_17f0 [1520];
  undefined4 local_14;
  
  bVar4 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005d90bc(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xb8));
  *(float *)(iVar1 + 0x34) = csizescale;
  FUN_004a21e8(&stack0xffffffec,extraout_EDX,extraout_ECX,cina,cinb,cing,cinr);
  puVar2 = (undefined4 *)(iVar1 + 0x14 + (uint)bVar4 * -8);
  *(undefined4 *)(iVar1 + 0x10) = local_14;
  puVar3 = puVar2 + (uint)bVar4 * -2 + 1;
  *puVar2 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
  *puVar3 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
  puVar3[(uint)bVar4 * -2 + 1] =
       *(undefined4 *)
        ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) + ((uint)bVar4 * -2 + 1) * 4)
  ;
  FUN_004a21e8(&stack0xffffffec,extraout_EDX_00,extraout_ECX_00,couta,coutb,coutg,coutr);
  puVar2 = (undefined4 *)(iVar1 + 0x24 + (uint)bVar4 * -8);
  *(undefined4 *)(iVar1 + 0x20) = local_14;
  puVar3 = puVar2 + (uint)bVar4 * -2 + 1;
  *puVar2 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
  *puVar3 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
  puVar3[(uint)bVar4 * -2 + 1] =
       *(undefined4 *)
        ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) + ((uint)bVar4 * -2 + 1) * 4)
  ;
  iVar1 = FUN_00425a7c(iVar1);
  return iVar1;
}


// --- GUIAddDelayState  @0067c9ac  body=35  c=0/3 ---
//   callees: FUN_00710248, FUN_00770d44, GetDMScriptRoot


/* DWS-native: procedure GUIAddDelayState(const state: String; unique, first: Boolean) */

void __stdcall GUIAddDelayState(char *state,bool unique,bool first)

{
  uint uVar1;
  int iVar2;
  undefined4 uVar3;
  
  uVar1 = (uint)first;
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  FUN_00770d44(uVar3,state,unique,uVar1);
  return;
}


// --- GUIAddGroupDataViewer  @00678d24  body=61  c=0/4 ---
//   callees: FUN_005d7064, FUN_007060d8, FUN_007101f0, GetDMScriptRoot


/* DWS-native: procedure GUIAddGroupDataViewer(agrhandle:integer) */

void __stdcall GUIAddGroupDataViewer(int agrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,agrhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    iVar3 = FUN_005d7064(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xa4));
    *(int *)(iVar3 + 0xc) = iVar2;
  }
  return;
}


// --- GUIAddGroupDataViewerCurrentSelection  @006790a4  body=84  c=0/4 ---
//   callees: FUN_005d8970, FUN_007060d8, FUN_007101f0, GetDMScriptRoot


/* DWS-native: procedure GUIAddGroupDataViewerCurrentSelection(agrhandle:integer) */

void __stdcall GUIAddGroupDataViewerCurrentSelection(int agrhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  uVar1 = FUN_007060d8(uVar1,agrhandle);
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
  if (*(int *)(*(int *)(iVar2 + 0xe8) + 0xf8) != 0) {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
    FUN_005d8970(*(undefined4 *)(*(int *)(iVar2 + 0xe8) + 0xf8),uVar1);
  }
  return;
}


// --- GUIAddGroupDataViewerFixed  @00678de8  body=61  c=0/4 ---
//   callees: FUN_005d7064, FUN_007060d8, FUN_007101f0, GetDMScriptRoot


/* DWS-native: procedure GUIAddGroupDataViewerFixed(agrhandle:integer) */

void __stdcall GUIAddGroupDataViewerFixed(int agrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,agrhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    iVar3 = FUN_005d7064(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xac));
    *(int *)(iVar3 + 0xc) = iVar2;
  }
  return;
}


// --- GUIAddGroupDataViewerZone  @00678f30  body=60  c=0/4 ---
//   callees: FUN_005d77d0, FUN_007060d8, FUN_007101f0, GetDMScriptRoot


/* DWS-native: procedure GUIAddGroupDataViewerZone(agrhandle:integer) */

void __stdcall GUIAddGroupDataViewerZone(int agrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,agrhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    FUN_005d77d0(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xb4),iVar2);
  }
  return;
}


// --- GUIAddPlayerDataViewerZone  @0067b78c  body=60  c=0/4 ---
//   callees: FUN_005d909c, FUN_00706180, FUN_007101f0, GetDMScriptRoot


/* DWS-native: procedure GUIAddPlayerDataViewerZone(cplhandle: Integer) */

void __stdcall GUIAddPlayerDataViewerZone(int cplhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,cplhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    FUN_005d909c(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xb8),iVar2);
  }
  return;
}


// --- GUIAddPlayerWithColorDataViewerZone  @0067b7c8  body=131  c=0/5 ---
//   callees: FUN_004a21e8, FUN_005d909c, FUN_00706180, FUN_007101f0, GetDMScriptRoot


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GUIAddPlayerWithColorDataViewerZone(cplhandle: Integer; cinr, cing, cinb,
   cina, coutr, coutg, coutb, couta: Float) */

void __stdcall
GUIAddPlayerWithColorDataViewerZone
          (int cplhandle,float cinr,float cing,float cinb,float cina,float coutr,float coutg,
          float coutb,float couta)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar6 = 0;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,cplhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    iVar2 = FUN_005d909c(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xb8),iVar2);
    FUN_004a21e8(&stack0xffffffec);
    puVar4 = (undefined4 *)(iVar2 + 0x14 + (uint)bVar6 * -8);
    *(undefined4 *)(iVar2 + 0x10) = local_14;
    puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
    *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
    *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
    puVar5[(uint)bVar6 * -2 + 1] =
         *(undefined4 *)
          ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) +
          ((uint)bVar6 * -2 + 1) * 4);
    FUN_004a21e8(&stack0xffffffec);
    puVar4 = (undefined4 *)(iVar2 + 0x24 + (uint)bVar6 * -8);
    *(undefined4 *)(iVar2 + 0x20) = local_14;
    puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
    *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
    *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
    puVar5[(uint)bVar6 * -2 + 1] =
         *(undefined4 *)
          ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) +
          ((uint)bVar6 * -2 + 1) * 4);
  }
  return;
}


