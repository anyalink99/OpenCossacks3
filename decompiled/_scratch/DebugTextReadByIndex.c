// addr:     006eca04
// name:     DebugTextReadByIndex
// signature: DWS-native: procedure DebugTextReadByIndex(const index: Integer; var id, font, text: string; var x, y, z, scale, r, g, b, a: Float; var align, layout: Integer)
// body_size: 282
// callers:   (none)
// callees:   FUN_005a4818, GetDMScriptRoot, GetGUIRoot, _System_IsClass, _System_LStrAsg, _System_LStrClr, _TGameObject_GetChildByIndex, _TGameObject_GetChildCount
// ----------------------------------------------------------------------


/* DWS-native: procedure DebugTextReadByIndex(const index: Integer; var id, font, text: string; var
   x, y, z, scale, r, g, b, a: Float; var align, layout: Integer) */

void __stdcall
DebugTextReadByIndex
          (int index,char **id,char *font,char *text,float *x,float y,float z,float scale,float r,
          float g,float b,float a,int *align,int layout)

{
  bool bVar1;
  int iVar2;
  undefined *puVar3;
  DMScriptRoot *pDVar4;
  int iVar5;
  
  if ((DAT_008fa4e0 != 0) && (-1 < index)) {
    iVar2 = _TGameObject_GetChildCount(DAT_008fa4e0);
    if (index < iVar2) {
      puVar3 = (undefined *)_TGameObject_GetChildByIndex(DAT_008fa4e0,index);
      bVar1 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_0053b0f0);
      if (bVar1) {
        iVar2 = _TGameObject_GetChildByIndex(DAT_008fa4e0,index);
        _System_LStrAsg(id,*(char **)(iVar2 + 8));
        pDVar4 = GetDMScriptRoot();
        puVar3 = GetGUIRoot((undefined *)pDVar4->submanager);
        iVar5 = FUN_005a4818(*(undefined4 *)(puVar3 + 0x26c),*(undefined4 *)(iVar2 + 0xa8));
        if (iVar5 == 0) {
          _System_LStrClr((char **)font);
        }
        else {
          _System_LStrAsg((char **)font,*(char **)(iVar5 + 0x10));
        }
        _System_LStrAsg((char **)text,*(char **)(iVar2 + 0xac));
        iVar5 = *(int *)(iVar2 + 0x44);
        *x = *(float *)(iVar5 + 0x1c);
        *(undefined4 *)y = *(undefined4 *)(iVar5 + 0x20);
        *(undefined4 *)z = *(undefined4 *)(iVar5 + 0x24);
        *(undefined4 *)scale = *(undefined4 *)(*(int *)(iVar2 + 0x50) + 0x1c);
        iVar5 = *(int *)(iVar2 + 0xb4);
        *(undefined4 *)r = *(undefined4 *)(iVar5 + 0x18);
        *(undefined4 *)g = *(undefined4 *)(iVar5 + 0x1c);
        *(undefined4 *)b = *(undefined4 *)(iVar5 + 0x20);
        *(undefined4 *)a = *(undefined4 *)(iVar5 + 0x24);
        *align = (uint)*(byte *)(iVar2 + 0xb0);
        *(uint *)layout = (uint)*(byte *)(iVar2 + 0xb1);
      }
    }
  }
  return;
}

