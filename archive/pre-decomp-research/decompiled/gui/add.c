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
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_005d90bc(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xb8));
  iVar3 = FUN_00425a7c();
  return iVar3;
}


// --- GUIAddDataViewerZoneColor  @0067b960  body=117  c=0/5 ---
//   callees: FUN_00425a7c, FUN_005d90bc, GetDMScriptRoot, GetUIRootManager, _Vector_Init4Reversed


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: function GUIAddDataViewerZoneColor(cinr, cing, cinb, cina, coutr, coutg, coutb,
   couta: Float): Integer */

int __stdcall
GUIAddDataViewerZoneColor
          (float cinr,float cing,float cinb,float cina,float coutr,float coutg,float coutb,
          float couta)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 auStackY_17f0 [1520];
  undefined4 local_14;
  
  bVar6 = 0;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  iVar3 = FUN_005d90bc(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xb8));
  _Vector_Init4Reversed(&stack0xffffffec,extraout_EDX,extraout_ECX,cina,cinb,cing,cinr);
  puVar4 = (undefined4 *)(iVar3 + 0x14 + (uint)bVar6 * -8);
  *(undefined4 *)(iVar3 + 0x10) = local_14;
  puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
  *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
  *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
  puVar5[(uint)bVar6 * -2 + 1] =
       *(undefined4 *)
        ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) + ((uint)bVar6 * -2 + 1) * 4)
  ;
  _Vector_Init4Reversed(&stack0xffffffec,extraout_EDX_00,extraout_ECX_00,couta,coutb,coutg,coutr);
  puVar4 = (undefined4 *)(iVar3 + 0x24 + (uint)bVar6 * -8);
  *(undefined4 *)(iVar3 + 0x20) = local_14;
  puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
  *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
  *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
  puVar5[(uint)bVar6 * -2 + 1] =
       *(undefined4 *)
        ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) + ((uint)bVar6 * -2 + 1) * 4)
  ;
  iVar3 = FUN_00425a7c(iVar3);
  return iVar3;
}


// --- GUIAddDataViewerZoneColorExt  @0067ba50  body=123  c=0/5 ---
//   callees: FUN_00425a7c, FUN_005d90bc, GetDMScriptRoot, GetUIRootManager, _Vector_Init4Reversed


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: function GUIAddDataViewerZoneColorExt(csizescale, cinr, cing, cinb, cina, coutr,
   coutg, coutb, couta: Float): Integer */

int __stdcall
GUIAddDataViewerZoneColorExt
          (float csizescale,float cinr,float cing,float cinb,float cina,float coutr,float coutg,
          float coutb,float couta)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 auStackY_17f0 [1520];
  undefined4 local_14;
  
  bVar6 = 0;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  iVar3 = FUN_005d90bc(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xb8));
  *(float *)(iVar3 + 0x34) = csizescale;
  _Vector_Init4Reversed(&stack0xffffffec,extraout_EDX,extraout_ECX,cina,cinb,cing,cinr);
  puVar4 = (undefined4 *)(iVar3 + 0x14 + (uint)bVar6 * -8);
  *(undefined4 *)(iVar3 + 0x10) = local_14;
  puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
  *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
  *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
  puVar5[(uint)bVar6 * -2 + 1] =
       *(undefined4 *)
        ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) + ((uint)bVar6 * -2 + 1) * 4)
  ;
  _Vector_Init4Reversed(&stack0xffffffec,extraout_EDX_00,extraout_ECX_00,couta,coutb,coutg,coutr);
  puVar4 = (undefined4 *)(iVar3 + 0x24 + (uint)bVar6 * -8);
  *(undefined4 *)(iVar3 + 0x20) = local_14;
  puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
  *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
  *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
  puVar5[(uint)bVar6 * -2 + 1] =
       *(undefined4 *)
        ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) + ((uint)bVar6 * -2 + 1) * 4)
  ;
  iVar3 = FUN_00425a7c(iVar3);
  return iVar3;
}


// --- GUIAddDelayState  @0067c9ac  body=35  c=0/3 ---
//   callees: FUN_00770d44, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIAddDelayState(const state: String; unique, first: Boolean) */

void __stdcall GUIAddDelayState(char *state,bool unique,bool first)

{
  uint uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  uVar1 = (uint)first;
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
  FUN_00770d44(puVar3,state,unique,uVar1);
  return;
}


// --- GUIAddGroupDataViewer  @00678d24  body=61  c=0/4 ---
//   callees: FUN_005d7064, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: procedure GUIAddGroupDataViewer(agrhandle:integer) */

void __stdcall GUIAddGroupDataViewer(int agrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,agrhandle);
  if (puVar2 != (undefined *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    iVar4 = FUN_005d7064(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xa4));
    *(undefined **)(iVar4 + 0xc) = puVar2;
  }
  return;
}


// --- GUIAddGroupDataViewerCurrentSelection  @006790a4  body=84  c=0/4 ---
//   callees: FUN_005d8970, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: procedure GUIAddGroupDataViewerCurrentSelection(agrhandle:integer) */

void __stdcall GUIAddGroupDataViewerCurrentSelection(int agrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,agrhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
  if (*(int *)(*(int *)(puVar3 + 0xe8) + 0xf8) != 0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    FUN_005d8970(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xf8),puVar2);
  }
  return;
}


// --- GUIAddGroupDataViewerFixed  @00678de8  body=61  c=0/4 ---
//   callees: FUN_005d7064, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: procedure GUIAddGroupDataViewerFixed(agrhandle:integer) */

void __stdcall GUIAddGroupDataViewerFixed(int agrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,agrhandle);
  if (puVar2 != (undefined *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    iVar4 = FUN_005d7064(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xac));
    *(undefined **)(iVar4 + 0xc) = puVar2;
  }
  return;
}


// --- GUIAddGroupDataViewerZone  @00678f30  body=60  c=0/4 ---
//   callees: FUN_005d77d0, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: procedure GUIAddGroupDataViewerZone(agrhandle:integer) */

void __stdcall GUIAddGroupDataViewerZone(int agrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,agrhandle);
  if (puVar2 != (undefined *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    FUN_005d77d0(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xb4),puVar2);
  }
  return;
}


// --- GUIAddPlayerDataViewerZone  @0067b78c  body=60  c=0/4 ---
//   callees: FUN_005d909c, GetDMScriptRoot, GetUIRootManager, ValidatePlayerHandle


/* DWS-native: procedure GUIAddPlayerDataViewerZone(cplhandle: Integer) */

void __stdcall GUIAddPlayerDataViewerZone(int cplhandle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,cplhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    FUN_005d909c(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xb8),pTVar2);
  }
  return;
}


// --- GUIAddPlayerWithColorDataViewerZone  @0067b7c8  body=131  c=0/5 ---
//   callees: FUN_005d909c, GetDMScriptRoot, GetUIRootManager, ValidatePlayerHandle, _Vector_Init4Reversed


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GUIAddPlayerWithColorDataViewerZone(cplhandle: Integer; cinr, cing, cinb,
   cina, coutr, coutg, coutb, couta: Float) */

void __stdcall
GUIAddPlayerWithColorDataViewerZone
          (int cplhandle,float cinr,float cing,float cinb,float cina,float coutr,float coutg,
          float coutb,float couta)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  undefined *puVar3;
  int iVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  byte bVar7;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar7 = 0;
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,cplhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    iVar4 = FUN_005d909c(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xb8),pTVar2);
    _Vector_Init4Reversed(&stack0xffffffec);
    puVar5 = (undefined4 *)(iVar4 + 0x14 + (uint)bVar7 * -8);
    *(undefined4 *)(iVar4 + 0x10) = local_14;
    puVar6 = puVar5 + (uint)bVar7 * -2 + 1;
    *puVar5 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar7 * 0xfffffffe * 4);
    *puVar6 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar7 * -8 + (uint)bVar7 * -8);
    puVar6[(uint)bVar7 * -2 + 1] =
         *(undefined4 *)
          ((int)(&stack0xfffffff4 + (uint)bVar7 * -8 + (uint)bVar7 * -8) +
          ((uint)bVar7 * -2 + 1) * 4);
    _Vector_Init4Reversed(&stack0xffffffec);
    puVar5 = (undefined4 *)(iVar4 + 0x24 + (uint)bVar7 * -8);
    *(undefined4 *)(iVar4 + 0x20) = local_14;
    puVar6 = puVar5 + (uint)bVar7 * -2 + 1;
    *puVar5 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar7 * 0xfffffffe * 4);
    *puVar6 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar7 * -8 + (uint)bVar7 * -8);
    puVar6[(uint)bVar7 * -2 + 1] =
         *(undefined4 *)
          ((int)(&stack0xfffffff4 + (uint)bVar7 * -8 + (uint)bVar7 * -8) +
          ((uint)bVar7 * -2 + 1) * 4);
  }
  return;
}


