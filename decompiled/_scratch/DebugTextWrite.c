// addr:     006ec710
// name:     DebugTextWrite
// signature: DWS-native: procedure DebugTextWrite(const id, font, text: string; x, y, z, scale, r, g, b, a: Float; align, layout: Integer)
// body_size: 270
// callers:   (none)
// callees:   FUN_004cc3b4, FUN_004cc3c0, FUN_004e9bf0, FUN_0053da24, FUN_0053da6c, FUN_0053da8c, FUN_0053da9c, FUN_005a47c0, FUN_00890bbc, FUN_00890ca4, GetDMScriptRoot, GetGUIRoot, GetUIRootManager
// ----------------------------------------------------------------------


/* DWS-native: procedure DebugTextWrite(const id, font, text: string; x, y, z, scale, r, g, b, a:
   Float; align, layout: Integer) */

void __stdcall
DebugTextWrite(char *id,char *font,char *text,float x,float y,float z,float scale,float r,float g,
              float b,float a,int align,int layout)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  int *piVar4;
  
  if (DAT_008fa4e0 == (int *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
    DAT_008fa4e0 = (int *)(**(code **)(**(int **)(puVar2 + 0x158) + 0x6c))
                                    (*(int **)(puVar2 + 0x158),&PTR_FUN_004c659c);
    FUN_004cc3b4(DAT_008fa4e0,1);
    FUN_004cc3c0(DAT_008fa4e0,2);
    *(byte *)(DAT_008fa4e0 + 0xf) = *(byte *)(DAT_008fa4e0 + 0xf) | 8;
  }
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a47c0(*(undefined4 *)(puVar2 + 0x26c),font);
  if (iVar3 != 0) {
    piVar4 = (int *)(**(code **)(*DAT_008fa4e0 + 0x6c))(DAT_008fa4e0,&PTR_FUN_0053b0f0);
    *(byte *)(piVar4 + 0xf) = *(byte *)(piVar4 + 0xf) & 0xf7;
    (**(code **)(*piVar4 + 0x18))(piVar4,id);
    FUN_0053da6c(piVar4,text);
    FUN_0053da24(piVar4,iVar3);
    FUN_00890ca4(piVar4[0x11]);
    FUN_00890bbc(piVar4[0x14]);
    FUN_004e9bf0(piVar4[0x2d]);
    FUN_0053da8c(piVar4,align & 0xff);
    FUN_0053da9c(piVar4,layout & 0xff);
  }
  return;
}

