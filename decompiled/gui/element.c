// =============================================================== //
// Bucket: gui/element
// Functions: 155
// =============================================================== //
//
// Table of contents:
//   FormatGetGUIElementTextPosData                               @ 0067d4dc  body=257, c=0/9
//   FormatGetGUIElementTextRefData                               @ 0067d61c  body=274, c=0/9
//   FormatGetGUIElementTextTagData                               @ 0067d764  body=278, c=0/9
//   GUIElementAddDelayTimeFree                                   @ 0067db04  body=51, c=0/4
//   GUIElementBringToFront                                       @ 00678670  body=29, c=0/3
//   GUIElementEmulatePress                                       @ 006758ac  body=48, c=0/4
//   GUIElementInternalMouseMove                                  @ 0067ca44  body=92, c=0/3
//   GUIElementIsDelayTimeFree                                    @ 0067db38  body=54, c=0/4
//   GUIElementRemoveDelayTimeFree                                @ 0067db70  body=48, c=0/4
//   GUIElementSendToBack                                         @ 00678690  body=29, c=0/3
//   GetGUIElementAbsScaled                                       @ 00674afc  body=34, c=0/2
//   GetGUIElementAlignPosition                                   @ 00674870  body=52, c=0/4
//   GetGUIElementAllowScroll                                     @ 00678430  body=38, c=0/2
//   GetGUIElementBackgroundTextureOffset                         @ 00678adc  body=113, c=0/3
//   GetGUIElementBlink                                           @ 00674b74  body=33, c=0/3
//   GetGUIElementBlinkMode                                       @ 00674bb8  body=42, c=0/3
//   GetGUIElementBoundingBox                                     @ 00675230  body=90, c=0/4
//   GetGUIElementBoundingLogicBox                                @ 0067528c  body=92, c=0/4
//   GetGUIElementButtonStyle                                     @ 00677ed8  body=80, c=0/5
//   GetGUIElementChecked                                         @ 00677f60  body=55, c=0/3
//   GetGUIElementChildrenByIndex                                 @ 00674200  body=79, c=0/4
//   GetGUIElementChildrenCount                                   @ 006741dc  body=33, c=0/3
//   GetGUIElementColor                                           @ 0067d154  body=91, c=0/3
//   GetGUIElementColorAttention                                  @ 0067cfe4  body=91, c=0/3
//   GetGUIElementColorExtraInfo                                  @ 0067d09c  body=91, c=0/3
//   GetGUIElementColorInfo                                       @ 0067d040  body=91, c=0/3
//   GetGUIElementColorWarning                                    @ 0067d0f8  body=91, c=0/3
//   GetGUIElementCursorByIndex                                   @ 006755e8  body=34, c=0/2
//   GetGUIElementCursorByName                                    @ 00675568  body=105, c=0/4
//   GetGUIElementEditMultiLineMode                               @ 00676750  body=55, c=0/3
//   GetGUIElementEnabled                                         @ 006775f4  body=68, c=0/3
//   GetGUIElementFadeStarted                                     @ 00678728  body=55, c=0/3
//   GetGUIElementFocusedByHandle                                 @ 0067889c  body=33, c=0/3
//   GetGUIElementFont                                            @ 006758dc  body=80, c=0/4
//   GetGUIElementFontHeight                                      @ 006777e0  body=106, c=0/6
//   GetGUIElementFontTextFormatRect                              @ 0067cb20  body=161, c=0/8
//   GetGUIElementFontTextRect                                    @ 00677638  body=161, c=0/8
//   GetGUIElementFontWideTextFormatRect                          @ 0067cbc4  body=243, c=0/11
//   GetGUIElementFontWideTextRect                                @ 006776dc  body=243, c=0/11
//   GetGUIElementHAlign                                          @ 0067465c  body=63, c=0/4
//   GetGUIElementHScroll                                         @ 006783d0  body=56, c=0/4
//   GetGUIElementHeight                                          @ 00674f9c  body=34, c=0/2
//   GetGUIElementHint                                            @ 00676b5c  body=89, c=0/3
//   GetGUIElementHoverEnabled                                    @ 00677e64  body=55, c=0/3
//   GetGUIElementIndexByNameParent                               @ 006743ac  body=42, c=0/3
//   GetGUIElementInstanced                                       @ 00674ab4  body=34, c=0/2
//   GetGUIElementLogicHeight                                     @ 0067502c  body=34, c=0/2
//   GetGUIElementLogicWidth                                      @ 00675008  body=34, c=0/2
//   GetGUIElementMaterial                                        @ 00677138  body=76, c=0/5
//   GetGUIElementNameByIndex                                     @ 00674400  body=63, c=0/3
//   GetGUIElementParentByIndex                                   @ 006741bc  body=31, c=0/2
//   GetGUIElementPositionX                                       @ 00674440  body=34, c=0/2
//   GetGUIElementPositionY                                       @ 00674464  body=34, c=0/2
//   GetGUIElementPressState                                      @ 00675880  body=43, c=0/4
//   GetGUIElementScale                                           @ 0067452c  body=64, c=0/2
//   GetGUIElementScaleX                                          @ 0067456c  body=47, c=0/2
//   GetGUIElementScaleY                                          @ 0067459c  body=47, c=0/2
//   GetGUIElementScrollButtonIndex                               @ 0067856c  body=138, c=0/3
//   GetGUIElementStateHoverMaterial                              @ 0067721c  body=80, c=0/4
//   GetGUIElementStateNormalMaterial                             @ 006771cc  body=80, c=0/4
//   GetGUIElementStringTag                                       @ 00676b1c  body=63, c=0/3
//   GetGUIElementTag                                             @ 00676ad0  body=31, c=0/2
//   GetGUIElementText                                            @ 00675a18  body=67, c=0/3
//   GetGUIElementTextAlign                                       @ 0067478c  body=210, c=0/7
//   GetGUIElementTextFormatted                                   @ 0067d1e8  body=55, c=0/3
//   GetGUIElementTextRect                                        @ 00675b00  body=68, c=0/2
//   GetGUIElementTileScales                                      @ 0067532c  body=69, c=0/3
//   GetGUIElementTopIndexByName                                  @ 006743d8  body=40, c=0/3
//   GetGUIElementUnderMouse                                      @ 00678828  body=19, c=0/3
//   GetGUIElementUseUserColor                                    @ 00675d24  body=55, c=0/3
//   GetGUIElementUserBlend                                       @ 00675cb8  body=51, c=0/2
//   GetGUIElementUserColor                                       @ 00675db4  body=91, c=0/3
//   GetGUIElementVAlign                                          @ 0067461c  body=63, c=0/4
//   GetGUIElementVScroll                                         @ 00678398  body=56, c=0/3
//   GetGUIElementVisible                                         @ 00674a74  body=31, c=0/2
//   GetGUIElementWideText                                        @ 00675aa0  body=95, c=0/5
//   GetGUIElementWideTextRect                                    @ 00675b44  body=142, c=0/5
//   GetGUIElementWidth                                           @ 00674f78  body=34, c=0/2
//   GetGUIElementZOrder                                          @ 00678544  body=39, c=0/3
//   SetGUIElementAbsScaled                                       @ 00674b20  body=33, c=0/2
//   SetGUIElementAlign                                           @ 006746f4  body=56, c=0/4
//   SetGUIElementAllPositionRect                                 @ 006751d0  body=96, c=0/2
//   SetGUIElementAllRect                                         @ 006750fc  body=78, c=0/2
//   SetGUIElementAllowScroll                                     @ 00678408  body=37, c=0/2
//   SetGUIElementBackgroundCornerOffset                          @ 00678a28  body=54, c=0/3
//   SetGUIElementBackgroundMaterial                              @ 00678914  body=181, c=0/12
//   SetGUIElementBackgroundSideOffset                            @ 006789f0  body=54, c=0/3
//   SetGUIElementBackgroundTextureOffset                         @ 00678a60  body=122, c=0/4
//   SetGUIElementBlink                                           @ 00674b44  body=48, c=0/4
//   SetGUIElementBlinkColor                                      @ 00675c3c  body=87, c=0/4
//   SetGUIElementBlinkMode                                       @ 00674b98  body=32, c=0/3
//   SetGUIElementButtonStyle                                     @ 00677e9c  body=59, c=0/4
//   SetGUIElementChecked                                         @ 00677f28  body=54, c=0/3
//   SetGUIElementColor                                           @ 00675be4  body=87, c=0/4
//   SetGUIElementColorAttention                                  @ 0067ce84  body=87, c=0/4
//   SetGUIElementColorExtraInfo                                  @ 0067cf34  body=87, c=0/4
//   SetGUIElementColorInfo                                       @ 0067cedc  body=87, c=0/4
//   SetGUIElementColorWarning                                    @ 0067cf8c  body=87, c=0/4
//   SetGUIElementCurrentProperty                                 @ 00677c34  body=154, c=0/5
//   SetGUIElementCursorByIndex                                   @ 00675544  body=33, c=0/2
//   SetGUIElementCursorByName                                    @ 006754e0  body=98, c=0/4
//   SetGUIElementEditChar                                        @ 0067665c  body=112, c=0/6
//   SetGUIElementEditFilter                                      @ 006766dc  body=59, c=0/4
//   SetGUIElementEditMultiLineMode                               @ 00676718  body=54, c=0/3
//   SetGUIElementEnabled                                         @ 006775ac  body=69, c=0/3
//   SetGUIElementFadeAutoDestroy                                 @ 00676030  body=54, c=0/3
//   SetGUIElementFadeCount                                       @ 00675f94  body=54, c=0/3
//   SetGUIElementFadeInEnabled                                   @ 00675e80  body=96, c=0/3
//   SetGUIElementFadeOutEnabled                                  @ 00675ee4  body=96, c=0/3
//   SetGUIElementFadeRecursiveEnabled                            @ 00675f48  body=73, c=0/3
//   SetGUIElementFadeStart                                       @ 00676068  body=55, c=0/4
//   SetGUIElementFadingTimes                                     @ 00675e10  body=105, c=0/3
//   SetGUIElementFocusedHandle                                   @ 0067885c  body=54, c=0/4
//   SetGUIElementFont                                            @ 0067592c  body=193, c=0/8
//   SetGUIElementFontHeight                                      @ 0067784c  body=105, c=0/6
//   SetGUIElementFreezeEnabled                                   @ 00675fcc  body=96, c=0/3
//   SetGUIElementHAlign                                          @ 006746c8  body=42, c=0/3
//   SetGUIElementHeight                                          @ 00674fe4  body=33, c=0/2
//   SetGUIElementHint                                            @ 00676bc0  body=42, c=0/3
//   SetGUIElementHoverEnabled                                    @ 00677bfc  body=54, c=0/3
//   SetGUIElementInstanced                                       @ 00674ad8  body=33, c=0/2
//   SetGUIElementLogicHeight                                     @ 00675074  body=35, c=0/2
//   SetGUIElementLogicPositionRect                               @ 00675188  body=72, c=0/2
//   SetGUIElementLogicRect                                       @ 006750c4  body=54, c=0/2
//   SetGUIElementLogicWidth                                      @ 00675050  body=35, c=0/2
//   SetGUIElementMaterial                                        @ 006770fc  body=58, c=0/3
//   SetGUIElementMaterialOffset                                  @ 0067726c  body=65, c=0/3
//   SetGUIElementMaxTextLength                                   @ 00676788  body=55, c=0/4
//   SetGUIElementName                                            @ 006784c8  body=42, c=0/3
//   SetGUIElementPosition                                        @ 006744d0  body=42, c=0/2
//   SetGUIElementPositionRect                                    @ 0067514c  body=60, c=0/2
//   SetGUIElementPositionX                                       @ 00674488  body=33, c=0/2
//   SetGUIElementPositionY                                       @ 006744ac  body=33, c=0/2
//   SetGUIElementPressState                                      @ 00675854  body=43, c=0/4
//   SetGUIElementRect                                            @ 00675098  body=42, c=0/2
//   SetGUIElementScale                                           @ 006744fc  body=48, c=0/3
//   SetGUIElementScaleX                                          @ 006745cc  body=37, c=0/3
//   SetGUIElementScaleY                                          @ 006745f4  body=40, c=0/3
//   SetGUIElementSelStart                                        @ 00676624  body=55, c=0/4
//   SetGUIElementStateMaterial                                   @ 00677184  body=69, c=0/5
//   SetGUIElementStringTag                                       @ 00676af0  body=42, c=0/3
//   SetGUIElementTag                                             @ 00676ab0  body=30, c=0/2
//   SetGUIElementText                                            @ 006759f0  body=39, c=0/2
//   SetGUIElementTextAlign                                       @ 0067472c  body=95, c=0/5
//   SetGUIElementTextFormatted                                   @ 0067d1b0  body=54, c=0/3
//   SetGUIElementTileScales                                      @ 006752e8  body=65, c=0/3
//   SetGUIElementUseUserColor                                    @ 00675cec  body=54, c=0/3
//   SetGUIElementUserBlend                                       @ 00675c94  body=36, c=0/3
//   SetGUIElementUserColor                                       @ 00675d5c  body=87, c=0/4
//   SetGUIElementVAlign                                          @ 0067469c  body=42, c=0/3
//   SetGUIElementVisible                                         @ 00674a94  body=32, c=0/2
//   SetGUIElementVisibleProperties                               @ 00677d14  body=242, c=0/6
//   SetGUIElementWideText                                        @ 00675a5c  body=66, c=0/3
//   SetGUIElementWidth                                           @ 00674fc0  body=33, c=0/2
//   SetGUIElementZOrder                                          @ 006784f4  body=80, c=0/3
//
// =============================================================== //

// --- FormatGetGUIElementTextPosData  @0067d4dc  body=257  c=0/9 ---
//   callees: FUN_0053b524, FUN_0053d040, FUN_0086ac1c, FUN_0086ac38, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _System_LStrAsg, ... +1 more


/* DWS-native: procedure FormatGetGUIElementTextPosData(index, pos: Integer; var x, y: Integer; var
   style: String; var r, g, b, a: Float) */

void __stdcall
FormatGetGUIElementTextPosData
          (int index,int pos,int *x,int y,char **style,float *r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined *puVar5;
  undefined *puVar6;
  undefined *puVar7;
  undefined *puVar8;
  undefined *puVar9;
  undefined4 uVar10;
  undefined4 uStack_30;
  undefined1 *puStack_2c;
  undefined1 *puStack_28;
  char *local_1c;
  float local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_28 = &stack0xfffffffc;
  local_1c = (char *)0x0;
  puStack_2c = &LAB_0067d5dd;
  uStack_30 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_30;
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if ((bVar1) && (*(int *)(obj + 0x194) != 0)) {
      uVar10 = 1;
      puVar9 = obj + 0x19c;
      puVar8 = obj + 0x1cc;
      puVar7 = obj + 0x1dc;
      puVar6 = obj + 0x1ec;
      puVar5 = obj + 0x1fc;
      uVar3 = FUN_0086ac1c(obj);
      uVar4 = FUN_0086ac38(obj);
      FUN_0053b524(*(undefined4 *)(obj + 0x1c0),pos,*(undefined4 *)(obj + 0x194),&local_18,&local_8,
                   y,x,uVar4,uVar3,puVar5,puVar6,puVar7,puVar8,puVar9,uVar10);
      *r = local_18;
      *(undefined4 *)g = local_14;
      *(undefined4 *)b = local_10;
      *(undefined4 *)a = local_c;
      FUN_0053d040(*(undefined4 *)(obj + 0x194),local_8,&local_1c);
      _System_LStrAsg(style,local_1c);
    }
  }
  *in_FS_OFFSET = uStack_30;
  puStack_28 = &LAB_0067d5e4;
  puStack_2c = (undefined1 *)0x67d5dc;
  _System_LStrClr(&local_1c);
  return;
}


// --- FormatGetGUIElementTextRefData  @0067d61c  body=274  c=0/9 ---
//   callees: FUN_0053b7d8, FUN_0053d040, FUN_0086ac1c, FUN_0086ac38, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _System_LStrAsg, ... +1 more


/* DWS-native: function FormatGetGUIElementTextRefData(index, refind: Integer; var refpos: Integer;
   var refarg, refval: String; var x, y: Integer; var style: String; var r, g, b, a: Float): Boolean
    */

bool __stdcall
FormatGetGUIElementTextRefData
          (int index,int refind,int *refpos,char **refarg,char *refval,int *x,int y,char **style,
          float *r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 uVar3;
  undefined4 uVar4;
  char *pcVar5;
  undefined4 *in_FS_OFFSET;
  undefined *puVar6;
  undefined *puVar7;
  undefined *puVar8;
  undefined *puVar9;
  undefined *puVar10;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  char *local_1c;
  float local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_2c = &stack0xfffffffc;
  local_1c = (char *)0x0;
  puStack_30 = &LAB_0067d72e;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (((obj != (undefined *)0x0) &&
      (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480), bVar1)) &&
     (*(int *)(obj + 0x194) != 0)) {
    puVar10 = obj + 0x19c;
    puVar9 = obj + 0x1cc;
    puVar8 = obj + 0x1dc;
    puVar7 = obj + 0x1ec;
    puVar6 = obj + 0x1fc;
    uVar3 = FUN_0086ac1c(obj);
    uVar4 = FUN_0086ac38(obj);
    FUN_0053b7d8(*(undefined4 *)(obj + 0x1c0),refind,*(undefined4 *)(obj + 0x194),&local_18,&local_8
                 ,y,x,refval,refarg,refpos,uVar4,uVar3,puVar6,puVar7,puVar8,puVar9,puVar10);
    *r = local_18;
    *(undefined4 *)g = local_14;
    *(undefined4 *)b = local_10;
    *(undefined4 *)a = local_c;
    FUN_0053d040(*(undefined4 *)(obj + 0x194),local_8,&local_1c);
    _System_LStrAsg(style,local_1c);
  }
  *in_FS_OFFSET = uStack_34;
  puStack_2c = &LAB_0067d735;
  puStack_30 = (undefined1 *)0x67d72d;
  pcVar5 = _System_LStrClr(&local_1c);
  return SUB41(pcVar5,0);
}


// --- FormatGetGUIElementTextTagData  @0067d764  body=278  c=0/9 ---
//   callees: FUN_0053ba0c, FUN_0053d040, FUN_0086ac1c, FUN_0086ac38, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _System_LStrAsg, ... +1 more


/* DWS-native: function FormatGetGUIElementTextTagData(index, tagind: Integer; var tag: String; var
   tagpos, taglen: Integer; var tagarg: String; var x, y: Integer; var style: String; var r, g, b,
   a: Float): Boolean */

bool __stdcall
FormatGetGUIElementTextTagData
          (int index,int tagind,char **tag,int *tagpos,int taglen,char **tagarg,int *x,int y,
          char **style,float *r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 uVar3;
  undefined4 uVar4;
  char *pcVar5;
  undefined4 *in_FS_OFFSET;
  undefined *puVar6;
  undefined *puVar7;
  undefined *puVar8;
  undefined *puVar9;
  undefined *puVar10;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  char *local_1c;
  float local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_2c = &stack0xfffffffc;
  local_1c = (char *)0x0;
  puStack_30 = &LAB_0067d87a;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (((obj != (undefined *)0x0) &&
      (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480), bVar1)) &&
     (*(int *)(obj + 0x194) != 0)) {
    puVar10 = obj + 0x19c;
    puVar9 = obj + 0x1cc;
    puVar8 = obj + 0x1dc;
    puVar7 = obj + 0x1ec;
    puVar6 = obj + 0x1fc;
    uVar3 = FUN_0086ac1c(obj);
    uVar4 = FUN_0086ac38(obj);
    FUN_0053ba0c(*(undefined4 *)(obj + 0x1c0),tagind,*(undefined4 *)(obj + 0x194),&local_18,&local_8
                 ,y,x,tagarg,taglen,tagpos,tag,uVar4,uVar3,puVar6,puVar7,puVar8,puVar9,puVar10);
    *r = local_18;
    *(undefined4 *)g = local_14;
    *(undefined4 *)b = local_10;
    *(undefined4 *)a = local_c;
    FUN_0053d040(*(undefined4 *)(obj + 0x194),local_8,&local_1c);
    _System_LStrAsg(style,local_1c);
  }
  *in_FS_OFFSET = uStack_34;
  puStack_2c = &LAB_0067d881;
  puStack_30 = (undefined1 *)0x67d879;
  pcVar5 = _System_LStrClr(&local_1c);
  return SUB41(pcVar5,0);
}


// --- GUIElementAddDelayTimeFree  @0067db04  body=51  c=0/4 ---
//   callees: FUN_00770c04, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIElementAddDelayTimeFree(index: Integer; time: Float) */

void __stdcall GUIElementAddDelayTimeFree(int index,float time)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    FUN_00770c04(puVar3,iVar2,extraout_ECX,time);
  }
  return;
}


// --- GUIElementBringToFront  @00678670  body=29  c=0/3 ---
//   callees: FUN_00869cd4, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure GUIElementBringToFront(index: Integer) */

void __stdcall GUIElementBringToFront(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    FUN_00869cd4();
  }
  return;
}


// --- GUIElementEmulatePress  @006758ac  body=48  c=0/4 ---
//   callees: FUN_0076dacc, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIElementEmulatePress(index: Integer) */

void __stdcall GUIElementEmulatePress(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    FUN_0076dacc(puVar3,iVar2);
  }
  return;
}


// --- GUIElementInternalMouseMove  @0067ca44  body=92  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIElementInternalMouseMove(index: Integer) */

void __stdcall GUIElementInternalMouseMove(int index)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  undefined *puVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetCollectionItemByIndex(pDVar1,index);
  if (piVar2 != (int *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    uVar5 = *(undefined4 *)(puVar3 + 0x368);
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    uVar4 = *(undefined4 *)(puVar3 + 0x36c);
    pDVar1 = GetDMScriptRoot();
    (**(code **)(*piVar2 + 0x124))(piVar2,pDVar1->submanager,0,uVar4,uVar5);
  }
  return;
}


// --- GUIElementIsDelayTimeFree  @0067db38  body=54  c=0/4 ---
//   callees: FUN_00770cb4, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIElementIsDelayTimeFree(index: Integer): Boolean */

bool __stdcall GUIElementIsDelayTimeFree(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  undefined1 unaff_BL;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    unaff_BL = FUN_00770cb4(puVar3,iVar2);
  }
  return (bool)unaff_BL;
}


// --- GUIElementRemoveDelayTimeFree  @0067db70  body=48  c=0/4 ---
//   callees: FUN_00770d00, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIElementRemoveDelayTimeFree(index: Integer) */

void __stdcall GUIElementRemoveDelayTimeFree(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    FUN_00770d00(puVar3,iVar2);
  }
  return;
}


// --- GUIElementSendToBack  @00678690  body=29  c=0/3 ---
//   callees: FUN_00869cf8, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure GUIElementSendToBack(index: Integer) */

void __stdcall GUIElementSendToBack(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    FUN_00869cf8();
  }
  return;
}


// --- GetGUIElementAbsScaled  @00674afc  body=34  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementAbsScaled(index: Integer): Boolean */

bool __stdcall GetGUIElementAbsScaled(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(pDVar2,index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x101);
  }
  return (bool)uVar1;
}


// --- GetGUIElementAlignPosition  @00674870  body=52  c=0/4 ---
//   callees: FUN_00868138, FUN_0086835c, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure GetGUIElementAlignPosition(index: Integer; var x: Integer; var y: Integer)
    */

void __stdcall GetGUIElementAlignPosition(int index,int *x,int *y)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    iVar3 = FUN_00868138(iVar2);
    *x = iVar3;
    iVar2 = FUN_0086835c(iVar2);
    *y = iVar2;
  }
  return;
}


// --- GetGUIElementAllowScroll  @00678430  body=38  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementAllowScroll(index: Integer): Boolean */

bool __stdcall GetGUIElementAllowScroll(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(pDVar2,index);
  if ((iVar3 == 0) || (iVar3 == 0)) {
    uVar1 = 1;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0xc5);
  }
  return (bool)uVar1;
}


// --- GetGUIElementBackgroundTextureOffset  @00678adc  body=113  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GetGUIElementBackgroundTextureOffset(aindex: Integer; var left, right, top,
   bottom, tilex, tiley: Float) */

void __stdcall
GetGUIElementBackgroundTextureOffset
          (int aindex,float *left,float right,float top,float bottom,float tilex,float tiley)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f6e70);
    if (bVar1) {
      *left = *(float *)(obj + 0x1b4);
      *(undefined4 *)right = *(undefined4 *)(obj + 0x1b8);
      *(undefined4 *)top = *(undefined4 *)(obj + 0x1bc);
      *(undefined4 *)bottom = *(undefined4 *)(obj + 0x1c0);
      *(undefined4 *)tilex = *(undefined4 *)(obj + 0x1c4);
      *(undefined4 *)tiley = *(undefined4 *)(obj + 0x1c8);
    }
  }
  return;
}


// --- GetGUIElementBlink  @00674b74  body=33  c=0/3 ---
//   callees: FUN_0086914c, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementBlink(index: Integer): Boolean */

bool __stdcall GetGUIElementBlink(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(pDVar2,index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0086914c();
  }
  return (bool)uVar1;
}


// --- GetGUIElementBlinkMode  @00674bb8  body=42  c=0/3 ---
//   callees: FUN_008687a4, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementBlinkMode(index: Integer): Integer */

int __stdcall GetGUIElementBlinkMode(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  uint uVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_008687a4(iVar2);
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


// --- GetGUIElementBoundingBox  @00675230  body=90  c=0/4 ---
//   callees: FUN_004236a8, FUN_0086973c, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure GetGUIElementBoundingBox(index: Integer; var x: Integer; var y: Integer;
   var width: Integer; var height: Integer) */

void __stdcall GetGUIElementBoundingBox(int index,int *x,int *y,int *width,int *height)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 == 0) {
    FUN_004236a8(0,0,0,&local_14,0);
  }
  else {
    FUN_0086973c(iVar2,&local_14);
  }
  *x = local_14;
  *y = local_10;
  *width = local_c - local_14;
  *height = local_10 - local_8;
  return;
}


// --- GetGUIElementBoundingLogicBox  @0067528c  body=92  c=0/4 ---
//   callees: FUN_004236a8, FUN_00869804, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure GetGUIElementBoundingLogicBox(index: Integer; var x: Integer; var y:
   Integer; var width: Integer; var height: Integer) */

void __stdcall GetGUIElementBoundingLogicBox(int index,int *x,int *y,int *width,int *height)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 == 0) {
    FUN_004236a8(0,0,0,&local_14,0);
  }
  else {
    FUN_00869804(iVar2,&local_14);
  }
  *x = local_14;
  *y = local_10;
  *width = local_c - local_14;
  *height = local_8 - local_10;
  return;
}


// --- GetGUIElementButtonStyle  @00677ed8  body=80  c=0/5 ---
//   callees: FUN_0057d968, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _System_LStrAsg


/* DWS-native: function GetGUIElementButtonStyle(index: Integer): String */

char * __stdcall GetGUIElementButtonStyle(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined3 extraout_var;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,in_stack_00000008);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_0057d538), bVar1)) {
    pcVar3 = (char *)FUN_0057d968(CONCAT31(extraout_var,obj[0x2a5]),index);
    return pcVar3;
  }
  _System_LStrAsg((char **)index,*(char **)PTR_DAT_008fc930);
  return (char *)index;
}


// --- GetGUIElementChecked  @00677f60  body=55  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIElementChecked(index: Integer): Boolean */

bool __stdcall GetGUIElementChecked(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_0057d538), bVar1)) {
    return (bool)obj[0x2a6];
  }
  return false;
}


// --- GetGUIElementChildrenByIndex  @00674200  body=79  c=0/4 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _TGameObject_GetChildByIndex, _TGameObject_GetChildCount


/* DWS-native: function GetGUIElementChildrenByIndex(ahandle: Integer; aindex: Integer): Integer */

int __stdcall GetGUIElementChildrenByIndex(int ahandle,int aindex)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  uint uVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,ahandle);
  if (iVar2 == 0) {
LAB_00674247:
    iVar2 = 0;
  }
  else {
    uVar3 = _TGameObject_GetChildCount(iVar2);
    if ((int)uVar3 < 0) {
      if ((int)uVar3 >> 0x1f < 1) goto LAB_00674247;
    }
    else if (uVar3 <= (uint)aindex) goto LAB_00674247;
    iVar2 = _TGameObject_GetChildByIndex(iVar2,aindex);
  }
  return iVar2;
}


// --- GetGUIElementChildrenCount  @006741dc  body=33  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _TGameObject_GetChildCount


/* DWS-native: function GetGUIElementChildrenCount(ahandle: Integer): Integer */

int __stdcall GetGUIElementChildrenCount(int ahandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,ahandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = _TGameObject_GetChildCount();
  }
  return iVar2;
}


// --- GetGUIElementColor  @0067d154  body=91  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GetGUIElementColor(index: Integer; var r, g, b, a: Float) */

void __stdcall GetGUIElementColor(int index,float *r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      *r = *(float *)(obj + 0x19c);
      *(undefined4 *)g = *(undefined4 *)(obj + 0x1a0);
      *(undefined4 *)b = *(undefined4 *)(obj + 0x1a4);
      *(undefined4 *)a = *(undefined4 *)(obj + 0x1a8);
    }
  }
  return;
}


// --- GetGUIElementColorAttention  @0067cfe4  body=91  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GetGUIElementColorAttention(index: Integer; var r, g, b, a: Float) */

void __stdcall GetGUIElementColorAttention(int index,float *r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      *r = *(float *)(obj + 0x1cc);
      *(undefined4 *)g = *(undefined4 *)(obj + 0x1d0);
      *(undefined4 *)b = *(undefined4 *)(obj + 0x1d4);
      *(undefined4 *)a = *(undefined4 *)(obj + 0x1d8);
    }
  }
  return;
}


// --- GetGUIElementColorExtraInfo  @0067d09c  body=91  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GetGUIElementColorExtraInfo(index: Integer; var r, g, b, a: Float) */

void __stdcall GetGUIElementColorExtraInfo(int index,float *r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      *r = *(float *)(obj + 0x1ec);
      *(undefined4 *)g = *(undefined4 *)(obj + 0x1f0);
      *(undefined4 *)b = *(undefined4 *)(obj + 500);
      *(undefined4 *)a = *(undefined4 *)(obj + 0x1f8);
    }
  }
  return;
}


// --- GetGUIElementColorInfo  @0067d040  body=91  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GetGUIElementColorInfo(index: Integer; var r, g, b, a: Float) */

void __stdcall GetGUIElementColorInfo(int index,float *r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      *r = *(float *)(obj + 0x1dc);
      *(undefined4 *)g = *(undefined4 *)(obj + 0x1e0);
      *(undefined4 *)b = *(undefined4 *)(obj + 0x1e4);
      *(undefined4 *)a = *(undefined4 *)(obj + 0x1e8);
    }
  }
  return;
}


// --- GetGUIElementColorWarning  @0067d0f8  body=91  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GetGUIElementColorWarning(index: Integer; var r, g, b, a: Float) */

void __stdcall GetGUIElementColorWarning(int index,float *r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      *r = *(float *)(obj + 0x1fc);
      *(undefined4 *)g = *(undefined4 *)(obj + 0x200);
      *(undefined4 *)b = *(undefined4 *)(obj + 0x204);
      *(undefined4 *)a = *(undefined4 *)(obj + 0x208);
    }
  }
  return;
}


// --- GetGUIElementCursorByIndex  @006755e8  body=34  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementCursorByIndex(index: Integer): Integer */

int __stdcall GetGUIElementCursorByIndex(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xb0);
  }
  return iVar2;
}


// --- GetGUIElementCursorByName  @00675568  body=105  c=0/4 ---
//   callees: FUN_005a68c0, GetCollectionItemByIndex, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetGUIElementCursorByName(index: Integer): String */

char * __stdcall GetGUIElementCursorByName(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    _System_LStrAsg((char **)index,"crDefault");
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_005a68c0(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0xf0),
                         *(undefined4 *)(iVar2 + 0xb0));
    if (iVar2 == 0) {
      _System_LStrAsg((char **)index,"crDefault");
    }
    else {
      _System_LStrAsg((char **)index,*(char **)(iVar2 + 0x10));
    }
  }
  return (char *)index;
}


// --- GetGUIElementEditMultiLineMode  @00676750  body=55  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIElementEditMultiLineMode(index: Integer): Boolean */

bool __stdcall GetGUIElementEditMultiLineMode(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a6d00), bVar1)) {
    return (bool)obj[0x28c];
  }
  return false;
}


// --- GetGUIElementEnabled  @006775f4  body=68  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIElementEnabled(index: Integer): Boolean */

bool __stdcall GetGUIElementEnabled(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined1 unaff_BL;
  
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager != (TGameSubManager *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
    if ((obj != (undefined *)0x0) &&
       (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_0057d538), bVar1)) {
      return (bool)obj[0x284];
    }
    unaff_BL = 0;
  }
  return (bool)unaff_BL;
}


// --- GetGUIElementFadeStarted  @00678728  body=55  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIElementFadeStarted(index: Integer): Boolean */

bool __stdcall GetGUIElementFadeStarted(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850), bVar1)) {
    return (bool)obj[0x248];
  }
  return false;
}


// --- GetGUIElementFocusedByHandle  @0067889c  body=33  c=0/3 ---
//   callees: FUN_0086a1cc, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementFocusedByHandle(aindex: Integer): Boolean */

bool __stdcall GetGUIElementFocusedByHandle(int aindex)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(pDVar2,aindex);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0086a1cc();
  }
  return (bool)uVar1;
}


// --- GetGUIElementFont  @006758dc  body=80  c=0/4 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _System_LStrAsg


/* DWS-native: function GetGUIElementFont(index: Integer): String */

char * __stdcall GetGUIElementFont(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 in_stack_00000008;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,in_stack_00000008);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480), bVar1)) {
    _System_LStrAsg((char **)index,*(char **)(obj + 0x1bc));
    return (char *)index;
  }
  _System_LStrAsg((char **)index,*(char **)PTR_DAT_008fc930);
  return (char *)index;
}


// --- GetGUIElementFontHeight  @006777e0  body=106  c=0/6 ---
//   callees: FUN_005a4734, FUN_005a4e78, FUN_005a566c, GetDMScriptRoot, GetGUIRoot, _System_RoundFloatToInt


/* DWS-native: function GetGUIElementFontHeight(const fontname: String): Integer */

int __stdcall GetGUIElementFontHeight(char *fontname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),fontname);
  if (iVar3 == 0) {
    pDVar1 = GetDMScriptRoot();
    iVar3 = FUN_005a566c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x100),fontname);
    if (iVar3 != 0) {
      FUN_005a4e78(iVar3);
      iVar4 = _System_RoundFloatToInt();
    }
  }
  else {
    iVar4 = *(int *)(*(int *)(iVar3 + 0xc) + 0x48);
  }
  return iVar4;
}


// --- GetGUIElementFontTextFormatRect  @0067cb20  body=161  c=0/8 ---
//   callees: FUN_0053c558, FUN_0053f068, FUN_005a4734, FUN_005a4e78, FUN_005a566c, GetDMScriptRoot, GetGUIRoot, _System_RoundFloatToInt


/* DWS-native: procedure GetGUIElementFontTextFormatRect(const fontname, text: String; var width:
   Integer; var height: Integer) */

void __stdcall GetGUIElementFontTextFormatRect(char *fontname,char *text,int *width,int *height)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  undefined1 *puVar5;
  undefined1 local_c [4];
  undefined1 local_8 [4];
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),fontname);
  if (iVar3 == 0) {
    pDVar1 = GetDMScriptRoot();
    iVar3 = FUN_005a566c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x100),fontname);
    if (iVar3 == 0) {
      *width = 0;
      *height = 0;
    }
    else {
      puVar5 = local_c;
      uVar4 = FUN_005a4e78(iVar3);
      FUN_0053f068(uVar4,text,local_8,puVar5);
      iVar3 = _System_RoundFloatToInt();
      *width = iVar3;
      iVar3 = _System_RoundFloatToInt();
      *height = iVar3;
    }
  }
  else {
    FUN_0053c558(*(undefined4 *)(iVar3 + 0xc),text,width,1,height);
  }
  return;
}


// --- GetGUIElementFontTextRect  @00677638  body=161  c=0/8 ---
//   callees: FUN_0053c558, FUN_0053f068, FUN_005a4734, FUN_005a4e78, FUN_005a566c, GetDMScriptRoot, GetGUIRoot, _System_RoundFloatToInt


/* DWS-native: procedure GetGUIElementFontTextRect(const fontname: String; const text: String; var
   width: Integer; var height: Integer) */

void __stdcall GetGUIElementFontTextRect(char *fontname,char *text,int *width,int *height)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  undefined1 *puVar5;
  undefined1 local_c [4];
  undefined1 local_8 [4];
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),fontname);
  if (iVar3 == 0) {
    pDVar1 = GetDMScriptRoot();
    iVar3 = FUN_005a566c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x100),fontname);
    if (iVar3 == 0) {
      *width = 0;
      *height = 0;
    }
    else {
      puVar5 = local_c;
      uVar4 = FUN_005a4e78(iVar3);
      FUN_0053f068(uVar4,text,local_8,puVar5);
      iVar3 = _System_RoundFloatToInt();
      *width = iVar3;
      iVar3 = _System_RoundFloatToInt();
      *height = iVar3;
    }
  }
  else {
    FUN_0053c558(*(undefined4 *)(iVar3 + 0xc),text,width,0,height);
  }
  return;
}


// --- GetGUIElementFontWideTextFormatRect  @0067cbc4  body=243  c=0/11 ---
//   callees: FUN_00405688, FUN_004a6e54, FUN_0053c558, FUN_0053eedc, FUN_005a4734, FUN_005a4e78, FUN_005a566c, GetDMScriptRoot, ... +3 more


/* DWS-native: procedure GetGUIElementFontWideTextFormatRect(const fontname: String; arg: Integer;
   var width: Integer; var height: Integer) */

void __stdcall GetGUIElementFontWideTextFormatRect(char *fontname,int arg,int *width,int *height)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  int *in_FS_OFFSET;
  undefined4 uVar5;
  int *piStack_2c;
  int iStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  int local_c;
  undefined1 local_8 [4];
  
  puStack_20 = &stack0xfffffffc;
  local_10 = (char *)0x0;
  puStack_24 = &LAB_0067ccb7;
  iStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_28;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),fontname);
  iVar4 = FUN_004a6e54(arg,0,0xff);
  if (iVar3 == 0) {
    pDVar1 = GetDMScriptRoot();
    piStack_2c = (int *)0x67cc55;
    iVar3 = FUN_005a566c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x100),fontname);
    if (iVar3 == 0) {
      *width = 0;
      *height = 0;
    }
    else {
      piStack_2c = &local_c;
      uVar5 = FUN_005a4e78(iVar3);
      FUN_0053eedc(uVar5,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar4 * 4),local_8);
      iVar3 = _System_RoundFloatToInt();
      *width = iVar3;
      iVar3 = _System_RoundFloatToInt();
      *height = iVar3;
    }
  }
  else {
    piStack_2c = height;
    uVar5 = 1;
    FUN_00405688(&local_10,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar4 * 4));
    FUN_0053c558(*(undefined4 *)(iVar3 + 0xc),local_10,width,uVar5);
  }
  *in_FS_OFFSET = (int)piStack_2c;
  puStack_24 = &LAB_0067ccbe;
  iStack_28 = 0x67ccb6;
  _System_LStrClr(&local_10);
  return;
}


// --- GetGUIElementFontWideTextRect  @006776dc  body=243  c=0/11 ---
//   callees: FUN_00405688, FUN_004a6e54, FUN_0053c558, FUN_0053eedc, FUN_005a4734, FUN_005a4e78, FUN_005a566c, GetDMScriptRoot, ... +3 more


/* DWS-native: procedure GetGUIElementFontWideTextRect(const fontname: String; arg: Integer; var
   width: Integer; var height: Integer) */

void __stdcall GetGUIElementFontWideTextRect(char *fontname,int arg,int *width,int *height)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  int *in_FS_OFFSET;
  undefined4 uVar5;
  int *piStack_2c;
  int iStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  int local_c;
  undefined1 local_8 [4];
  
  puStack_20 = &stack0xfffffffc;
  local_10 = (char *)0x0;
  puStack_24 = &LAB_006777cf;
  iStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_28;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),fontname);
  iVar4 = FUN_004a6e54(arg,0,0xff);
  if (iVar3 == 0) {
    pDVar1 = GetDMScriptRoot();
    piStack_2c = (int *)0x67776d;
    iVar3 = FUN_005a566c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x100),fontname);
    if (iVar3 == 0) {
      *width = 0;
      *height = 0;
    }
    else {
      piStack_2c = &local_c;
      uVar5 = FUN_005a4e78(iVar3);
      FUN_0053eedc(uVar5,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar4 * 4),local_8);
      iVar3 = _System_RoundFloatToInt();
      *width = iVar3;
      iVar3 = _System_RoundFloatToInt();
      *height = iVar3;
    }
  }
  else {
    piStack_2c = height;
    uVar5 = 0;
    FUN_00405688(&local_10,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar4 * 4));
    FUN_0053c558(*(undefined4 *)(iVar3 + 0xc),local_10,width,uVar5);
  }
  *in_FS_OFFSET = (int)piStack_2c;
  puStack_24 = &LAB_006777d6;
  iStack_28 = 0x6777ce;
  _System_LStrClr(&local_10);
  return;
}


// --- GetGUIElementHAlign  @0067465c  body=63  c=0/4 ---
//   callees: FUN_00846f04, GetCollectionItemByIndex, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetGUIElementHAlign(index: Integer): String */

char * __stdcall GetGUIElementHAlign(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    _System_LStrAsg((char **)index,*(char **)PTR_DAT_008fc930);
  }
  else {
    index = FUN_00846f04(*(undefined1 *)(iVar2 + 0xb5),index);
  }
  return (char *)index;
}


// --- GetGUIElementHScroll  @006783d0  body=56  c=0/4 ---
//   callees: FUN_005a9d1c, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIElementHScroll(index: Integer): Integer */

int __stdcall GetGUIElementHScroll(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a8e74), bVar1)) {
    iVar3 = FUN_005a9d1c(obj);
    return iVar3;
  }
  return 0;
}


// --- GetGUIElementHeight  @00674f9c  body=34  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementHeight(index: Integer): Integer */

int __stdcall GetGUIElementHeight(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xa4);
  }
  return iVar2;
}


// --- GetGUIElementHint  @00676b5c  body=89  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetGUIElementHint(index: Integer): String */

char * __stdcall GetGUIElementHint(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00676bae;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    _System_LStrAsg((char **)index,*(char **)PTR_DAT_008fc930);
  }
  else {
    _System_LStrAsg((char **)index,*(char **)(iVar2 + 0x17c));
  }
  *in_FS_OFFSET = uStack_1c;
  return (char *)0x0;
}


// --- GetGUIElementHoverEnabled  @00677e64  body=55  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIElementHoverEnabled(index: Integer): Boolean */

bool __stdcall GetGUIElementHoverEnabled(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_0057d538), bVar1)) {
    return (bool)obj[0x2a4];
  }
  return false;
}


// --- GetGUIElementIndexByNameParent  @006743ac  body=42  c=0/3 ---
//   callees: FUN_00869d10, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementIndexByNameParent(const elementname: String; parent: Integer):
   Integer */

int __stdcall GetGUIElementIndexByNameParent(char *elementname,int parent)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,parent);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00869d10(iVar2,elementname);
  }
  return iVar2;
}


// --- GetGUIElementInstanced  @00674ab4  body=34  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementInstanced(index: Integer): Boolean */

bool __stdcall GetGUIElementInstanced(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(pDVar2,index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x100);
  }
  return (bool)uVar1;
}


// --- GetGUIElementLogicHeight  @0067502c  body=34  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementLogicHeight(index: Integer): Integer */

int __stdcall GetGUIElementLogicHeight(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xac);
  }
  return iVar2;
}


// --- GetGUIElementLogicWidth  @00675008  body=34  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementLogicWidth(index: Integer): Integer */

int __stdcall GetGUIElementLogicWidth(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xa8);
  }
  return iVar2;
}


// --- GetGUIElementMaterial  @00677138  body=76  c=0/5 ---
//   callees: FUN_0086c89c, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _System_LStrAsg


/* DWS-native: function GetGUIElementMaterial(index: Integer): String */

char * __stdcall GetGUIElementMaterial(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,in_stack_00000008);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850), bVar1)) {
    pcVar3 = (char *)FUN_0086c89c(obj,index);
    return pcVar3;
  }
  _System_LStrAsg((char **)index,*(char **)PTR_DAT_008fc930);
  return (char *)index;
}


// --- GetGUIElementNameByIndex  @00674400  body=63  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetGUIElementNameByIndex(index: Integer): String */

char * __stdcall GetGUIElementNameByIndex(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    _System_LStrAsg((char **)index,*(char **)PTR_DAT_008fc930);
  }
  else {
    _System_LStrAsg((char **)index,*(char **)(iVar2 + 0x174));
  }
  return (char *)index;
}


// --- GetGUIElementParentByIndex  @006741bc  body=31  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementParentByIndex(aindex: Integer): Integer */

int __stdcall GetGUIElementParentByIndex(int aindex)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,aindex);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x58);
  }
  return iVar2;
}


// --- GetGUIElementPositionX  @00674440  body=34  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementPositionX(index: Integer): Integer */

int __stdcall GetGUIElementPositionX(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xb8);
  }
  return iVar2;
}


// --- GetGUIElementPositionY  @00674464  body=34  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementPositionY(index: Integer): Integer */

int __stdcall GetGUIElementPositionY(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xbc);
  }
  return iVar2;
}


// --- GetGUIElementPressState  @00675880  body=43  c=0/4 ---
//   callees: FUN_007708e8, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIElementPressState(index: Integer): String */

char * __stdcall GetGUIElementPressState(int index)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  undefined *puVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = GetCollectionItemByIndex(pDVar1,in_stack_00000008);
  pDVar1 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
  pcVar4 = (char *)FUN_007708e8(puVar3,uVar2,index);
  return pcVar4;
}


// --- GetGUIElementScale  @0067452c  body=64  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure GetGUIElementScale(index: Integer; var x: Float; var y: Float) */

void __stdcall GetGUIElementScale(int index,float *x,float *y)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 == 0) {
    *x = 1.0;
    *y = 1.0;
  }
  else {
    *x = *(float *)(*(int *)(iVar2 + 0x50) + 0x1c);
    *y = *(float *)(*(int *)(iVar2 + 0x50) + 0x20);
  }
  return;
}


// --- GetGUIElementScaleX  @0067456c  body=47  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementScaleX(index: Integer): Float */

float __stdcall GetGUIElementScaleX(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x50) + 0x1c);
  }
  return fVar3;
}


// --- GetGUIElementScaleY  @0067459c  body=47  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementScaleY(index: Integer): Float */

float __stdcall GetGUIElementScaleY(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x50) + 0x20);
  }
  return fVar3;
}


// --- GetGUIElementScrollButtonIndex  @0067856c  body=138  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIElementScrollButtonIndex(wndindex: Integer; buttonid: Integer):
   Integer */

int __stdcall GetGUIElementScrollButtonIndex(int wndindex,int buttonid)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,wndindex);
  if ((obj == (undefined *)0x0) ||
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a8e74), !bVar1)) {
    if ((obj == (undefined *)0x0) ||
       (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a7d0c), !bVar1)) {
      iVar3 = 0;
    }
    else if (buttonid == 0) {
      iVar3 = *(int *)(obj + 0x270);
    }
    else if (buttonid == 1) {
      iVar3 = *(int *)(obj + 0x268);
    }
    else if (buttonid == 2) {
      iVar3 = *(int *)(obj + 0x26c);
    }
    else {
      iVar3 = 0;
    }
  }
  else {
    switch(buttonid) {
    case 0:
      iVar3 = FUN_005a9d1c(obj);
      iVar3 = *(int *)(iVar3 + 0x270);
      break;
    case 1:
      iVar3 = FUN_005a9d1c(obj);
      iVar3 = *(int *)(iVar3 + 0x268);
      break;
    case 2:
      iVar3 = FUN_005a9d1c(obj);
      iVar3 = *(int *)(iVar3 + 0x26c);
      break;
    case 3:
      iVar3 = func_0x005a9d8c(obj);
      iVar3 = *(int *)(iVar3 + 0x270);
      break;
    case 4:
      iVar3 = func_0x005a9d8c(obj);
      iVar3 = *(int *)(iVar3 + 0x268);
      break;
    case 5:
      iVar3 = func_0x005a9d8c(obj);
      iVar3 = *(int *)(iVar3 + 0x26c);
      break;
    default:
      iVar3 = 0;
    }
  }
  return iVar3;
}


// --- GetGUIElementStateHoverMaterial  @0067721c  body=80  c=0/4 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _System_LStrAsg


/* DWS-native: function GetGUIElementStateHoverMaterial(index: Integer): String */

char * __stdcall GetGUIElementStateHoverMaterial(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 in_stack_00000008;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,in_stack_00000008);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a6d00), bVar1)) {
    _System_LStrAsg((char **)index,*(char **)(obj + 0x26c));
    return (char *)index;
  }
  _System_LStrAsg((char **)index,*(char **)PTR_DAT_008fc930);
  return (char *)index;
}


// --- GetGUIElementStateNormalMaterial  @006771cc  body=80  c=0/4 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _System_LStrAsg


/* DWS-native: function GetGUIElementStateNormalMaterial(index: Integer): String */

char * __stdcall GetGUIElementStateNormalMaterial(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 in_stack_00000008;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,in_stack_00000008);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a6d00), bVar1)) {
    _System_LStrAsg((char **)index,*(char **)(obj + 0x268));
    return (char *)index;
  }
  _System_LStrAsg((char **)index,*(char **)PTR_DAT_008fc930);
  return (char *)index;
}


// --- GetGUIElementStringTag  @00676b1c  body=63  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetGUIElementStringTag(index: Integer): String */

char * __stdcall GetGUIElementStringTag(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    _System_LStrAsg((char **)index,*(char **)PTR_DAT_008fc930);
  }
  else {
    _System_LStrAsg((char **)index,*(char **)(iVar2 + 0xfc));
  }
  return (char *)index;
}


// --- GetGUIElementTag  @00676ad0  body=31  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementTag(index: Integer): Integer */

int __stdcall GetGUIElementTag(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xc);
  }
  return iVar2;
}


// --- GetGUIElementText  @00675a18  body=67  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetGUIElementText(index: Integer): String */

char * __stdcall GetGUIElementText(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,in_stack_00000008);
  if ((iVar2 == 0) || (iVar2 == 0)) {
    _System_LStrAsg((char **)index,*(char **)PTR_DAT_008fc930);
  }
  else {
    _System_LStrAsg((char **)index,*(char **)(iVar2 + 0x1c0));
  }
  return (char *)index;
}


// --- GetGUIElementTextAlign  @0067478c  body=210  c=0/7 ---
//   callees: FUN_00846ecc, FUN_00846f04, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _System_LStrArrayClr, _System_LStrAsg


/* DWS-native: procedure GetGUIElementTextAlign(index: Integer; var halign: String; var valign:
   String; var xoffset: Integer; var yoffset: Integer) */

void __stdcall
GetGUIElementTextAlign(int index,char **halign,char **valign,int *xoffset,int *yoffset)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined3 extraout_var;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_c;
  char *local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  local_c = (char *)0x0;
  puStack_20 = &LAB_0067485e;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      FUN_00846f04(CONCAT31(extraout_var,obj[0x189]),&local_8);
      _System_LStrAsg(halign,local_8);
      FUN_00846ecc(obj[0x188],&local_c);
      _System_LStrAsg(valign,local_c);
      *xoffset = *(int *)(obj + 0x18c);
      *yoffset = *(int *)(obj + 400);
      goto LAB_00674843;
    }
  }
  _System_LStrAsg(halign,*(char **)PTR_DAT_008fc930);
  _System_LStrAsg(valign,*(char **)PTR_DAT_008fc930);
  *xoffset = 0;
  *yoffset = 0;
LAB_00674843:
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_00674865;
  puStack_20 = (undefined1 *)0x67485d;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- GetGUIElementTextFormatted  @0067d1e8  body=55  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIElementTextFormatted(index: Integer): Boolean */

bool __stdcall GetGUIElementTextFormatted(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480), bVar1)) {
    return (bool)obj[0x1c9];
  }
  return false;
}


// --- GetGUIElementTextRect  @00675b00  body=68  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementTextRect(index: Integer; const text: String; var width:
   Integer; var height: Integer): Boolean */

bool __stdcall GetGUIElementTextRect(int index,char *text,int *width,int *height)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  int *piVar3;
  
  pDVar2 = GetDMScriptRoot();
  piVar3 = (int *)GetCollectionItemByIndex(pDVar2,index);
  if ((piVar3 == (int *)0x0) || (piVar3 == (int *)0x0)) {
    *width = 0;
    *height = 0;
    bVar1 = false;
  }
  else {
    (**(code **)(*piVar3 + 0x150))(piVar3,text,width,height);
    bVar1 = true;
  }
  return bVar1;
}


// --- GetGUIElementTileScales  @0067532c  body=69  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GetGUIElementTileScales(index: Integer; var x: Float; var y: Float) */

void __stdcall GetGUIElementTileScales(int index,float *x,float *y)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      *x = *(float *)(obj + 0x254);
      *y = *(float *)(obj + 600);
    }
  }
  return;
}


// --- GetGUIElementTopIndexByName  @006743d8  body=40  c=0/3 ---
//   callees: FUN_00869d10, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIElementTopIndexByName(const elementname: String): Integer */

int __stdcall GetGUIElementTopIndexByName(char *elementname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_00869d10(*(undefined4 *)(puVar2 + 0x2b0),elementname);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  return iVar3;
}


// --- GetGUIElementUnderMouse  @00678828  body=19  c=0/3 ---
//   callees: FUN_0076fe78, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIElementUnderMouse:Integer */

int __stdcall GetGUIElementUnderMouse(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  iVar2 = FUN_0076fe78();
  return iVar2;
}


// --- GetGUIElementUseUserColor  @00675d24  body=55  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIElementUseUserColor(const index: Integer): Boolean */

bool __stdcall GetGUIElementUseUserColor(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850), bVar1)) {
    return (bool)obj[0xe0];
  }
  return false;
}


// --- GetGUIElementUserBlend  @00675cb8  body=51  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementUserBlend(index: Integer): Float */

float __stdcall GetGUIElementUserBlend(int index)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  fVar2 = (float)GetCollectionItemByIndex(pDVar1,index);
  if ((fVar2 != 0.0) && (fVar2 != 0.0)) {
    fVar2 = *(float *)((int)fVar2 + 0xdc);
  }
  return fVar2;
}


// --- GetGUIElementUserColor  @00675db4  body=91  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GetGUIElementUserColor(const index: Integer; var r, g, b, a: Float) */

void __stdcall GetGUIElementUserColor(int index,float *r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      *r = *(float *)(obj + 0xe4);
      *(undefined4 *)g = *(undefined4 *)(obj + 0xe8);
      *(undefined4 *)b = *(undefined4 *)(obj + 0xec);
      *(undefined4 *)a = *(undefined4 *)(obj + 0xf0);
    }
  }
  return;
}


// --- GetGUIElementVAlign  @0067461c  body=63  c=0/4 ---
//   callees: FUN_00846ecc, GetCollectionItemByIndex, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetGUIElementVAlign(index: Integer): String */

char * __stdcall GetGUIElementVAlign(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    _System_LStrAsg((char **)index,*(char **)PTR_DAT_008fc930);
  }
  else {
    index = FUN_00846ecc(*(undefined1 *)(iVar2 + 0xb4),index);
  }
  return (char *)index;
}


// --- GetGUIElementVScroll  @00678398  body=56  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIElementVScroll(index: Integer): Integer */

int __stdcall GetGUIElementVScroll(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a8e74), bVar1)) {
    iVar3 = func_0x005a9d8c(obj);
    return iVar3;
  }
  return 0;
}


// --- GetGUIElementVisible  @00674a74  body=31  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementVisible(index: Integer): Boolean */

bool __stdcall GetGUIElementVisible(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(pDVar2,index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 100);
  }
  return (bool)uVar1;
}


// --- GetGUIElementWideText  @00675aa0  body=95  c=0/5 ---
//   callees: FUN_00405b84, FUN_00405cf8, FUN_004a6e54, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure GetGUIElementWideText(index: Integer; atowidearg: Integer) */

void __stdcall GetGUIElementWideText(int index,int atowidearg)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  iVar1 = FUN_004a6e54(atowidearg,0,0xff);
  pDVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(pDVar2,index);
  if ((iVar3 == 0) || (iVar3 == 0)) {
    FUN_00405cf8(PTR_DAT_008fc6d8 + iVar1 * 4,*(undefined4 *)PTR_DAT_008fc930);
  }
  else {
    FUN_00405b84(PTR_DAT_008fc6d8 + iVar1 * 4,*(undefined4 *)(iVar3 + 0x1c4));
  }
  return;
}


// --- GetGUIElementWideTextRect  @00675b44  body=142  c=0/5 ---
//   callees: FUN_00405688, FUN_004a6e54, GetCollectionItemByIndex, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetGUIElementWideTextRect(index: Integer; arg: Integer; var width: Integer;
   var height: Integer): Boolean */

bool __stdcall GetGUIElementWideTextRect(int index,int arg,int *width,int *height)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  int iVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_1c = &LAB_00675bd2;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetCollectionItemByIndex(pDVar1,index);
  iVar3 = FUN_004a6e54(arg,0,0xff);
  if ((piVar2 == (int *)0x0) || (piVar2 == (int *)0x0)) {
    *width = 0;
    *height = 0;
  }
  else {
    FUN_00405688(&local_8,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar3 * 4));
    (**(code **)(*piVar2 + 0x150))(piVar2,local_8,width,height);
  }
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00675bd9;
  puStack_1c = (undefined1 *)0x675bd1;
  pcVar4 = _System_LStrClr(&local_8);
  return SUB41(pcVar4,0);
}


// --- GetGUIElementWidth  @00674f78  body=34  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementWidth(index: Integer): Integer */

int __stdcall GetGUIElementWidth(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xa0);
  }
  return iVar2;
}


// --- GetGUIElementZOrder  @00678544  body=39  c=0/3 ---
//   callees: FUN_004cb730, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: function GetGUIElementZOrder(index: Integer): Integer */

int __stdcall GetGUIElementZOrder(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x58) == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_004cb730();
  }
  return iVar2;
}


// --- SetGUIElementAbsScaled  @00674b20  body=33  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementAbsScaled(index: Integer; absscaled: Boolean) */

void __stdcall SetGUIElementAbsScaled(int index,bool absscaled)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x101) = absscaled;
  }
  return;
}


// --- SetGUIElementAlign  @006746f4  body=56  c=0/4 ---
//   callees: FUN_00846eec, FUN_00846f24, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementAlign(index: Integer; const halign: String; const valign:
   String) */

void __stdcall SetGUIElementAlign(int index,char *halign,char *valign)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(pDVar2,index);
  if (iVar3 != 0) {
    uVar1 = FUN_00846f24(halign);
    *(undefined1 *)(iVar3 + 0xb5) = uVar1;
    uVar1 = FUN_00846eec(valign);
    *(undefined1 *)(iVar3 + 0xb4) = uVar1;
  }
  return;
}


// --- SetGUIElementAllPositionRect  @006751d0  body=96  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementAllPositionRect(index: Integer; x: Integer; y: Integer; width:
   Integer; height: Integer) */

void __stdcall SetGUIElementAllPositionRect(int index,int x,int y,int width,int height)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetCollectionItemByIndex(pDVar1,index);
  if (piVar2 != (int *)0x0) {
    piVar2[0x2e] = x;
    piVar2[0x2f] = y;
    (**(code **)(*piVar2 + 0xb0))(piVar2,width);
    (**(code **)(*piVar2 + 0xb4))(piVar2,height);
    piVar2[0x28] = piVar2[0x2a];
    piVar2[0x29] = piVar2[0x2b];
  }
  return;
}


// --- SetGUIElementAllRect  @006750fc  body=78  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementAllRect(index: Integer; width: Integer; height: Integer) */

void __stdcall SetGUIElementAllRect(int index,int width,int height)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetCollectionItemByIndex(pDVar1,index);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0xb0))(piVar2,width);
    (**(code **)(*piVar2 + 0xb4))(piVar2,height);
    piVar2[0x28] = piVar2[0x2a];
    piVar2[0x29] = piVar2[0x2b];
  }
  return;
}


// --- SetGUIElementAllowScroll  @00678408  body=37  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementAllowScroll(index: Integer; allow: Boolean) */

void __stdcall SetGUIElementAllowScroll(int index,bool allow)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if ((iVar2 != 0) && (iVar2 != 0)) {
    *(bool *)(iVar2 + 0xc5) = allow;
  }
  return;
}


// --- SetGUIElementBackgroundCornerOffset  @00678a28  body=54  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementBackgroundCornerOffset(aindex: Integer; offset: Integer) */

void __stdcall SetGUIElementBackgroundCornerOffset(int aindex,int offset)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f6e70);
    if (bVar1) {
      *(int *)(obj + 0x1b0) = offset;
    }
  }
  return;
}


// --- SetGUIElementBackgroundMaterial  @00678914  body=181  c=0/12 ---
//   callees: FUN_005f7ce8, FUN_005f7cf4, FUN_005f7d00, FUN_005f7d0c, FUN_005f7d18, FUN_005f7d24, FUN_005f7d30, FUN_005f7d3c, ... +4 more


/* DWS-native: procedure SetGUIElementBackgroundMaterial(aindex: Integer; side: Integer; const
   matname: String) */

void __stdcall SetGUIElementBackgroundMaterial(int aindex,int side,char *matname)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f6e70), bVar1)) {
    switch(side) {
    case 0:
      FUN_005f7d3c(obj,matname);
      break;
    case 1:
      FUN_005f7d00(obj,matname);
      break;
    case 2:
      FUN_005f7d48(obj,matname);
      break;
    case 3:
      FUN_005f7d24(obj,matname);
      break;
    case 4:
      FUN_005f7ce8(obj,matname);
      break;
    case -4:
      FUN_005f7cf4(obj,matname);
      break;
    case -3:
      FUN_005f7d18(obj,matname);
      break;
    case -2:
      FUN_005f7d30(obj,matname);
      break;
    case -1:
      FUN_005f7d0c(obj,matname);
    }
  }
  return;
}


// --- SetGUIElementBackgroundSideOffset  @006789f0  body=54  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementBackgroundSideOffset(aindex: Integer; offset: Integer) */

void __stdcall SetGUIElementBackgroundSideOffset(int aindex,int offset)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f6e70);
    if (bVar1) {
      *(int *)(obj + 0x1ac) = offset;
    }
  }
  return;
}


// --- SetGUIElementBackgroundTextureOffset  @00678a60  body=122  c=0/4 ---
//   callees: FUN_004a2130, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementBackgroundTextureOffset(aindex: Integer; left, right, top,
   bottom, tilex, tiley: Float) */

void __stdcall
SetGUIElementBackgroundTextureOffset
          (int aindex,float left,float right,float top,float bottom,float tilex,float tiley)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 local_c;
  undefined4 local_8;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f6e70);
    if (bVar1) {
      *(float *)(obj + 0x1b4) = left;
      *(float *)(obj + 0x1b8) = right;
      *(float *)(obj + 0x1bc) = top;
      *(float *)(obj + 0x1c0) = bottom;
      FUN_004a2130(&local_c);
      *(undefined4 *)(obj + 0x1c4) = local_c;
      *(undefined4 *)(obj + 0x1c8) = local_8;
    }
  }
  return;
}


// --- SetGUIElementBlink  @00674b44  body=48  c=0/4 ---
//   callees: FUN_008690c8, FUN_0086911c, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementBlink(index: Integer; interval: Float; count: Integer) */

void __stdcall SetGUIElementBlink(int index,float interval,int count)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    FUN_008690c8(iVar2);
    FUN_0086911c(iVar2,count);
  }
  return;
}


// --- SetGUIElementBlinkColor  @00675c3c  body=87  c=0/4 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _Vector_Init4Reversed


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementBlinkColor(index: Integer; r: Float; g: Float; b: Float; a:
   Float) */

void __stdcall SetGUIElementBlinkColor(int index,float r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar4 = 0;
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      _Vector_Init4Reversed(&stack0xffffffec);
      puVar3 = (undefined4 *)(obj + (uint)bVar4 * -8 + 0x1b0);
      *(undefined4 *)(obj + 0x1ac) = local_14;
      *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
      puVar3[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
      (puVar3 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) +
            ((uint)bVar4 * -2 + 1) * 4);
    }
  }
  return;
}


// --- SetGUIElementBlinkMode  @00674b98  body=32  c=0/3 ---
//   callees: FUN_00868768, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementBlinkMode(index: Integer; mode: Integer) */

void __stdcall SetGUIElementBlinkMode(int index,int mode)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    FUN_00868768(iVar2,mode & 0xff);
  }
  return;
}


// --- SetGUIElementButtonStyle  @00677e9c  body=59  c=0/4 ---
//   callees: FUN_0057d950, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementButtonStyle(index: Integer; const astyle: String) */

void __stdcall SetGUIElementButtonStyle(int index,char *astyle)

{
  bool bVar1;
  undefined1 uVar2;
  DMScriptRoot *pDVar3;
  undefined *obj;
  
  pDVar3 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar3,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_0057d538);
    if (bVar1) {
      uVar2 = FUN_0057d950(astyle);
      obj[0x2a5] = uVar2;
    }
  }
  return;
}


// --- SetGUIElementChecked  @00677f28  body=54  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementChecked(index: Integer; const avalue: Boolean) */

void __stdcall SetGUIElementChecked(int index,bool avalue)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_0057d538);
    if (bVar1) {
      obj[0x2a6] = avalue;
    }
  }
  return;
}


// --- SetGUIElementColor  @00675be4  body=87  c=0/4 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _Vector_Init4Reversed


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementColor(index: Integer; r: Float; g: Float; b: Float; a: Float)
    */

void __stdcall SetGUIElementColor(int index,float r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar4 = 0;
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      _Vector_Init4Reversed(&stack0xffffffec);
      puVar3 = (undefined4 *)(obj + (uint)bVar4 * -8 + 0x1a0);
      *(undefined4 *)(obj + 0x19c) = local_14;
      *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
      puVar3[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
      (puVar3 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) +
            ((uint)bVar4 * -2 + 1) * 4);
    }
  }
  return;
}


// --- SetGUIElementColorAttention  @0067ce84  body=87  c=0/4 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _Vector_Init4Reversed


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementColorAttention(index: Integer; r, g, b, a: Float) */

void __stdcall SetGUIElementColorAttention(int index,float r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar4 = 0;
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      _Vector_Init4Reversed(&stack0xffffffec);
      puVar3 = (undefined4 *)(obj + (uint)bVar4 * -8 + 0x1d0);
      *(undefined4 *)(obj + 0x1cc) = local_14;
      *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
      puVar3[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
      (puVar3 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) +
            ((uint)bVar4 * -2 + 1) * 4);
    }
  }
  return;
}


// --- SetGUIElementColorExtraInfo  @0067cf34  body=87  c=0/4 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _Vector_Init4Reversed


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementColorExtraInfo(index: Integer; r, g, b, a: Float) */

void __stdcall SetGUIElementColorExtraInfo(int index,float r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar4 = 0;
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      _Vector_Init4Reversed(&stack0xffffffec);
      puVar3 = (undefined4 *)(obj + (uint)bVar4 * -8 + 0x1f0);
      *(undefined4 *)(obj + 0x1ec) = local_14;
      *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
      puVar3[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
      (puVar3 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) +
            ((uint)bVar4 * -2 + 1) * 4);
    }
  }
  return;
}


// --- SetGUIElementColorInfo  @0067cedc  body=87  c=0/4 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _Vector_Init4Reversed


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementColorInfo(index: Integer; r, g, b, a: Float) */

void __stdcall SetGUIElementColorInfo(int index,float r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar4 = 0;
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      _Vector_Init4Reversed(&stack0xffffffec);
      puVar3 = (undefined4 *)(obj + (uint)bVar4 * -8 + 0x1e0);
      *(undefined4 *)(obj + 0x1dc) = local_14;
      *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
      puVar3[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
      (puVar3 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) +
            ((uint)bVar4 * -2 + 1) * 4);
    }
  }
  return;
}


// --- SetGUIElementColorWarning  @0067cf8c  body=87  c=0/4 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _Vector_Init4Reversed


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementColorWarning(index: Integer; r, g, b, a: Float) */

void __stdcall SetGUIElementColorWarning(int index,float r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar4 = 0;
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      _Vector_Init4Reversed(&stack0xffffffec);
      puVar3 = (undefined4 *)(obj + (uint)bVar4 * -8 + 0x200);
      *(undefined4 *)(obj + 0x1fc) = local_14;
      *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
      puVar3[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
      (puVar3 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) +
            ((uint)bVar4 * -2 + 1) * 4);
    }
  }
  return;
}


// --- SetGUIElementCurrentProperty  @00677c34  body=154  c=0/5 ---
//   callees: FUN_0057efc4, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _System_LStrEqu


/* DWS-native: procedure SetGUIElementCurrentProperty(index: Integer; const sprop: String) */

void __stdcall SetGUIElementCurrentProperty(int index,char *sprop)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_0057d538);
    if (bVar1) {
      bVar1 = _System_LStrEqu(sprop,"DownProperty");
      if (bVar1) {
        FUN_0057efc4(obj,*(undefined4 *)(obj + 0x268));
      }
      else {
        bVar1 = _System_LStrEqu(sprop,"CheckOnProperty");
        if (bVar1) {
          FUN_0057efc4(obj,*(undefined4 *)(obj + 0x26c));
        }
        else {
          bVar1 = _System_LStrEqu(sprop,"UpProperty");
          if (bVar1) {
            FUN_0057efc4(obj,*(undefined4 *)(obj + 0x270));
          }
          else {
            FUN_0057efc4(obj,*(undefined4 *)(obj + 0x274));
          }
        }
      }
    }
  }
  return;
}


// --- SetGUIElementCursorByIndex  @00675544  body=33  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementCursorByIndex(index: Integer; cursor: Integer) */

void __stdcall SetGUIElementCursorByIndex(int index,int cursor)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xb0) = cursor;
  }
  return;
}


// --- SetGUIElementCursorByName  @006754e0  body=98  c=0/4 ---
//   callees: FUN_005a6908, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementCursorByName(index: Integer; const cursor: String) */

void __stdcall SetGUIElementCursorByName(int index,char *cursor)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  int iVar3;
  undefined4 uVar4;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005a6908(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0xf0),cursor);
    if (iVar3 == 0) {
      uVar4 = 0;
    }
    else {
      uVar4 = *(undefined4 *)(iVar3 + 0xc);
    }
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_0057d538);
    if (bVar1) {
      *(undefined4 *)(*(int *)(obj + 0x27c) + 0x1c) = uVar4;
    }
    *(undefined4 *)(obj + 0xb0) = uVar4;
  }
  return;
}


// --- SetGUIElementEditChar  @0067665c  body=112  c=0/6 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IntfCopy, _System_IsClass, _System_LStrClr, _System_LStrLen


/* DWS-native: procedure SetGUIElementEditChar(index: Integer; const editchar: String) */

void __stdcall SetGUIElementEditChar(int index,char *editchar)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_006766cc;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a6d00);
    if (bVar1) {
      _System_IntfCopy(&local_8,editchar);
      iVar3 = _System_LStrLen(local_8);
      if (0 < iVar3) {
        obj[0x27c] = *local_8;
      }
    }
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006766d3;
  puStack_14 = (undefined1 *)0x6766cb;
  _System_LStrClr(&local_8);
  return;
}


// --- SetGUIElementEditFilter  @006766dc  body=59  c=0/4 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _System_LStrAsg


/* DWS-native: procedure SetGUIElementEditFilter(index: Integer; const editchar: String) */

void __stdcall SetGUIElementEditFilter(int index,char *editchar)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a6d00);
    if (bVar1) {
      _System_LStrAsg((char **)(obj + 0x284),editchar);
    }
  }
  return;
}


// --- SetGUIElementEditMultiLineMode  @00676718  body=54  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementEditMultiLineMode(index: Integer; amode: Boolean) */

void __stdcall SetGUIElementEditMultiLineMode(int index,bool amode)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a6d00);
    if (bVar1) {
      obj[0x28c] = amode;
    }
  }
  return;
}


// --- SetGUIElementEnabled  @006775ac  body=69  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementEnabled(index: Integer; value: Boolean) */

void __stdcall SetGUIElementEnabled(int index,bool value)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  int *obj;
  
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager != (TGameSubManager *)0x0) {
    pDVar2 = GetDMScriptRoot();
    obj = (int *)GetCollectionItemByIndex(pDVar2,index);
    if (obj != (int *)0x0) {
      bVar1 = _System_IsClass((undefined *)obj,(undefined *)&PTR_FUN_0057d538);
      if (bVar1) {
        (**(code **)(*obj + 0x170))(obj,value);
      }
    }
  }
  return;
}


// --- SetGUIElementFadeAutoDestroy  @00676030  body=54  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementFadeAutoDestroy(index: Integer; enabled: Boolean) */

void __stdcall SetGUIElementFadeAutoDestroy(int index,bool enabled)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      obj[0x21c] = enabled;
    }
  }
  return;
}


// --- SetGUIElementFadeCount  @00675f94  body=54  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementFadeCount(index: Integer; acount: Integer) */

void __stdcall SetGUIElementFadeCount(int index,int acount)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      *(int *)(obj + 0x224) = acount;
    }
  }
  return;
}


// --- SetGUIElementFadeInEnabled  @00675e80  body=96  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementFadeInEnabled(index: Integer; enabled: Boolean) */

void __stdcall SetGUIElementFadeInEnabled(int index,bool enabled)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      if (enabled) {
        obj[0x214] = obj[0x214] | 1;
      }
      else {
        obj[0x214] = obj[0x214] & 0xfe;
      }
    }
  }
  return;
}


// --- SetGUIElementFadeOutEnabled  @00675ee4  body=96  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementFadeOutEnabled(index: Integer; enabled: Boolean) */

void __stdcall SetGUIElementFadeOutEnabled(int index,bool enabled)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      if (enabled) {
        obj[0x214] = obj[0x214] | 2;
      }
      else {
        obj[0x214] = obj[0x214] & 0xfd;
      }
    }
  }
  return;
}


// --- SetGUIElementFadeRecursiveEnabled  @00675f48  body=73  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementFadeRecursiveEnabled(index: Integer; enabled: Boolean) */

void __stdcall SetGUIElementFadeRecursiveEnabled(int index,bool enabled)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      if (enabled) {
        *(undefined4 *)(obj + 0x224) = 0xffffffff;
      }
      else {
        *(undefined4 *)(obj + 0x224) = 1;
      }
    }
  }
  return;
}


// --- SetGUIElementFadeStart  @00676068  body=55  c=0/4 ---
//   callees: FUN_0086d31c, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementFadeStart(index: Integer; enabled: Boolean) */

void __stdcall SetGUIElementFadeStart(int index,bool enabled)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      FUN_0086d31c(obj,enabled);
    }
  }
  return;
}


// --- SetGUIElementFadingTimes  @00675e10  body=105  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementFadingTimes(index: Integer; fadetime: Float; freezetime:
   Float) */

void __stdcall SetGUIElementFadingTimes(int index,float fadetime,float freezetime)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      if (0.0 <= fadetime) {
        *(float *)(obj + 0x218) = fadetime;
      }
      if (0.0 <= freezetime) {
        *(float *)(obj + 0x220) = freezetime;
      }
    }
  }
  return;
}


// --- SetGUIElementFocusedHandle  @0067885c  body=54  c=0/4 ---
//   callees: FUN_00867f24, FUN_0086a1d8, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementFocusedHandle(aindex: Integer) */

void __stdcall SetGUIElementFocusedHandle(int aindex)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,aindex);
  if (iVar2 == 0) {
    iVar2 = FUN_00867f24();
    if (iVar2 != 0) {
      uVar3 = FUN_00867f24();
      FUN_0086a1d8(uVar3,0);
    }
  }
  else {
    FUN_0086a1d8(iVar2,1);
  }
  return;
}


// --- SetGUIElementFont  @0067592c  body=193  c=0/8 ---
//   callees: FUN_005a4734, FUN_005a4e78, FUN_005a566c, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot, _System_IsClass, _System_LStrAsg


/* DWS-native: procedure SetGUIElementFont(index: Integer; const font: String) */

void __stdcall SetGUIElementFont(int index,char *font)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  int *obj;
  undefined *puVar3;
  int iVar4;
  undefined4 uVar5;
  
  pDVar2 = GetDMScriptRoot();
  obj = (int *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (int *)0x0) {
    bVar1 = _System_IsClass((undefined *)obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      pDVar2 = GetDMScriptRoot();
      puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
      iVar4 = FUN_005a4734(*(undefined4 *)(puVar3 + 0x26c),font);
      if (iVar4 == 0) {
        (**(code **)(*obj + 0x138))(obj,0);
        pDVar2 = GetDMScriptRoot();
        iVar4 = FUN_005a566c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x100),font);
        if (iVar4 == 0) {
          (**(code **)(*obj + 0x13c))(obj,0);
        }
        else {
          uVar5 = FUN_005a4e78(iVar4);
          (**(code **)(*obj + 0x13c))(obj,uVar5);
        }
      }
      else {
        (**(code **)(*obj + 0x138))(obj,*(undefined4 *)(iVar4 + 0xc));
      }
      _System_LStrAsg((char **)(obj + 0x6f),font);
    }
  }
  return;
}


// --- SetGUIElementFontHeight  @0067784c  body=105  c=0/6 ---
//   callees: FUN_00540464, FUN_005a4734, FUN_005a4e78, FUN_005a566c, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIElementFontHeight(const fontname: String; const val: Integer) */

void __stdcall SetGUIElementFontHeight(char *fontname,int val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  iVar3 = FUN_005a4734(*(undefined4 *)(puVar2 + 0x26c),fontname);
  if (iVar3 == 0) {
    pDVar1 = GetDMScriptRoot();
    iVar3 = FUN_005a566c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x100),fontname);
    if (iVar3 != 0) {
      FUN_005a4e78(iVar3);
      FUN_00540464();
    }
  }
  else {
    *(int *)(*(int *)(iVar3 + 0xc) + 0x48) = val;
  }
  return;
}


// --- SetGUIElementFreezeEnabled  @00675fcc  body=96  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementFreezeEnabled(index: Integer; enabled: Boolean) */

void __stdcall SetGUIElementFreezeEnabled(int index,bool enabled)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      if (enabled) {
        obj[0x214] = obj[0x214] | 4;
      }
      else {
        obj[0x214] = obj[0x214] & 0xfb;
      }
    }
  }
  return;
}


// --- SetGUIElementHAlign  @006746c8  body=42  c=0/3 ---
//   callees: FUN_00846f24, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementHAlign(index: Integer; const halign: String) */

void __stdcall SetGUIElementHAlign(int index,char *halign)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(pDVar2,index);
  if (iVar3 != 0) {
    uVar1 = FUN_00846f24(halign);
    *(undefined1 *)(iVar3 + 0xb5) = uVar1;
  }
  return;
}


// --- SetGUIElementHeight  @00674fe4  body=33  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementHeight(index: Integer; height: Integer) */

void __stdcall SetGUIElementHeight(int index,int height)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xa4) = height;
  }
  return;
}


// --- SetGUIElementHint  @00676bc0  body=42  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIElementHint(index: Integer; const hint: String) */

void __stdcall SetGUIElementHint(int index,char *hint)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x17c),hint);
  }
  return;
}


// --- SetGUIElementHoverEnabled  @00677bfc  body=54  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementHoverEnabled(index: Integer; value: Boolean) */

void __stdcall SetGUIElementHoverEnabled(int index,bool value)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_0057d538);
    if (bVar1) {
      obj[0x2a4] = value;
    }
  }
  return;
}


// --- SetGUIElementInstanced  @00674ad8  body=33  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementInstanced(index: Integer; instanced: Boolean) */

void __stdcall SetGUIElementInstanced(int index,bool instanced)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x100) = instanced;
  }
  return;
}


// --- SetGUIElementLogicHeight  @00675074  body=35  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementLogicHeight(index: Integer; height: Integer) */

void __stdcall SetGUIElementLogicHeight(int index,int height)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetCollectionItemByIndex(pDVar1,index);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0xb4))(piVar2,height);
  }
  return;
}


// --- SetGUIElementLogicPositionRect  @00675188  body=72  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementLogicPositionRect(index: Integer; x: Integer; y: Integer;
   width: Integer; height: Integer) */

void __stdcall SetGUIElementLogicPositionRect(int index,int x,int y,int width,int height)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetCollectionItemByIndex(pDVar1,index);
  if (piVar2 != (int *)0x0) {
    piVar2[0x2e] = x;
    piVar2[0x2f] = y;
    (**(code **)(*piVar2 + 0xb0))(piVar2,width);
    (**(code **)(*piVar2 + 0xb4))(piVar2,height);
  }
  return;
}


// --- SetGUIElementLogicRect  @006750c4  body=54  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementLogicRect(index: Integer; width: Integer; height: Integer) */

void __stdcall SetGUIElementLogicRect(int index,int width,int height)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetCollectionItemByIndex(pDVar1,index);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0xb0))(piVar2,width);
    (**(code **)(*piVar2 + 0xb4))(piVar2,height);
  }
  return;
}


// --- SetGUIElementLogicWidth  @00675050  body=35  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementLogicWidth(index: Integer; width: Integer) */

void __stdcall SetGUIElementLogicWidth(int index,int width)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetCollectionItemByIndex(pDVar1,index);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0xb0))(piVar2,width);
  }
  return;
}


// --- SetGUIElementMaterial  @006770fc  body=58  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementMaterial(index: Integer; const material: String) */

void __stdcall SetGUIElementMaterial(int index,char *material)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  int *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (int *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (int *)0x0) {
    bVar1 = _System_IsClass((undefined *)obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      (**(code **)(*obj + 0x158))(obj,material);
    }
  }
  return;
}


// --- SetGUIElementMaterialOffset  @0067726c  body=65  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementMaterialOffset(index: Integer; offsx, offsy: Integer) */

void __stdcall SetGUIElementMaterialOffset(int index,int offsx,int offsy)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      *(int *)(obj + 0x25c) = offsx;
      *(int *)(obj + 0x260) = offsy;
    }
  }
  return;
}


// --- SetGUIElementMaxTextLength  @00676788  body=55  c=0/4 ---
//   callees: FUN_005a7acc, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementMaxTextLength(index: Integer; maxlen: Integer) */

void __stdcall SetGUIElementMaxTextLength(int index,int maxlen)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a6d00);
    if (bVar1) {
      FUN_005a7acc(obj,maxlen);
    }
  }
  return;
}


// --- SetGUIElementName  @006784c8  body=42  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIElementName(index: Integer; const name: String) */

void __stdcall SetGUIElementName(int index,char *name)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x174),name);
  }
  return;
}


// --- SetGUIElementPosition  @006744d0  body=42  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementPosition(index: Integer; x: Integer; y: Integer) */

void __stdcall SetGUIElementPosition(int index,int x,int y)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xb8) = x;
    *(int *)(iVar2 + 0xbc) = y;
  }
  return;
}


// --- SetGUIElementPositionRect  @0067514c  body=60  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementPositionRect(index: Integer; x: Integer; y: Integer; width:
   Integer; height: Integer) */

void __stdcall SetGUIElementPositionRect(int index,int x,int y,int width,int height)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xb8) = x;
    *(int *)(iVar2 + 0xbc) = y;
    *(int *)(iVar2 + 0xa0) = width;
    *(int *)(iVar2 + 0xa4) = height;
  }
  return;
}


// --- SetGUIElementPositionX  @00674488  body=33  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementPositionX(index: Integer; x: Integer) */

void __stdcall SetGUIElementPositionX(int index,int x)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xb8) = x;
  }
  return;
}


// --- SetGUIElementPositionY  @006744ac  body=33  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementPositionY(index: Integer; y: Integer) */

void __stdcall SetGUIElementPositionY(int index,int y)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xbc) = y;
  }
  return;
}


// --- SetGUIElementPressState  @00675854  body=43  c=0/4 ---
//   callees: FUN_007708b8, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIElementPressState(index: Integer; const statename: String) */

void __stdcall SetGUIElementPressState(int index,char *statename)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = GetCollectionItemByIndex(pDVar1,index);
  pDVar1 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_007708b8(puVar3,uVar2,statename);
  return;
}


// --- SetGUIElementRect  @00675098  body=42  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementRect(index: Integer; width: Integer; height: Integer) */

void __stdcall SetGUIElementRect(int index,int width,int height)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xa0) = width;
    *(int *)(iVar2 + 0xa4) = height;
  }
  return;
}


// --- SetGUIElementScale  @006744fc  body=48  c=0/3 ---
//   callees: FUN_00890d34, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementScale(index: Integer; x: Float; y: Float) */

void __stdcall SetGUIElementScale(int index,float x,float y)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    iVar2 = *(int *)(iVar2 + 0x50);
    *(float *)(iVar2 + 0x1c) = x;
    FUN_00890d34(iVar2,1,x,y);
  }
  return;
}


// --- SetGUIElementScaleX  @006745cc  body=37  c=0/3 ---
//   callees: FUN_00890d34, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementScaleX(index: Integer; x: Float) */

void __stdcall SetGUIElementScaleX(int index,float x)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x50),0,extraout_ECX,x);
  }
  return;
}


// --- SetGUIElementScaleY  @006745f4  body=40  c=0/3 ---
//   callees: FUN_00890d34, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementScaleY(index: Integer; y: Float) */

void __stdcall SetGUIElementScaleY(int index,float y)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x50),1,extraout_ECX,y);
  }
  return;
}


// --- SetGUIElementSelStart  @00676624  body=55  c=0/4 ---
//   callees: FUN_005a7a04, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementSelStart(index: Integer; selstart: Integer) */

void __stdcall SetGUIElementSelStart(int index,int selstart)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a6d00);
    if (bVar1) {
      FUN_005a7a04(obj,selstart);
    }
  }
  return;
}


// --- SetGUIElementStateMaterial  @00677184  body=69  c=0/5 ---
//   callees: FUN_005a7c14, FUN_005a7c44, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementStateMaterial(index: Integer; const anormalmat, ahovermat:
   String) */

void __stdcall SetGUIElementStateMaterial(int index,char *anormalmat,char *ahovermat)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a6d00);
    if (bVar1) {
      FUN_005a7c44(obj,anormalmat);
      FUN_005a7c14(obj,ahovermat);
    }
  }
  return;
}


// --- SetGUIElementStringTag  @00676af0  body=42  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIElementStringTag(index: Integer; const tag: String) */

void __stdcall SetGUIElementStringTag(int index,char *tag)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0xfc),tag);
  }
  return;
}


// --- SetGUIElementTag  @00676ab0  body=30  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementTag(index: Integer; tag: Integer) */

void __stdcall SetGUIElementTag(int index,int tag)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xc) = tag;
  }
  return;
}


// --- SetGUIElementText  @006759f0  body=39  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementText(index: Integer; const text: String) */

void __stdcall SetGUIElementText(int index,char *text)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetCollectionItemByIndex(pDVar1,index);
  if ((piVar2 != (int *)0x0) && (piVar2 != (int *)0x0)) {
    (**(code **)(*piVar2 + 0x140))(piVar2,text);
  }
  return;
}


// --- SetGUIElementTextAlign  @0067472c  body=95  c=0/5 ---
//   callees: FUN_00846eec, FUN_00846f24, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementTextAlign(index: Integer; const halign: String; const valign:
   String; xoffset: Integer; yoffset: Integer) */

void __stdcall SetGUIElementTextAlign(int index,char *halign,char *valign,int xoffset,int yoffset)

{
  bool bVar1;
  undefined1 uVar2;
  DMScriptRoot *pDVar3;
  undefined *obj;
  
  pDVar3 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar3,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      uVar2 = FUN_00846f24(halign);
      obj[0x189] = uVar2;
      uVar2 = FUN_00846eec(valign);
      obj[0x188] = uVar2;
      *(int *)(obj + 0x18c) = xoffset;
      *(int *)(obj + 400) = yoffset;
    }
  }
  return;
}


// --- SetGUIElementTextFormatted  @0067d1b0  body=54  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementTextFormatted(index: Integer; formatted: Boolean) */

void __stdcall SetGUIElementTextFormatted(int index,bool formatted)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867480);
    if (bVar1) {
      obj[0x1c9] = formatted;
    }
  }
  return;
}


// --- SetGUIElementTileScales  @006752e8  body=65  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementTileScales(index: Integer; x: Float; y: Float) */

void __stdcall SetGUIElementTileScales(int index,float x,float y)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      *(float *)(obj + 0x254) = x;
      *(float *)(obj + 600) = y;
    }
  }
  return;
}


// --- SetGUIElementUseUserColor  @00675cec  body=54  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIElementUseUserColor(const index: Integer; const useusercolor:
   Boolean) */

void __stdcall SetGUIElementUseUserColor(int index,bool useusercolor)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      obj[0xe0] = useusercolor;
    }
  }
  return;
}


// --- SetGUIElementUserBlend  @00675c94  body=36  c=0/3 ---
//   callees: FUN_00869174, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementUserBlend(index: Integer; aalpha: Float) */

void __stdcall SetGUIElementUserBlend(int index,float aalpha)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if ((iVar2 != 0) && (iVar2 != 0)) {
    FUN_00869174();
  }
  return;
}


// --- SetGUIElementUserColor  @00675d5c  body=87  c=0/4 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _Vector_Init4Reversed


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementUserColor(const index: Integer; const r, g, b, a: Float) */

void __stdcall SetGUIElementUserColor(int index,float r,float g,float b,float a)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar4 = 0;
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_00867850);
    if (bVar1) {
      _Vector_Init4Reversed(&stack0xffffffec);
      puVar3 = (undefined4 *)(obj + (uint)bVar4 * -8 + 0xe8);
      *(undefined4 *)(obj + 0xe4) = local_14;
      *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
      puVar3[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
      (puVar3 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) +
            ((uint)bVar4 * -2 + 1) * 4);
    }
  }
  return;
}


// --- SetGUIElementVAlign  @0067469c  body=42  c=0/3 ---
//   callees: FUN_00846eec, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementVAlign(index: Integer; const valign: String) */

void __stdcall SetGUIElementVAlign(int index,char *valign)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(pDVar2,index);
  if (iVar3 != 0) {
    uVar1 = FUN_00846eec(valign);
    *(undefined1 *)(iVar3 + 0xb4) = uVar1;
  }
  return;
}


// --- SetGUIElementVisible  @00674a94  body=32  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementVisible(index: Integer; visible: Boolean) */

void __stdcall SetGUIElementVisible(int index,bool visible)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)GetCollectionItemByIndex(pDVar1,index);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0x38))(piVar2,visible);
  }
  return;
}


// --- SetGUIElementVisibleProperties  @00677d14  body=242  c=0/6 ---
//   callees: FUN_004a225c, FUN_0057dc54, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _System_LStrEqu


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementVisibleProperties(index: Integer; const visprop, matname:
   String; const xoffset, yoffset, textxoffset, textyoffset, cursorind: Integer; const textcolorr,
   textcolorg, textcolorb, textcolora: Float) */

void __stdcall
SetGUIElementVisibleProperties
          (int index,char *visprop,char *matname,int xoffset,int yoffset,int textxoffset,
          int textyoffset,int cursorind,float textcolorr,float textcolorg,float textcolorb,
          float textcolora)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar6 = 0;
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_0057d538);
    if (bVar1) {
      bVar1 = _System_LStrEqu(visprop,"DownProperty");
      if (bVar1) {
        iVar3 = *(int *)(obj + 0x268);
      }
      else {
        bVar1 = _System_LStrEqu(visprop,"CheckOnProperty");
        if (bVar1) {
          iVar3 = *(int *)(obj + 0x26c);
        }
        else {
          bVar1 = _System_LStrEqu(visprop,"UpProperty");
          if (bVar1) {
            iVar3 = *(int *)(obj + 0x270);
          }
          else {
            bVar1 = _System_LStrEqu(visprop,"HoverProperty");
            if (bVar1) {
              iVar3 = *(int *)(obj + 0x278);
            }
            else {
              iVar3 = *(int *)(obj + 0x274);
            }
          }
        }
      }
      if (iVar3 != 0) {
        FUN_0057dc54(iVar3,matname);
        *(int *)(iVar3 + 0xc) = xoffset;
        *(int *)(iVar3 + 0x10) = yoffset;
        *(int *)(iVar3 + 0x18) = textxoffset;
        *(int *)(iVar3 + 0x14) = textyoffset;
        *(int *)(iVar3 + 0x1c) = cursorind;
        FUN_004a225c(&stack0xffffffec);
        puVar4 = (undefined4 *)(iVar3 + 0x28 + (uint)bVar6 * -8);
        *(undefined4 *)(iVar3 + 0x24) = local_14;
        puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
        *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
        *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
        puVar5[(uint)bVar6 * -2 + 1] =
             *(undefined4 *)
              ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) +
              ((uint)bVar6 * -2 + 1) * 4);
      }
    }
  }
  return;
}


// --- SetGUIElementWideText  @00675a5c  body=66  c=0/3 ---
//   callees: FUN_004a6e54, GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementWideText(index: Integer; afromwidearg: Integer) */

void __stdcall SetGUIElementWideText(int index,int afromwidearg)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  int *piVar3;
  
  iVar1 = FUN_004a6e54(afromwidearg,0,0xff);
  pDVar2 = GetDMScriptRoot();
  piVar3 = (int *)GetCollectionItemByIndex(pDVar2,index);
  if ((piVar3 != (int *)0x0) && (piVar3 != (int *)0x0)) {
    (**(code **)(*piVar3 + 0x144))(piVar3,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar1 * 4));
  }
  return;
}


// --- SetGUIElementWidth  @00674fc0  body=33  c=0/2 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot


/* DWS-native: procedure SetGUIElementWidth(index: Integer; width: Integer) */

void __stdcall SetGUIElementWidth(int index,int width)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xa0) = width;
  }
  return;
}


// --- SetGUIElementZOrder  @006784f4  body=80  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _TGameObject_GetChildCount


/* DWS-native: procedure SetGUIElementZOrder(index: Integer; z: Integer) */

void __stdcall SetGUIElementZOrder(int index,int z)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if ((iVar2 != 0) && (*(int *)(iVar2 + 0x58) != 0)) {
    if (z < 0) {
      z = 0;
    }
    iVar3 = _TGameObject_GetChildCount(*(undefined4 *)(iVar2 + 0x58));
    if (iVar3 <= z) {
      iVar3 = _TGameObject_GetChildCount(*(undefined4 *)(iVar2 + 0x58));
      z = iVar3 + -1;
    }
    (**(code **)(**(int **)(iVar2 + 0x58) + 0x7c))(*(int **)(iVar2 + 0x58),z,iVar2);
  }
  return;
}


