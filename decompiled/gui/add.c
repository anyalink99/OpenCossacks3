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
//   callees: FUN_00425a7c, FUN_005d90bc, GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GUIAddDataViewerZone: Integer */

int __stdcall GUIAddDataViewerZone(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  FUN_005d90bc(*(undefined4 *)(*(int *)(puVar1 + 0xe8) + 0xb8));
  iVar2 = FUN_00425a7c();
  return iVar2;
}


// --- GUIAddDataViewerZoneColor  @0067b960  body=117  c=0/5 ---
//   callees: FUN_00425a7c, FUN_004a21e8, FUN_005d90bc, GetDMScriptRoot, GetUIRootManager


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: function GUIAddDataViewerZoneColor(cinr, cing, cinb, cina, coutr, coutg, coutb,
   couta: Float): Integer */

int __stdcall
GUIAddDataViewerZoneColor
          (float cinr,float cing,float cinb,float cina,float coutr,float coutg,float coutb,
          float couta)

{
  undefined *puVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  undefined4 *puVar3;
  undefined4 *puVar4;
  byte bVar5;
  undefined4 auStackY_17f0 [1520];
  undefined4 local_14;
  
  bVar5 = 0;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_005d90bc(*(undefined4 *)(*(int *)(puVar1 + 0xe8) + 0xb8));
  FUN_004a21e8(&stack0xffffffec,extraout_EDX,extraout_ECX,cina,cinb,cing,cinr);
  puVar3 = (undefined4 *)(iVar2 + 0x14 + (uint)bVar5 * -8);
  *(undefined4 *)(iVar2 + 0x10) = local_14;
  puVar4 = puVar3 + (uint)bVar5 * -2 + 1;
  *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar5 * 0xfffffffe * 4);
  *puVar4 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8);
  puVar4[(uint)bVar5 * -2 + 1] =
       *(undefined4 *)
        ((int)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8) + ((uint)bVar5 * -2 + 1) * 4)
  ;
  FUN_004a21e8(&stack0xffffffec,extraout_EDX_00,extraout_ECX_00,couta,coutb,coutg,coutr);
  puVar3 = (undefined4 *)(iVar2 + 0x24 + (uint)bVar5 * -8);
  *(undefined4 *)(iVar2 + 0x20) = local_14;
  puVar4 = puVar3 + (uint)bVar5 * -2 + 1;
  *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar5 * 0xfffffffe * 4);
  *puVar4 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8);
  puVar4[(uint)bVar5 * -2 + 1] =
       *(undefined4 *)
        ((int)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8) + ((uint)bVar5 * -2 + 1) * 4)
  ;
  iVar2 = FUN_00425a7c(iVar2);
  return iVar2;
}


// --- GUIAddDataViewerZoneColorExt  @0067ba50  body=123  c=0/5 ---
//   callees: FUN_00425a7c, FUN_004a21e8, FUN_005d90bc, GetDMScriptRoot, GetUIRootManager


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: function GUIAddDataViewerZoneColorExt(csizescale, cinr, cing, cinb, cina, coutr,
   coutg, coutb, couta: Float): Integer */

int __stdcall
GUIAddDataViewerZoneColorExt
          (float csizescale,float cinr,float cing,float cinb,float cina,float coutr,float coutg,
          float coutb,float couta)

{
  undefined *puVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  undefined4 *puVar3;
  undefined4 *puVar4;
  byte bVar5;
  undefined4 auStackY_17f0 [1520];
  undefined4 local_14;
  
  bVar5 = 0;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_005d90bc(*(undefined4 *)(*(int *)(puVar1 + 0xe8) + 0xb8));
  *(float *)(iVar2 + 0x34) = csizescale;
  FUN_004a21e8(&stack0xffffffec,extraout_EDX,extraout_ECX,cina,cinb,cing,cinr);
  puVar3 = (undefined4 *)(iVar2 + 0x14 + (uint)bVar5 * -8);
  *(undefined4 *)(iVar2 + 0x10) = local_14;
  puVar4 = puVar3 + (uint)bVar5 * -2 + 1;
  *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar5 * 0xfffffffe * 4);
  *puVar4 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8);
  puVar4[(uint)bVar5 * -2 + 1] =
       *(undefined4 *)
        ((int)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8) + ((uint)bVar5 * -2 + 1) * 4)
  ;
  FUN_004a21e8(&stack0xffffffec,extraout_EDX_00,extraout_ECX_00,couta,coutb,coutg,coutr);
  puVar3 = (undefined4 *)(iVar2 + 0x24 + (uint)bVar5 * -8);
  *(undefined4 *)(iVar2 + 0x20) = local_14;
  puVar4 = puVar3 + (uint)bVar5 * -2 + 1;
  *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar5 * 0xfffffffe * 4);
  *puVar4 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8);
  puVar4[(uint)bVar5 * -2 + 1] =
       *(undefined4 *)
        ((int)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8) + ((uint)bVar5 * -2 + 1) * 4)
  ;
  iVar2 = FUN_00425a7c(iVar2);
  return iVar2;
}


// --- GUIAddDelayState  @0067c9ac  body=35  c=0/3 ---
//   callees: FUN_00770d44, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIAddDelayState(const state: String; unique, first: Boolean) */

void __stdcall GUIAddDelayState(char *state,bool unique,bool first)

{
  uint uVar1;
  undefined *puVar2;
  
  uVar1 = (uint)first;
  puVar2 = GetDMScriptRoot();
  puVar2 = GetGUIRoot(*(undefined **)(puVar2 + 0x4c));
  FUN_00770d44(puVar2,state,unique,uVar1);
  return;
}


// --- GUIAddGroupDataViewer  @00678d24  body=61  c=0/4 ---
//   callees: FUN_005d7064, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: procedure GUIAddGroupDataViewer(agrhandle:integer) */

void __stdcall GUIAddGroupDataViewer(int agrhandle)

{
  undefined *puVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,agrhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetUIRootManager(*(undefined **)(puVar2 + 0x4c));
    iVar3 = FUN_005d7064(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xa4));
    *(undefined **)(iVar3 + 0xc) = puVar1;
  }
  return;
}


// --- GUIAddGroupDataViewerCurrentSelection  @006790a4  body=84  c=0/4 ---
//   callees: FUN_005d8970, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: procedure GUIAddGroupDataViewerCurrentSelection(agrhandle:integer) */

void __stdcall GUIAddGroupDataViewerCurrentSelection(int agrhandle)

{
  undefined *puVar1;
  undefined *puVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,agrhandle);
  puVar2 = GetDMScriptRoot();
  puVar2 = GetUIRootManager(*(undefined **)(puVar2 + 0x4c));
  if (*(int *)(*(int *)(puVar2 + 0xe8) + 0xf8) != 0) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetUIRootManager(*(undefined **)(puVar2 + 0x4c));
    FUN_005d8970(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xf8),puVar1);
  }
  return;
}


// --- GUIAddGroupDataViewerFixed  @00678de8  body=61  c=0/4 ---
//   callees: FUN_005d7064, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: procedure GUIAddGroupDataViewerFixed(agrhandle:integer) */

void __stdcall GUIAddGroupDataViewerFixed(int agrhandle)

{
  undefined *puVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,agrhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetUIRootManager(*(undefined **)(puVar2 + 0x4c));
    iVar3 = FUN_005d7064(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xac));
    *(undefined **)(iVar3 + 0xc) = puVar1;
  }
  return;
}


// --- GUIAddGroupDataViewerZone  @00678f30  body=60  c=0/4 ---
//   callees: FUN_005d77d0, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: procedure GUIAddGroupDataViewerZone(agrhandle:integer) */

void __stdcall GUIAddGroupDataViewerZone(int agrhandle)

{
  undefined *puVar1;
  undefined *puVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,agrhandle);
  if (puVar1 != (undefined *)0x0) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetUIRootManager(*(undefined **)(puVar2 + 0x4c));
    FUN_005d77d0(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xb4),puVar1);
  }
  return;
}


// --- GUIAddPlayerDataViewerZone  @0067b78c  body=60  c=0/4 ---
//   callees: FUN_005d909c, GetDMScriptRoot, GetUIRootManager, ValidatePlayerHandle


/* DWS-native: procedure GUIAddPlayerDataViewerZone(cplhandle: Integer) */

void __stdcall GUIAddPlayerDataViewerZone(int cplhandle)

{
  undefined *puVar1;
  TPlayer *pTVar2;
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle(puVar1,cplhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    FUN_005d909c(*(undefined4 *)(*(int *)(puVar1 + 0xe8) + 0xb8),pTVar2);
  }
  return;
}


// --- GUIAddPlayerWithColorDataViewerZone  @0067b7c8  body=131  c=0/5 ---
//   callees: FUN_004a21e8, FUN_005d909c, GetDMScriptRoot, GetUIRootManager, ValidatePlayerHandle


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GUIAddPlayerWithColorDataViewerZone(cplhandle: Integer; cinr, cing, cinb,
   cina, coutr, coutg, coutb, couta: Float) */

void __stdcall
GUIAddPlayerWithColorDataViewerZone
          (int cplhandle,float cinr,float cing,float cinb,float cina,float coutr,float coutg,
          float coutb,float couta)

{
  undefined *puVar1;
  TPlayer *pTVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar6 = 0;
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle(puVar1,cplhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    iVar3 = FUN_005d909c(*(undefined4 *)(*(int *)(puVar1 + 0xe8) + 0xb8),pTVar2);
    FUN_004a21e8(&stack0xffffffec);
    puVar4 = (undefined4 *)(iVar3 + 0x14 + (uint)bVar6 * -8);
    *(undefined4 *)(iVar3 + 0x10) = local_14;
    puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
    *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
    *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
    puVar5[(uint)bVar6 * -2 + 1] =
         *(undefined4 *)
          ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) +
          ((uint)bVar6 * -2 + 1) * 4);
    FUN_004a21e8(&stack0xffffffec);
    puVar4 = (undefined4 *)(iVar3 + 0x24 + (uint)bVar6 * -8);
    *(undefined4 *)(iVar3 + 0x20) = local_14;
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


