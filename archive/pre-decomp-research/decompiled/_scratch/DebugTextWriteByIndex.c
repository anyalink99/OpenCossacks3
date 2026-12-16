// addr:     006ec8d8
// name:     DebugTextWriteByIndex
// signature: DWS-native: procedure DebugTextWriteByIndex(const index: Integer; id, font, text: string; x, y, z, scale, r, g, b, a: Float; align, layout: Integer)
// body_size: 287
// callers:   (none)
// callees:   FUN_004e9bf0, FUN_0053da24, FUN_0053da6c, FUN_0053da8c, FUN_0053da9c, FUN_005a47c0, FUN_00890bbc, FUN_00890ca4, GetDMScriptRoot, GetGUIRoot, _System_IsClass, _System_LStrAddRef, _System_LStrArrayClr, _TGameObject_GetChildByIndex, _TGameObject_GetChildCount
// ----------------------------------------------------------------------


/* DWS-native: procedure DebugTextWriteByIndex(const index: Integer; id, font, text: string; x, y,
   z, scale, r, g, b, a: Float; align, layout: Integer) */

void __stdcall
DebugTextWriteByIndex
          (int index,char *id,char *font,char *text,float x,float y,float z,float scale,float r,
          float g,float b,float a,int align,int layout)

{
  bool bVar1;
  int iVar2;
  undefined *puVar3;
  int *piVar4;
  DMScriptRoot *pDVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6ec8e7;
  _System_LStrAddRef(id);
  puStack_c = (undefined1 *)0x6ec8ef;
  _System_LStrAddRef(font);
  puStack_c = (undefined1 *)0x6ec8f7;
  _System_LStrAddRef(text);
  puStack_10 = &LAB_006ec9f7;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  if ((DAT_008fa4e0 != 0) && (-1 < index)) {
    puStack_c = &stack0xfffffffc;
    iVar2 = _TGameObject_GetChildCount(DAT_008fa4e0);
    if (index < iVar2) {
      puVar3 = (undefined *)_TGameObject_GetChildByIndex(DAT_008fa4e0,index);
      bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_0053b0f0);
      if (bVar1) {
        piVar4 = (int *)_TGameObject_GetChildByIndex(DAT_008fa4e0,index);
        (**(code **)(*piVar4 + 0x18))(piVar4,id);
        pDVar5 = GetDMScriptRoot();
        puVar3 = GetGUIRoot((undefined *)pDVar5->submanager);
        iVar2 = FUN_005a47c0(*(undefined4 *)(puVar3 + 0x26c),font);
        if (iVar2 != 0) {
          FUN_0053da24(piVar4,iVar2);
        }
        FUN_0053da6c(piVar4,text);
        FUN_00890ca4(piVar4[0x11]);
        FUN_00890bbc(piVar4[0x14]);
        FUN_004e9bf0(piVar4[0x2d]);
        FUN_0053da8c(piVar4,align & 0xff);
        FUN_0053da9c(piVar4,layout & 0xff);
      }
    }
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006ec9fe;
  puStack_10 = (undefined1 *)0x6ec9f6;
  _System_LStrArrayClr(&id,3);
  return;
}

