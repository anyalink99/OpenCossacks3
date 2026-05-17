// =============================================================== //
// Bucket: gui/element
// Functions: 155
// =============================================================== //
//
// Table of contents:
//   FormatGetGUIElementTextPosData                               @ 0067d4dc  body=257, callers=0
//   FormatGetGUIElementTextRefData                               @ 0067d61c  body=274, callers=0
//   FormatGetGUIElementTextTagData                               @ 0067d764  body=278, callers=0
//   GUIElementAddDelayTimeFree                                   @ 0067db04  body=51, callers=0
//   GUIElementBringToFront                                       @ 00678670  body=29, callers=0
//   GUIElementEmulatePress                                       @ 006758ac  body=48, callers=0
//   GUIElementInternalMouseMove                                  @ 0067ca44  body=92, callers=0
//   GUIElementIsDelayTimeFree                                    @ 0067db38  body=54, callers=0
//   GUIElementRemoveDelayTimeFree                                @ 0067db70  body=48, callers=0
//   GUIElementSendToBack                                         @ 00678690  body=29, callers=0
//   GetGUIElementAbsScaled                                       @ 00674afc  body=34, callers=0
//   GetGUIElementAlignPosition                                   @ 00674870  body=52, callers=0
//   GetGUIElementAllowScroll                                     @ 00678430  body=38, callers=0
//   GetGUIElementBackgroundTextureOffset                         @ 00678adc  body=113, callers=0
//   GetGUIElementBlink                                           @ 00674b74  body=33, callers=0
//   GetGUIElementBlinkMode                                       @ 00674bb8  body=42, callers=0
//   GetGUIElementBoundingBox                                     @ 00675230  body=90, callers=0
//   GetGUIElementBoundingLogicBox                                @ 0067528c  body=92, callers=0
//   GetGUIElementButtonStyle                                     @ 00677ed8  body=80, callers=0
//   GetGUIElementChecked                                         @ 00677f60  body=55, callers=0
//   GetGUIElementChildrenByIndex                                 @ 00674200  body=79, callers=0
//   GetGUIElementChildrenCount                                   @ 006741dc  body=33, callers=0
//   GetGUIElementColor                                           @ 0067d154  body=91, callers=0
//   GetGUIElementColorAttention                                  @ 0067cfe4  body=91, callers=0
//   GetGUIElementColorExtraInfo                                  @ 0067d09c  body=91, callers=0
//   GetGUIElementColorInfo                                       @ 0067d040  body=91, callers=0
//   GetGUIElementColorWarning                                    @ 0067d0f8  body=91, callers=0
//   GetGUIElementCursorByIndex                                   @ 006755e8  body=34, callers=0
//   GetGUIElementCursorByName                                    @ 00675568  body=105, callers=0
//   GetGUIElementEditMultiLineMode                               @ 00676750  body=55, callers=0
//   GetGUIElementEnabled                                         @ 006775f4  body=68, callers=0
//   GetGUIElementFadeStarted                                     @ 00678728  body=55, callers=0
//   GetGUIElementFocusedByHandle                                 @ 0067889c  body=33, callers=0
//   GetGUIElementFont                                            @ 006758dc  body=80, callers=0
//   GetGUIElementFontHeight                                      @ 006777e0  body=106, callers=0
//   GetGUIElementFontTextFormatRect                              @ 0067cb20  body=161, callers=0
//   GetGUIElementFontTextRect                                    @ 00677638  body=161, callers=0
//   GetGUIElementFontWideTextFormatRect                          @ 0067cbc4  body=243, callers=0
//   GetGUIElementFontWideTextRect                                @ 006776dc  body=243, callers=0
//   GetGUIElementHAlign                                          @ 0067465c  body=63, callers=0
//   GetGUIElementHScroll                                         @ 006783d0  body=56, callers=0
//   GetGUIElementHeight                                          @ 00674f9c  body=34, callers=0
//   GetGUIElementHint                                            @ 00676b5c  body=89, callers=0
//   GetGUIElementHoverEnabled                                    @ 00677e64  body=55, callers=0
//   GetGUIElementIndexByNameParent                               @ 006743ac  body=42, callers=0
//   GetGUIElementInstanced                                       @ 00674ab4  body=34, callers=0
//   GetGUIElementLogicHeight                                     @ 0067502c  body=34, callers=0
//   GetGUIElementLogicWidth                                      @ 00675008  body=34, callers=0
//   GetGUIElementMaterial                                        @ 00677138  body=76, callers=0
//   GetGUIElementNameByIndex                                     @ 00674400  body=63, callers=0
//   GetGUIElementParentByIndex                                   @ 006741bc  body=31, callers=0
//   GetGUIElementPositionX                                       @ 00674440  body=34, callers=0
//   GetGUIElementPositionY                                       @ 00674464  body=34, callers=0
//   GetGUIElementPressState                                      @ 00675880  body=43, callers=0
//   GetGUIElementScale                                           @ 0067452c  body=64, callers=0
//   GetGUIElementScaleX                                          @ 0067456c  body=47, callers=0
//   GetGUIElementScaleY                                          @ 0067459c  body=47, callers=0
//   GetGUIElementScrollButtonIndex                               @ 0067856c  body=138, callers=0
//   GetGUIElementStateHoverMaterial                              @ 0067721c  body=80, callers=0
//   GetGUIElementStateNormalMaterial                             @ 006771cc  body=80, callers=0
//   GetGUIElementStringTag                                       @ 00676b1c  body=63, callers=0
//   GetGUIElementTag                                             @ 00676ad0  body=31, callers=0
//   GetGUIElementText                                            @ 00675a18  body=67, callers=0
//   GetGUIElementTextAlign                                       @ 0067478c  body=210, callers=0
//   GetGUIElementTextFormatted                                   @ 0067d1e8  body=55, callers=0
//   GetGUIElementTextRect                                        @ 00675b00  body=68, callers=0
//   GetGUIElementTileScales                                      @ 0067532c  body=69, callers=0
//   GetGUIElementTopIndexByName                                  @ 006743d8  body=40, callers=0
//   GetGUIElementUnderMouse                                      @ 00678828  body=19, callers=0
//   GetGUIElementUseUserColor                                    @ 00675d24  body=55, callers=0
//   GetGUIElementUserBlend                                       @ 00675cb8  body=51, callers=0
//   GetGUIElementUserColor                                       @ 00675db4  body=91, callers=0
//   GetGUIElementVAlign                                          @ 0067461c  body=63, callers=0
//   GetGUIElementVScroll                                         @ 00678398  body=56, callers=0
//   GetGUIElementVisible                                         @ 00674a74  body=31, callers=0
//   GetGUIElementWideText                                        @ 00675aa0  body=95, callers=0
//   GetGUIElementWideTextRect                                    @ 00675b44  body=142, callers=0
//   GetGUIElementWidth                                           @ 00674f78  body=34, callers=0
//   GetGUIElementZOrder                                          @ 00678544  body=39, callers=0
//   SetGUIElementAbsScaled                                       @ 00674b20  body=33, callers=0
//   SetGUIElementAlign                                           @ 006746f4  body=56, callers=0
//   SetGUIElementAllPositionRect                                 @ 006751d0  body=96, callers=0
//   SetGUIElementAllRect                                         @ 006750fc  body=78, callers=0
//   SetGUIElementAllowScroll                                     @ 00678408  body=37, callers=0
//   SetGUIElementBackgroundCornerOffset                          @ 00678a28  body=54, callers=0
//   SetGUIElementBackgroundMaterial                              @ 00678914  body=181, callers=0
//   SetGUIElementBackgroundSideOffset                            @ 006789f0  body=54, callers=0
//   SetGUIElementBackgroundTextureOffset                         @ 00678a60  body=122, callers=0
//   SetGUIElementBlink                                           @ 00674b44  body=48, callers=0
//   SetGUIElementBlinkColor                                      @ 00675c3c  body=87, callers=0
//   SetGUIElementBlinkMode                                       @ 00674b98  body=32, callers=0
//   SetGUIElementButtonStyle                                     @ 00677e9c  body=59, callers=0
//   SetGUIElementChecked                                         @ 00677f28  body=54, callers=0
//   SetGUIElementColor                                           @ 00675be4  body=87, callers=0
//   SetGUIElementColorAttention                                  @ 0067ce84  body=87, callers=0
//   SetGUIElementColorExtraInfo                                  @ 0067cf34  body=87, callers=0
//   SetGUIElementColorInfo                                       @ 0067cedc  body=87, callers=0
//   SetGUIElementColorWarning                                    @ 0067cf8c  body=87, callers=0
//   SetGUIElementCurrentProperty                                 @ 00677c34  body=154, callers=0
//   SetGUIElementCursorByIndex                                   @ 00675544  body=33, callers=0
//   SetGUIElementCursorByName                                    @ 006754e0  body=98, callers=0
//   SetGUIElementEditChar                                        @ 0067665c  body=112, callers=0
//   SetGUIElementEditFilter                                      @ 006766dc  body=59, callers=0
//   SetGUIElementEditMultiLineMode                               @ 00676718  body=54, callers=0
//   SetGUIElementEnabled                                         @ 006775ac  body=69, callers=0
//   SetGUIElementFadeAutoDestroy                                 @ 00676030  body=54, callers=0
//   SetGUIElementFadeCount                                       @ 00675f94  body=54, callers=0
//   SetGUIElementFadeInEnabled                                   @ 00675e80  body=96, callers=0
//   SetGUIElementFadeOutEnabled                                  @ 00675ee4  body=96, callers=0
//   SetGUIElementFadeRecursiveEnabled                            @ 00675f48  body=73, callers=0
//   SetGUIElementFadeStart                                       @ 00676068  body=55, callers=0
//   SetGUIElementFadingTimes                                     @ 00675e10  body=105, callers=0
//   SetGUIElementFocusedHandle                                   @ 0067885c  body=54, callers=0
//   SetGUIElementFont                                            @ 0067592c  body=193, callers=0
//   SetGUIElementFontHeight                                      @ 0067784c  body=105, callers=0
//   SetGUIElementFreezeEnabled                                   @ 00675fcc  body=96, callers=0
//   SetGUIElementHAlign                                          @ 006746c8  body=42, callers=0
//   SetGUIElementHeight                                          @ 00674fe4  body=33, callers=0
//   SetGUIElementHint                                            @ 00676bc0  body=42, callers=0
//   SetGUIElementHoverEnabled                                    @ 00677bfc  body=54, callers=0
//   SetGUIElementInstanced                                       @ 00674ad8  body=33, callers=0
//   SetGUIElementLogicHeight                                     @ 00675074  body=35, callers=0
//   SetGUIElementLogicPositionRect                               @ 00675188  body=72, callers=0
//   SetGUIElementLogicRect                                       @ 006750c4  body=54, callers=0
//   SetGUIElementLogicWidth                                      @ 00675050  body=35, callers=0
//   SetGUIElementMaterial                                        @ 006770fc  body=58, callers=0
//   SetGUIElementMaterialOffset                                  @ 0067726c  body=65, callers=0
//   SetGUIElementMaxTextLength                                   @ 00676788  body=55, callers=0
//   SetGUIElementName                                            @ 006784c8  body=42, callers=0
//   SetGUIElementPosition                                        @ 006744d0  body=42, callers=0
//   SetGUIElementPositionRect                                    @ 0067514c  body=60, callers=0
//   SetGUIElementPositionX                                       @ 00674488  body=33, callers=0
//   SetGUIElementPositionY                                       @ 006744ac  body=33, callers=0
//   SetGUIElementPressState                                      @ 00675854  body=43, callers=0
//   SetGUIElementRect                                            @ 00675098  body=42, callers=0
//   SetGUIElementScale                                           @ 006744fc  body=48, callers=0
//   SetGUIElementScaleX                                          @ 006745cc  body=37, callers=0
//   SetGUIElementScaleY                                          @ 006745f4  body=40, callers=0
//   SetGUIElementSelStart                                        @ 00676624  body=55, callers=0
//   SetGUIElementStateMaterial                                   @ 00677184  body=69, callers=0
//   SetGUIElementStringTag                                       @ 00676af0  body=42, callers=0
//   SetGUIElementTag                                             @ 00676ab0  body=30, callers=0
//   SetGUIElementText                                            @ 006759f0  body=39, callers=0
//   SetGUIElementTextAlign                                       @ 0067472c  body=95, callers=0
//   SetGUIElementTextFormatted                                   @ 0067d1b0  body=54, callers=0
//   SetGUIElementTileScales                                      @ 006752e8  body=65, callers=0
//   SetGUIElementUseUserColor                                    @ 00675cec  body=54, callers=0
//   SetGUIElementUserBlend                                       @ 00675c94  body=36, callers=0
//   SetGUIElementUserColor                                       @ 00675d5c  body=87, callers=0
//   SetGUIElementVAlign                                          @ 0067469c  body=42, callers=0
//   SetGUIElementVisible                                         @ 00674a94  body=32, callers=0
//   SetGUIElementVisibleProperties                               @ 00677d14  body=242, callers=0
//   SetGUIElementWideText                                        @ 00675a5c  body=66, callers=0
//   SetGUIElementWidth                                           @ 00674fc0  body=33, callers=0
//   SetGUIElementZOrder                                          @ 006784f4  body=80, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0067d4dc
// name:      FormatGetGUIElementTextPosData
// signature: DWS-native: procedure FormatGetGUIElementTextPosData(index, pos: Integer; var x, y: Integer; var style: String; var r, g, b, a: Float)
// body_size: 257
// callers (0): (none)
// callees (9): FUN_0040470c, FUN_00405400, FUN_00405454, FUN_0053b524, FUN_0053d040, FUN_007061c8, FUN_0086ac1c, FUN_0086ac38, ... +1 more
// ====================================================================== //


/* DWS-native: procedure FormatGetGUIElementTextPosData(index, pos: Integer; var x, y: Integer; var
   style: String; var r, g, b, a: Float) */

void __stdcall
FormatGetGUIElementTextPosData
          (int index,int pos,int *x,int y,char **style,float *r,float g,float b,float a)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 uVar5;
  undefined4 *in_FS_OFFSET;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  undefined4 uVar11;
  undefined4 uStack_30;
  undefined1 *puStack_2c;
  undefined1 *puStack_28;
  undefined4 local_1c;
  float local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_28 = &stack0xfffffffc;
  local_1c = 0;
  puStack_2c = &LAB_0067d5dd;
  uStack_30 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_30;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007061c8(uVar3,index);
  if (iVar4 != 0) {
    cVar2 = FUN_0040470c(iVar4,&PTR_FUN_00867480);
    if ((cVar2 != '\0') && (*(int *)(iVar4 + 0x194) != 0)) {
      uVar11 = 1;
      iVar10 = iVar4 + 0x19c;
      iVar9 = iVar4 + 0x1cc;
      iVar8 = iVar4 + 0x1dc;
      iVar7 = iVar4 + 0x1ec;
      iVar6 = iVar4 + 0x1fc;
      uVar3 = FUN_0086ac1c(iVar4);
      uVar5 = FUN_0086ac38(iVar4);
      FUN_0053b524(*(undefined4 *)(iVar4 + 0x1c0),pos,*(undefined4 *)(iVar4 + 0x194),&local_18,
                   &local_8,y,x,uVar5,uVar3,iVar6,iVar7,iVar8,iVar9,iVar10,uVar11);
      *r = local_18;
      *(undefined4 *)g = local_14;
      *(undefined4 *)b = local_10;
      *(undefined4 *)a = local_c;
      FUN_0053d040(*(undefined4 *)(iVar4 + 0x194),local_8,&local_1c);
      FUN_00405454(style,local_1c);
    }
  }
  puVar1 = puStack_28;
  *in_FS_OFFSET = uStack_30;
  puStack_28 = &LAB_0067d5e4;
  puStack_2c = (undefined1 *)0x67d5dc;
  FUN_00405400(&local_1c,uStack_30,puVar1);
  return;
}


// ====================================================================== //
// addr:      0067d61c
// name:      FormatGetGUIElementTextRefData
// signature: DWS-native: function FormatGetGUIElementTextRefData(index, refind: Integer; var refpos: Integer; var refarg, refval: String; var x, y: Integer; var style: String; var r, g, b, a: Float): Boolean
// body_size: 274
// callers (0): (none)
// callees (9): FUN_0040470c, FUN_00405400, FUN_00405454, FUN_0053b7d8, FUN_0053d040, FUN_007061c8, FUN_0086ac1c, FUN_0086ac38, ... +1 more
// ====================================================================== //


/* DWS-native: function FormatGetGUIElementTextRefData(index, refind: Integer; var refpos: Integer;
   var refarg, refval: String; var x, y: Integer; var style: String; var r, g, b, a: Float): Boolean
    */

bool __stdcall
FormatGetGUIElementTextRefData
          (int index,int refind,int *refpos,char **refarg,char *refval,int *x,int y,char **style,
          float *r,float g,float b,float a)

{
  undefined1 *puVar1;
  char cVar2;
  undefined1 uVar3;
  undefined4 uVar4;
  int iVar5;
  undefined4 uVar6;
  undefined4 *in_FS_OFFSET;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_1c;
  float local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_2c = &stack0xfffffffc;
  local_1c = 0;
  puStack_30 = &LAB_0067d72e;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  uVar4 = GetDMScriptRoot();
  iVar5 = FUN_007061c8(uVar4,index);
  if (((iVar5 != 0) && (cVar2 = FUN_0040470c(iVar5,&PTR_FUN_00867480), cVar2 != '\0')) &&
     (*(int *)(iVar5 + 0x194) != 0)) {
    iVar11 = iVar5 + 0x19c;
    iVar10 = iVar5 + 0x1cc;
    iVar9 = iVar5 + 0x1dc;
    iVar8 = iVar5 + 0x1ec;
    iVar7 = iVar5 + 0x1fc;
    uVar4 = FUN_0086ac1c(iVar5);
    uVar6 = FUN_0086ac38(iVar5);
    FUN_0053b7d8(*(undefined4 *)(iVar5 + 0x1c0),refind,*(undefined4 *)(iVar5 + 0x194),&local_18,
                 &local_8,y,x,refval,refarg,refpos,uVar6,uVar4,iVar7,iVar8,iVar9,iVar10,iVar11);
    *r = local_18;
    *(undefined4 *)g = local_14;
    *(undefined4 *)b = local_10;
    *(undefined4 *)a = local_c;
    FUN_0053d040(*(undefined4 *)(iVar5 + 0x194),local_8,&local_1c);
    FUN_00405454(style,local_1c);
  }
  puVar1 = puStack_2c;
  *in_FS_OFFSET = uStack_34;
  puStack_2c = &LAB_0067d735;
  puStack_30 = (undefined1 *)0x67d72d;
  uVar3 = FUN_00405400(&local_1c,uStack_34,puVar1);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      0067d764
// name:      FormatGetGUIElementTextTagData
// signature: DWS-native: function FormatGetGUIElementTextTagData(index, tagind: Integer; var tag: String; var tagpos, taglen: Integer; var tagarg: String; var x, y: Integer; var style: String; var r, g, b, a: Float): Boolean
// body_size: 278
// callers (0): (none)
// callees (9): FUN_0040470c, FUN_00405400, FUN_00405454, FUN_0053ba0c, FUN_0053d040, FUN_007061c8, FUN_0086ac1c, FUN_0086ac38, ... +1 more
// ====================================================================== //


/* DWS-native: function FormatGetGUIElementTextTagData(index, tagind: Integer; var tag: String; var
   tagpos, taglen: Integer; var tagarg: String; var x, y: Integer; var style: String; var r, g, b,
   a: Float): Boolean */

bool __stdcall
FormatGetGUIElementTextTagData
          (int index,int tagind,char **tag,int *tagpos,int taglen,char **tagarg,int *x,int y,
          char **style,float *r,float g,float b,float a)

{
  undefined1 *puVar1;
  char cVar2;
  undefined1 uVar3;
  undefined4 uVar4;
  int iVar5;
  undefined4 uVar6;
  undefined4 *in_FS_OFFSET;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  undefined4 uStack_34;
  undefined1 *puStack_30;
  undefined1 *puStack_2c;
  undefined4 local_1c;
  float local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_2c = &stack0xfffffffc;
  local_1c = 0;
  puStack_30 = &LAB_0067d87a;
  uStack_34 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_34;
  uVar4 = GetDMScriptRoot();
  iVar5 = FUN_007061c8(uVar4,index);
  if (((iVar5 != 0) && (cVar2 = FUN_0040470c(iVar5,&PTR_FUN_00867480), cVar2 != '\0')) &&
     (*(int *)(iVar5 + 0x194) != 0)) {
    iVar11 = iVar5 + 0x19c;
    iVar10 = iVar5 + 0x1cc;
    iVar9 = iVar5 + 0x1dc;
    iVar8 = iVar5 + 0x1ec;
    iVar7 = iVar5 + 0x1fc;
    uVar4 = FUN_0086ac1c(iVar5);
    uVar6 = FUN_0086ac38(iVar5);
    FUN_0053ba0c(*(undefined4 *)(iVar5 + 0x1c0),tagind,*(undefined4 *)(iVar5 + 0x194),&local_18,
                 &local_8,y,x,tagarg,taglen,tagpos,tag,uVar6,uVar4,iVar7,iVar8,iVar9,iVar10,iVar11);
    *r = local_18;
    *(undefined4 *)g = local_14;
    *(undefined4 *)b = local_10;
    *(undefined4 *)a = local_c;
    FUN_0053d040(*(undefined4 *)(iVar5 + 0x194),local_8,&local_1c);
    FUN_00405454(style,local_1c);
  }
  puVar1 = puStack_2c;
  *in_FS_OFFSET = uStack_34;
  puStack_2c = &LAB_0067d881;
  puStack_30 = (undefined1 *)0x67d879;
  uVar3 = FUN_00405400(&local_1c,uStack_34,puVar1);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      0067db04
// name:      GUIElementAddDelayTimeFree
// signature: DWS-native: procedure GUIElementAddDelayTimeFree(index: Integer; time: Float)
// body_size: 51
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_00770c04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIElementAddDelayTimeFree(index: Integer; time: Float) */

void __stdcall GUIElementAddDelayTimeFree(int index,float time)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    FUN_00770c04(uVar1,iVar2,extraout_ECX,time);
  }
  return;
}


// ====================================================================== //
// addr:      00678670
// name:      GUIElementBringToFront
// signature: DWS-native: procedure GUIElementBringToFront(index: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_00869cd4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIElementBringToFront(index: Integer) */

void __stdcall GUIElementBringToFront(int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    FUN_00869cd4();
  }
  return;
}


// ====================================================================== //
// addr:      006758ac
// name:      GUIElementEmulatePress
// signature: DWS-native: procedure GUIElementEmulatePress(index: Integer)
// body_size: 48
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_0076dacc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIElementEmulatePress(index: Integer) */

void __stdcall GUIElementEmulatePress(int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    FUN_0076dacc(uVar1,iVar2);
  }
  return;
}


// ====================================================================== //
// addr:      0067ca44
// name:      GUIElementInternalMouseMove
// signature: DWS-native: procedure GUIElementInternalMouseMove(index: Integer)
// body_size: 92
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIElementInternalMouseMove(index: Integer) */

void __stdcall GUIElementInternalMouseMove(int index)

{
  undefined4 uVar1;
  int *piVar2;
  int iVar3;
  undefined4 uVar4;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_007061c8(uVar1,index);
  if (piVar2 != (int *)0x0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    uVar1 = *(undefined4 *)(iVar3 + 0x368);
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    uVar4 = *(undefined4 *)(iVar3 + 0x36c);
    iVar3 = GetDMScriptRoot();
    (**(code **)(*piVar2 + 0x124))(piVar2,*(undefined4 *)(iVar3 + 0x4c),0,uVar4,uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      0067db38
// name:      GUIElementIsDelayTimeFree
// signature: DWS-native: function GUIElementIsDelayTimeFree(index: Integer): Boolean
// body_size: 54
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_00770cb4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIElementIsDelayTimeFree(index: Integer): Boolean */

bool __stdcall GUIElementIsDelayTimeFree(int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    unaff_BL = FUN_00770cb4(uVar1,iVar2);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      0067db70
// name:      GUIElementRemoveDelayTimeFree
// signature: DWS-native: procedure GUIElementRemoveDelayTimeFree(index: Integer)
// body_size: 48
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_00770d00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIElementRemoveDelayTimeFree(index: Integer) */

void __stdcall GUIElementRemoveDelayTimeFree(int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    FUN_00770d00(uVar1,iVar2);
  }
  return;
}


// ====================================================================== //
// addr:      00678690
// name:      GUIElementSendToBack
// signature: DWS-native: procedure GUIElementSendToBack(index: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_00869cf8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIElementSendToBack(index: Integer) */

void __stdcall GUIElementSendToBack(int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    FUN_00869cf8();
  }
  return;
}


// ====================================================================== //
// addr:      00674afc
// name:      GetGUIElementAbsScaled
// signature: DWS-native: function GetGUIElementAbsScaled(index: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementAbsScaled(index: Integer): Boolean */

bool __stdcall GetGUIElementAbsScaled(int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x101);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00674870
// name:      GetGUIElementAlignPosition
// signature: DWS-native: procedure GetGUIElementAlignPosition(index: Integer; var x: Integer; var y: Integer)
// body_size: 52
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00868138, FUN_0086835c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementAlignPosition(index: Integer; var x: Integer; var y: Integer)
    */

void __stdcall GetGUIElementAlignPosition(int index,int *x,int *y)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    iVar3 = FUN_00868138(iVar2);
    *x = iVar3;
    iVar2 = FUN_0086835c(iVar2);
    *y = iVar2;
  }
  return;
}


// ====================================================================== //
// addr:      00678430
// name:      GetGUIElementAllowScroll
// signature: DWS-native: function GetGUIElementAllowScroll(index: Integer): Boolean
// body_size: 38
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementAllowScroll(index: Integer): Boolean */

bool __stdcall GetGUIElementAllowScroll(int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 == 0) || (iVar3 == 0)) {
    uVar1 = 1;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0xc5);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00678adc
// name:      GetGUIElementBackgroundTextureOffset
// signature: DWS-native: procedure GetGUIElementBackgroundTextureOffset(aindex: Integer; var left, right, top, bottom, tilex, tiley: Float)
// body_size: 113
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementBackgroundTextureOffset(aindex: Integer; var left, right, top,
   bottom, tilex, tiley: Float) */

void __stdcall
GetGUIElementBackgroundTextureOffset
          (int aindex,float *left,float right,float top,float bottom,float tilex,float tiley)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f6e70);
    if (cVar1 != '\0') {
      *left = *(float *)(iVar3 + 0x1b4);
      *(undefined4 *)right = *(undefined4 *)(iVar3 + 0x1b8);
      *(undefined4 *)top = *(undefined4 *)(iVar3 + 0x1bc);
      *(undefined4 *)bottom = *(undefined4 *)(iVar3 + 0x1c0);
      *(undefined4 *)tilex = *(undefined4 *)(iVar3 + 0x1c4);
      *(undefined4 *)tiley = *(undefined4 *)(iVar3 + 0x1c8);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00674b74
// name:      GetGUIElementBlink
// signature: DWS-native: function GetGUIElementBlink(index: Integer): Boolean
// body_size: 33
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_0086914c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementBlink(index: Integer): Boolean */

bool __stdcall GetGUIElementBlink(int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0086914c();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00674bb8
// name:      GetGUIElementBlinkMode
// signature: DWS-native: function GetGUIElementBlinkMode(index: Integer): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_008687a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementBlinkMode(index: Integer): Integer */

int __stdcall GetGUIElementBlinkMode(int index)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_008687a4(iVar2);
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


// ====================================================================== //
// addr:      00675230
// name:      GetGUIElementBoundingBox
// signature: DWS-native: procedure GetGUIElementBoundingBox(index: Integer; var x: Integer; var y: Integer; var width: Integer; var height: Integer)
// body_size: 90
// callers (0): (none)
// callees (4): FUN_004236a8, FUN_007061c8, FUN_0086973c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementBoundingBox(index: Integer; var x: Integer; var y: Integer;
   var width: Integer; var height: Integer) */

void __stdcall GetGUIElementBoundingBox(int index,int *x,int *y,int *width,int *height)

{
  undefined4 uVar1;
  int iVar2;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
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


// ====================================================================== //
// addr:      0067528c
// name:      GetGUIElementBoundingLogicBox
// signature: DWS-native: procedure GetGUIElementBoundingLogicBox(index: Integer; var x: Integer; var y: Integer; var width: Integer; var height: Integer)
// body_size: 92
// callers (0): (none)
// callees (4): FUN_004236a8, FUN_007061c8, FUN_00869804, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementBoundingLogicBox(index: Integer; var x: Integer; var y:
   Integer; var width: Integer; var height: Integer) */

void __stdcall GetGUIElementBoundingLogicBox(int index,int *x,int *y,int *width,int *height)

{
  undefined4 uVar1;
  int iVar2;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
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


// ====================================================================== //
// addr:      00677ed8
// name:      GetGUIElementButtonStyle
// signature: DWS-native: function GetGUIElementButtonStyle(index: Integer): String
// body_size: 80
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00405454, FUN_0057d968, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementButtonStyle(index: Integer): String */

char * __stdcall GetGUIElementButtonStyle(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,in_stack_00000008);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_0057d538), cVar1 != '\0')) {
    pcVar4 = (char *)FUN_0057d968(*(undefined1 *)(iVar3 + 0x2a5),index);
    return pcVar4;
  }
  pcVar4 = (char *)FUN_00405454(index,*(undefined4 *)PTR_DAT_008fc930);
  return pcVar4;
}


// ====================================================================== //
// addr:      00677f60
// name:      GetGUIElementChecked
// signature: DWS-native: function GetGUIElementChecked(index: Integer): Boolean
// body_size: 55
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementChecked(index: Integer): Boolean */

bool __stdcall GetGUIElementChecked(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_0057d538), cVar1 != '\0')) {
    return (bool)*(undefined1 *)(iVar3 + 0x2a6);
  }
  return false;
}


// ====================================================================== //
// addr:      00674200
// name:      GetGUIElementChildrenByIndex
// signature: DWS-native: function GetGUIElementChildrenByIndex(ahandle: Integer; aindex: Integer): Integer
// body_size: 79
// callers (0): (none)
// callees (4): FUN_004c9d70, FUN_004c9d90, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementChildrenByIndex(ahandle: Integer; aindex: Integer): Integer */

int __stdcall GetGUIElementChildrenByIndex(int ahandle,int aindex)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,ahandle);
  if (iVar2 == 0) {
LAB_00674247:
    iVar2 = 0;
  }
  else {
    uVar3 = FUN_004c9d90(iVar2);
    if ((int)uVar3 < 0) {
      if ((int)uVar3 >> 0x1f < 1) goto LAB_00674247;
    }
    else if (uVar3 <= (uint)aindex) goto LAB_00674247;
    iVar2 = FUN_004c9d70(iVar2,aindex);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006741dc
// name:      GetGUIElementChildrenCount
// signature: DWS-native: function GetGUIElementChildrenCount(ahandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_004c9d90, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementChildrenCount(ahandle: Integer): Integer */

int __stdcall GetGUIElementChildrenCount(int ahandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,ahandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_004c9d90();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0067d154
// name:      GetGUIElementColor
// signature: DWS-native: procedure GetGUIElementColor(index: Integer; var r, g, b, a: Float)
// body_size: 91
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementColor(index: Integer; var r, g, b, a: Float) */

void __stdcall GetGUIElementColor(int index,float *r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867480);
    if (cVar1 != '\0') {
      *r = *(float *)(iVar3 + 0x19c);
      *(undefined4 *)g = *(undefined4 *)(iVar3 + 0x1a0);
      *(undefined4 *)b = *(undefined4 *)(iVar3 + 0x1a4);
      *(undefined4 *)a = *(undefined4 *)(iVar3 + 0x1a8);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067cfe4
// name:      GetGUIElementColorAttention
// signature: DWS-native: procedure GetGUIElementColorAttention(index: Integer; var r, g, b, a: Float)
// body_size: 91
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementColorAttention(index: Integer; var r, g, b, a: Float) */

void __stdcall GetGUIElementColorAttention(int index,float *r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867480);
    if (cVar1 != '\0') {
      *r = *(float *)(iVar3 + 0x1cc);
      *(undefined4 *)g = *(undefined4 *)(iVar3 + 0x1d0);
      *(undefined4 *)b = *(undefined4 *)(iVar3 + 0x1d4);
      *(undefined4 *)a = *(undefined4 *)(iVar3 + 0x1d8);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067d09c
// name:      GetGUIElementColorExtraInfo
// signature: DWS-native: procedure GetGUIElementColorExtraInfo(index: Integer; var r, g, b, a: Float)
// body_size: 91
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementColorExtraInfo(index: Integer; var r, g, b, a: Float) */

void __stdcall GetGUIElementColorExtraInfo(int index,float *r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867480);
    if (cVar1 != '\0') {
      *r = *(float *)(iVar3 + 0x1ec);
      *(undefined4 *)g = *(undefined4 *)(iVar3 + 0x1f0);
      *(undefined4 *)b = *(undefined4 *)(iVar3 + 500);
      *(undefined4 *)a = *(undefined4 *)(iVar3 + 0x1f8);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067d040
// name:      GetGUIElementColorInfo
// signature: DWS-native: procedure GetGUIElementColorInfo(index: Integer; var r, g, b, a: Float)
// body_size: 91
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementColorInfo(index: Integer; var r, g, b, a: Float) */

void __stdcall GetGUIElementColorInfo(int index,float *r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867480);
    if (cVar1 != '\0') {
      *r = *(float *)(iVar3 + 0x1dc);
      *(undefined4 *)g = *(undefined4 *)(iVar3 + 0x1e0);
      *(undefined4 *)b = *(undefined4 *)(iVar3 + 0x1e4);
      *(undefined4 *)a = *(undefined4 *)(iVar3 + 0x1e8);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067d0f8
// name:      GetGUIElementColorWarning
// signature: DWS-native: procedure GetGUIElementColorWarning(index: Integer; var r, g, b, a: Float)
// body_size: 91
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementColorWarning(index: Integer; var r, g, b, a: Float) */

void __stdcall GetGUIElementColorWarning(int index,float *r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867480);
    if (cVar1 != '\0') {
      *r = *(float *)(iVar3 + 0x1fc);
      *(undefined4 *)g = *(undefined4 *)(iVar3 + 0x200);
      *(undefined4 *)b = *(undefined4 *)(iVar3 + 0x204);
      *(undefined4 *)a = *(undefined4 *)(iVar3 + 0x208);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006755e8
// name:      GetGUIElementCursorByIndex
// signature: DWS-native: function GetGUIElementCursorByIndex(index: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementCursorByIndex(index: Integer): Integer */

int __stdcall GetGUIElementCursorByIndex(int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xb0);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00675568
// name:      GetGUIElementCursorByName
// signature: DWS-native: function GetGUIElementCursorByName(index: Integer): String
// body_size: 105
// callers (0): (none)
// callees (4): FUN_00405454, FUN_005a68c0, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementCursorByName(index: Integer): String */

char * __stdcall GetGUIElementCursorByName(int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar4 = (char *)FUN_00405454(index,"crDefault");
  }
  else {
    iVar3 = GetDMScriptRoot();
    iVar2 = FUN_005a68c0(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0xf0),
                         *(undefined4 *)(iVar2 + 0xb0));
    if (iVar2 == 0) {
      pcVar4 = (char *)FUN_00405454(index,"crDefault");
    }
    else {
      pcVar4 = (char *)FUN_00405454(index,*(undefined4 *)(iVar2 + 0x10));
    }
  }
  return pcVar4;
}


// ====================================================================== //
// addr:      00676750
// name:      GetGUIElementEditMultiLineMode
// signature: DWS-native: function GetGUIElementEditMultiLineMode(index: Integer): Boolean
// body_size: 55
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementEditMultiLineMode(index: Integer): Boolean */

bool __stdcall GetGUIElementEditMultiLineMode(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a6d00), cVar1 != '\0')) {
    return (bool)*(undefined1 *)(iVar3 + 0x28c);
  }
  return false;
}


// ====================================================================== //
// addr:      006775f4
// name:      GetGUIElementEnabled
// signature: DWS-native: function GetGUIElementEnabled(index: Integer): Boolean
// body_size: 68
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementEnabled(index: Integer): Boolean */

bool __stdcall GetGUIElementEnabled(int index)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  undefined1 unaff_BL;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) != 0) {
    uVar3 = GetDMScriptRoot();
    iVar2 = FUN_007061c8(uVar3,index);
    if ((iVar2 != 0) && (cVar1 = FUN_0040470c(iVar2,&PTR_FUN_0057d538), cVar1 != '\0')) {
      return (bool)*(undefined1 *)(iVar2 + 0x284);
    }
    unaff_BL = 0;
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00678728
// name:      GetGUIElementFadeStarted
// signature: DWS-native: function GetGUIElementFadeStarted(index: Integer): Boolean
// body_size: 55
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementFadeStarted(index: Integer): Boolean */

bool __stdcall GetGUIElementFadeStarted(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850), cVar1 != '\0')) {
    return (bool)*(undefined1 *)(iVar3 + 0x248);
  }
  return false;
}


// ====================================================================== //
// addr:      0067889c
// name:      GetGUIElementFocusedByHandle
// signature: DWS-native: function GetGUIElementFocusedByHandle(aindex: Integer): Boolean
// body_size: 33
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_0086a1cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementFocusedByHandle(aindex: Integer): Boolean */

bool __stdcall GetGUIElementFocusedByHandle(int aindex)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0086a1cc();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006758dc
// name:      GetGUIElementFont
// signature: DWS-native: function GetGUIElementFont(index: Integer): String
// body_size: 80
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00405454, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementFont(index: Integer): String */

char * __stdcall GetGUIElementFont(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,in_stack_00000008);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867480), cVar1 != '\0')) {
    pcVar4 = (char *)FUN_00405454(index,*(undefined4 *)(iVar3 + 0x1bc));
    return pcVar4;
  }
  pcVar4 = (char *)FUN_00405454(index,*(undefined4 *)PTR_DAT_008fc930);
  return pcVar4;
}


// ====================================================================== //
// addr:      006777e0
// name:      GetGUIElementFontHeight
// signature: DWS-native: function GetGUIElementFontHeight(const fontname: String): Integer
// body_size: 106
// callers (0): (none)
// callees (6): FUN_004a6a5c, FUN_005a4734, FUN_005a4e78, FUN_005a566c, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementFontHeight(const fontname: String): Integer */

int __stdcall GetGUIElementFontHeight(char *fontname)

{
  int iVar1;
  int iVar2;
  
  iVar2 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005a4734(*(undefined4 *)(iVar1 + 0x26c),fontname);
  if (iVar1 == 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_005a566c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x100),fontname);
    if (iVar1 != 0) {
      FUN_005a4e78(iVar1);
      iVar2 = FUN_004a6a5c();
    }
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar1 + 0xc) + 0x48);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0067cb20
// name:      GetGUIElementFontTextFormatRect
// signature: DWS-native: procedure GetGUIElementFontTextFormatRect(const fontname, text: String; var width: Integer; var height: Integer)
// body_size: 161
// callers (0): (none)
// callees (8): FUN_004a6a5c, FUN_0053c558, FUN_0053f068, FUN_005a4734, FUN_005a4e78, FUN_005a566c, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementFontTextFormatRect(const fontname, text: String; var width:
   Integer; var height: Integer) */

void __stdcall GetGUIElementFontTextFormatRect(char *fontname,char *text,int *width,int *height)

{
  int iVar1;
  undefined4 uVar2;
  undefined1 *puVar3;
  undefined1 local_c [4];
  undefined1 local_8 [4];
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005a4734(*(undefined4 *)(iVar1 + 0x26c),fontname);
  if (iVar1 == 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_005a566c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x100),fontname);
    if (iVar1 == 0) {
      *width = 0;
      *height = 0;
    }
    else {
      puVar3 = local_c;
      uVar2 = FUN_005a4e78(iVar1);
      FUN_0053f068(uVar2,text,local_8,puVar3);
      iVar1 = FUN_004a6a5c();
      *width = iVar1;
      iVar1 = FUN_004a6a5c();
      *height = iVar1;
    }
  }
  else {
    FUN_0053c558(*(undefined4 *)(iVar1 + 0xc),text,width,1,height);
  }
  return;
}


// ====================================================================== //
// addr:      00677638
// name:      GetGUIElementFontTextRect
// signature: DWS-native: procedure GetGUIElementFontTextRect(const fontname: String; const text: String; var width: Integer; var height: Integer)
// body_size: 161
// callers (0): (none)
// callees (8): FUN_004a6a5c, FUN_0053c558, FUN_0053f068, FUN_005a4734, FUN_005a4e78, FUN_005a566c, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementFontTextRect(const fontname: String; const text: String; var
   width: Integer; var height: Integer) */

void __stdcall GetGUIElementFontTextRect(char *fontname,char *text,int *width,int *height)

{
  int iVar1;
  undefined4 uVar2;
  undefined1 *puVar3;
  undefined1 local_c [4];
  undefined1 local_8 [4];
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005a4734(*(undefined4 *)(iVar1 + 0x26c),fontname);
  if (iVar1 == 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_005a566c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x100),fontname);
    if (iVar1 == 0) {
      *width = 0;
      *height = 0;
    }
    else {
      puVar3 = local_c;
      uVar2 = FUN_005a4e78(iVar1);
      FUN_0053f068(uVar2,text,local_8,puVar3);
      iVar1 = FUN_004a6a5c();
      *width = iVar1;
      iVar1 = FUN_004a6a5c();
      *height = iVar1;
    }
  }
  else {
    FUN_0053c558(*(undefined4 *)(iVar1 + 0xc),text,width,0,height);
  }
  return;
}


// ====================================================================== //
// addr:      0067cbc4
// name:      GetGUIElementFontWideTextFormatRect
// signature: DWS-native: procedure GetGUIElementFontWideTextFormatRect(const fontname: String; arg: Integer; var width: Integer; var height: Integer)
// body_size: 243
// callers (0): (none)
// callees (11): FUN_00405400, FUN_00405688, FUN_004a6a5c, FUN_004a6e54, FUN_0053c558, FUN_0053eedc, FUN_005a4734, FUN_005a4e78, ... +3 more
// ====================================================================== //


/* DWS-native: procedure GetGUIElementFontWideTextFormatRect(const fontname: String; arg: Integer;
   var width: Integer; var height: Integer) */

void __stdcall GetGUIElementFontWideTextFormatRect(char *fontname,int arg,int *width,int *height)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  int *in_FS_OFFSET;
  undefined4 uVar4;
  int *piStack_2c;
  int iStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  undefined4 local_10;
  int local_c;
  undefined1 local_8 [4];
  
  puStack_20 = &stack0xfffffffc;
  local_10 = 0;
  puStack_24 = &LAB_0067ccb7;
  iStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_28;
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  iVar2 = FUN_005a4734(*(undefined4 *)(iVar2 + 0x26c),fontname);
  iVar3 = FUN_004a6e54(arg,0,0xff);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    piStack_2c = (int *)0x67cc55;
    iVar2 = FUN_005a566c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x100),fontname);
    if (iVar2 == 0) {
      *width = 0;
      *height = 0;
    }
    else {
      piStack_2c = &local_c;
      uVar4 = FUN_005a4e78(iVar2);
      FUN_0053eedc(uVar4,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar3 * 4),local_8);
      iVar2 = FUN_004a6a5c();
      *width = iVar2;
      iVar2 = FUN_004a6a5c();
      *height = iVar2;
    }
  }
  else {
    piStack_2c = height;
    uVar4 = 1;
    FUN_00405688(&local_10,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar3 * 4));
    FUN_0053c558(*(undefined4 *)(iVar2 + 0xc),local_10,width,uVar4);
  }
  puVar1 = puStack_24;
  *in_FS_OFFSET = (int)piStack_2c;
  puStack_24 = &LAB_0067ccbe;
  iStack_28 = 0x67ccb6;
  FUN_00405400(&local_10,piStack_2c,puVar1);
  return;
}


// ====================================================================== //
// addr:      006776dc
// name:      GetGUIElementFontWideTextRect
// signature: DWS-native: procedure GetGUIElementFontWideTextRect(const fontname: String; arg: Integer; var width: Integer; var height: Integer)
// body_size: 243
// callers (0): (none)
// callees (11): FUN_00405400, FUN_00405688, FUN_004a6a5c, FUN_004a6e54, FUN_0053c558, FUN_0053eedc, FUN_005a4734, FUN_005a4e78, ... +3 more
// ====================================================================== //


/* DWS-native: procedure GetGUIElementFontWideTextRect(const fontname: String; arg: Integer; var
   width: Integer; var height: Integer) */

void __stdcall GetGUIElementFontWideTextRect(char *fontname,int arg,int *width,int *height)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  int *in_FS_OFFSET;
  undefined4 uVar4;
  int *piStack_2c;
  int iStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  undefined4 local_10;
  int local_c;
  undefined1 local_8 [4];
  
  puStack_20 = &stack0xfffffffc;
  local_10 = 0;
  puStack_24 = &LAB_006777cf;
  iStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_28;
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  iVar2 = FUN_005a4734(*(undefined4 *)(iVar2 + 0x26c),fontname);
  iVar3 = FUN_004a6e54(arg,0,0xff);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    piStack_2c = (int *)0x67776d;
    iVar2 = FUN_005a566c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x100),fontname);
    if (iVar2 == 0) {
      *width = 0;
      *height = 0;
    }
    else {
      piStack_2c = &local_c;
      uVar4 = FUN_005a4e78(iVar2);
      FUN_0053eedc(uVar4,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar3 * 4),local_8);
      iVar2 = FUN_004a6a5c();
      *width = iVar2;
      iVar2 = FUN_004a6a5c();
      *height = iVar2;
    }
  }
  else {
    piStack_2c = height;
    uVar4 = 0;
    FUN_00405688(&local_10,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar3 * 4));
    FUN_0053c558(*(undefined4 *)(iVar2 + 0xc),local_10,width,uVar4);
  }
  puVar1 = puStack_24;
  *in_FS_OFFSET = (int)piStack_2c;
  puStack_24 = &LAB_006777d6;
  iStack_28 = 0x6777ce;
  FUN_00405400(&local_10,piStack_2c,puVar1);
  return;
}


// ====================================================================== //
// addr:      0067465c
// name:      GetGUIElementHAlign
// signature: DWS-native: function GetGUIElementHAlign(index: Integer): String
// body_size: 63
// callers (0): (none)
// callees (4): FUN_00405454, FUN_007061c8, FUN_00846f04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementHAlign(index: Integer): String */

char * __stdcall GetGUIElementHAlign(int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405454(index,*(undefined4 *)PTR_DAT_008fc930);
  }
  else {
    pcVar3 = (char *)FUN_00846f04(*(undefined1 *)(iVar2 + 0xb5),index);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006783d0
// name:      GetGUIElementHScroll
// signature: DWS-native: function GetGUIElementHScroll(index: Integer): Integer
// body_size: 56
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005a9d1c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementHScroll(index: Integer): Integer */

int __stdcall GetGUIElementHScroll(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a8e74), cVar1 != '\0')) {
    iVar3 = FUN_005a9d1c(iVar3);
    return iVar3;
  }
  return 0;
}


// ====================================================================== //
// addr:      00674f9c
// name:      GetGUIElementHeight
// signature: DWS-native: function GetGUIElementHeight(index: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementHeight(index: Integer): Integer */

int __stdcall GetGUIElementHeight(int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xa4);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00676b5c
// name:      GetGUIElementHint
// signature: DWS-native: function GetGUIElementHint(index: Integer): String
// body_size: 89
// callers (0): (none)
// callees (3): FUN_00405454, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementHint(index: Integer): String */

char * __stdcall GetGUIElementHint(int index)

{
  undefined4 uVar1;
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
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    FUN_00405454(index,*(undefined4 *)PTR_DAT_008fc930);
  }
  else {
    FUN_00405454(index,*(undefined4 *)(iVar2 + 0x17c));
  }
  *in_FS_OFFSET = uStack_1c;
  return (char *)0x0;
}


// ====================================================================== //
// addr:      00677e64
// name:      GetGUIElementHoverEnabled
// signature: DWS-native: function GetGUIElementHoverEnabled(index: Integer): Boolean
// body_size: 55
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementHoverEnabled(index: Integer): Boolean */

bool __stdcall GetGUIElementHoverEnabled(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_0057d538), cVar1 != '\0')) {
    return (bool)*(undefined1 *)(iVar3 + 0x2a4);
  }
  return false;
}


// ====================================================================== //
// addr:      006743ac
// name:      GetGUIElementIndexByNameParent
// signature: DWS-native: function GetGUIElementIndexByNameParent(const elementname: String; parent: Integer): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_00869d10, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementIndexByNameParent(const elementname: String; parent: Integer):
   Integer */

int __stdcall GetGUIElementIndexByNameParent(char *elementname,int parent)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,parent);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00869d10(iVar2,elementname);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00674ab4
// name:      GetGUIElementInstanced
// signature: DWS-native: function GetGUIElementInstanced(index: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementInstanced(index: Integer): Boolean */

bool __stdcall GetGUIElementInstanced(int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x100);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0067502c
// name:      GetGUIElementLogicHeight
// signature: DWS-native: function GetGUIElementLogicHeight(index: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementLogicHeight(index: Integer): Integer */

int __stdcall GetGUIElementLogicHeight(int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xac);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00675008
// name:      GetGUIElementLogicWidth
// signature: DWS-native: function GetGUIElementLogicWidth(index: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementLogicWidth(index: Integer): Integer */

int __stdcall GetGUIElementLogicWidth(int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xa8);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00677138
// name:      GetGUIElementMaterial
// signature: DWS-native: function GetGUIElementMaterial(index: Integer): String
// body_size: 76
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00405454, FUN_007061c8, FUN_0086c89c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementMaterial(index: Integer): String */

char * __stdcall GetGUIElementMaterial(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,in_stack_00000008);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850), cVar1 != '\0')) {
    pcVar4 = (char *)FUN_0086c89c(iVar3,index);
    return pcVar4;
  }
  pcVar4 = (char *)FUN_00405454(index,*(undefined4 *)PTR_DAT_008fc930);
  return pcVar4;
}


// ====================================================================== //
// addr:      00674400
// name:      GetGUIElementNameByIndex
// signature: DWS-native: function GetGUIElementNameByIndex(index: Integer): String
// body_size: 63
// callers (0): (none)
// callees (3): FUN_00405454, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementNameByIndex(index: Integer): String */

char * __stdcall GetGUIElementNameByIndex(int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405454(index,*(undefined4 *)PTR_DAT_008fc930);
  }
  else {
    pcVar3 = (char *)FUN_00405454(index,*(undefined4 *)(iVar2 + 0x174));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006741bc
// name:      GetGUIElementParentByIndex
// signature: DWS-native: function GetGUIElementParentByIndex(aindex: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementParentByIndex(aindex: Integer): Integer */

int __stdcall GetGUIElementParentByIndex(int aindex)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,aindex);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x58);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00674440
// name:      GetGUIElementPositionX
// signature: DWS-native: function GetGUIElementPositionX(index: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementPositionX(index: Integer): Integer */

int __stdcall GetGUIElementPositionX(int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xb8);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00674464
// name:      GetGUIElementPositionY
// signature: DWS-native: function GetGUIElementPositionY(index: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementPositionY(index: Integer): Integer */

int __stdcall GetGUIElementPositionY(int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xbc);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00675880
// name:      GetGUIElementPressState
// signature: DWS-native: function GetGUIElementPressState(index: Integer): String
// body_size: 43
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_007708e8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementPressState(index: Integer): String */

char * __stdcall GetGUIElementPressState(int index)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  uVar1 = FUN_007061c8(uVar1,in_stack_00000008);
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  pcVar4 = (char *)FUN_007708e8(uVar3,uVar1,index);
  return pcVar4;
}


// ====================================================================== //
// addr:      0067452c
// name:      GetGUIElementScale
// signature: DWS-native: procedure GetGUIElementScale(index: Integer; var x: Float; var y: Float)
// body_size: 64
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementScale(index: Integer; var x: Float; var y: Float) */

void __stdcall GetGUIElementScale(int index,float *x,float *y)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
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


// ====================================================================== //
// addr:      0067456c
// name:      GetGUIElementScaleX
// signature: DWS-native: function GetGUIElementScaleX(index: Integer): Float
// body_size: 47
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementScaleX(index: Integer): Float */

float __stdcall GetGUIElementScaleX(int index)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x50) + 0x1c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0067459c
// name:      GetGUIElementScaleY
// signature: DWS-native: function GetGUIElementScaleY(index: Integer): Float
// body_size: 47
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementScaleY(index: Integer): Float */

float __stdcall GetGUIElementScaleY(int index)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x50) + 0x20);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0067856c
// name:      GetGUIElementScrollButtonIndex
// signature: DWS-native: function GetGUIElementScrollButtonIndex(wndindex: Integer; buttonid: Integer): Integer
// body_size: 138
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementScrollButtonIndex(wndindex: Integer; buttonid: Integer):
   Integer */

int __stdcall GetGUIElementScrollButtonIndex(int wndindex,int buttonid)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,wndindex);
  if ((iVar3 == 0) || (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a8e74), cVar1 == '\0')) {
    if ((iVar3 == 0) || (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a7d0c), cVar1 == '\0')) {
      iVar3 = 0;
    }
    else if (buttonid == 0) {
      iVar3 = *(int *)(iVar3 + 0x270);
    }
    else if (buttonid == 1) {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
    else if (buttonid == 2) {
      iVar3 = *(int *)(iVar3 + 0x26c);
    }
    else {
      iVar3 = 0;
    }
  }
  else {
    switch(buttonid) {
    case 0:
      iVar3 = FUN_005a9d1c(iVar3);
      iVar3 = *(int *)(iVar3 + 0x270);
      break;
    case 1:
      iVar3 = FUN_005a9d1c(iVar3);
      iVar3 = *(int *)(iVar3 + 0x268);
      break;
    case 2:
      iVar3 = FUN_005a9d1c(iVar3);
      iVar3 = *(int *)(iVar3 + 0x26c);
      break;
    case 3:
      iVar3 = func_0x005a9d8c(iVar3);
      iVar3 = *(int *)(iVar3 + 0x270);
      break;
    case 4:
      iVar3 = func_0x005a9d8c(iVar3);
      iVar3 = *(int *)(iVar3 + 0x268);
      break;
    case 5:
      iVar3 = func_0x005a9d8c(iVar3);
      iVar3 = *(int *)(iVar3 + 0x26c);
      break;
    default:
      iVar3 = 0;
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      0067721c
// name:      GetGUIElementStateHoverMaterial
// signature: DWS-native: function GetGUIElementStateHoverMaterial(index: Integer): String
// body_size: 80
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00405454, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementStateHoverMaterial(index: Integer): String */

char * __stdcall GetGUIElementStateHoverMaterial(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,in_stack_00000008);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a6d00), cVar1 != '\0')) {
    pcVar4 = (char *)FUN_00405454(index,*(undefined4 *)(iVar3 + 0x26c));
    return pcVar4;
  }
  pcVar4 = (char *)FUN_00405454(index,*(undefined4 *)PTR_DAT_008fc930);
  return pcVar4;
}


// ====================================================================== //
// addr:      006771cc
// name:      GetGUIElementStateNormalMaterial
// signature: DWS-native: function GetGUIElementStateNormalMaterial(index: Integer): String
// body_size: 80
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00405454, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementStateNormalMaterial(index: Integer): String */

char * __stdcall GetGUIElementStateNormalMaterial(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,in_stack_00000008);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a6d00), cVar1 != '\0')) {
    pcVar4 = (char *)FUN_00405454(index,*(undefined4 *)(iVar3 + 0x268));
    return pcVar4;
  }
  pcVar4 = (char *)FUN_00405454(index,*(undefined4 *)PTR_DAT_008fc930);
  return pcVar4;
}


// ====================================================================== //
// addr:      00676b1c
// name:      GetGUIElementStringTag
// signature: DWS-native: function GetGUIElementStringTag(index: Integer): String
// body_size: 63
// callers (0): (none)
// callees (3): FUN_00405454, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementStringTag(index: Integer): String */

char * __stdcall GetGUIElementStringTag(int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405454(index,*(undefined4 *)PTR_DAT_008fc930);
  }
  else {
    pcVar3 = (char *)FUN_00405454(index,*(undefined4 *)(iVar2 + 0xfc));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00676ad0
// name:      GetGUIElementTag
// signature: DWS-native: function GetGUIElementTag(index: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementTag(index: Integer): Integer */

int __stdcall GetGUIElementTag(int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xc);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00675a18
// name:      GetGUIElementText
// signature: DWS-native: function GetGUIElementText(index: Integer): String
// body_size: 67
// callers (0): (none)
// callees (3): FUN_00405454, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementText(index: Integer): String */

char * __stdcall GetGUIElementText(int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,in_stack_00000008);
  if ((iVar2 == 0) || (iVar2 == 0)) {
    pcVar3 = (char *)FUN_00405454(index,*(undefined4 *)PTR_DAT_008fc930);
  }
  else {
    pcVar3 = (char *)FUN_00405454(index,*(undefined4 *)(iVar2 + 0x1c0));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0067478c
// name:      GetGUIElementTextAlign
// signature: DWS-native: procedure GetGUIElementTextAlign(index: Integer; var halign: String; var valign: String; var xoffset: Integer; var yoffset: Integer)
// body_size: 210
// callers (0): (none)
// callees (7): FUN_0040470c, FUN_00405424, FUN_00405454, FUN_007061c8, FUN_00846ecc, FUN_00846f04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementTextAlign(index: Integer; var halign: String; var valign:
   String; var xoffset: Integer; var yoffset: Integer) */

void __stdcall
GetGUIElementTextAlign(int index,char **halign,char **valign,int *xoffset,int *yoffset)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_20 = &LAB_0067485e;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007061c8(uVar3,index);
  if (iVar4 != 0) {
    cVar2 = FUN_0040470c(iVar4,&PTR_FUN_00867480);
    if (cVar2 != '\0') {
      FUN_00846f04(*(undefined1 *)(iVar4 + 0x189),&local_8);
      FUN_00405454(halign,local_8);
      FUN_00846ecc(*(undefined1 *)(iVar4 + 0x188),&local_c);
      FUN_00405454(valign,local_c);
      *xoffset = *(int *)(iVar4 + 0x18c);
      *yoffset = *(int *)(iVar4 + 400);
      goto LAB_00674843;
    }
  }
  FUN_00405454(halign,*(undefined4 *)PTR_DAT_008fc930);
  FUN_00405454(valign,*(undefined4 *)PTR_DAT_008fc930);
  *xoffset = 0;
  *yoffset = 0;
LAB_00674843:
  puVar1 = puStack_1c;
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_00674865;
  puStack_20 = (undefined1 *)0x67485d;
  FUN_00405424(&local_c,2,puVar1);
  return;
}


// ====================================================================== //
// addr:      0067d1e8
// name:      GetGUIElementTextFormatted
// signature: DWS-native: function GetGUIElementTextFormatted(index: Integer): Boolean
// body_size: 55
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementTextFormatted(index: Integer): Boolean */

bool __stdcall GetGUIElementTextFormatted(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867480), cVar1 != '\0')) {
    return (bool)*(undefined1 *)(iVar3 + 0x1c9);
  }
  return false;
}


// ====================================================================== //
// addr:      00675b00
// name:      GetGUIElementTextRect
// signature: DWS-native: function GetGUIElementTextRect(index: Integer; const text: String; var width: Integer; var height: Integer): Boolean
// body_size: 68
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementTextRect(index: Integer; const text: String; var width:
   Integer; var height: Integer): Boolean */

bool __stdcall GetGUIElementTextRect(int index,char *text,int *width,int *height)

{
  bool bVar1;
  undefined4 uVar2;
  int *piVar3;
  
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_007061c8(uVar2,index);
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


// ====================================================================== //
// addr:      0067532c
// name:      GetGUIElementTileScales
// signature: DWS-native: procedure GetGUIElementTileScales(index: Integer; var x: Float; var y: Float)
// body_size: 69
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementTileScales(index: Integer; var x: Float; var y: Float) */

void __stdcall GetGUIElementTileScales(int index,float *x,float *y)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      *x = *(float *)(iVar3 + 0x254);
      *y = *(float *)(iVar3 + 600);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006743d8
// name:      GetGUIElementTopIndexByName
// signature: DWS-native: function GetGUIElementTopIndexByName(const elementname: String): Integer
// body_size: 40
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00869d10, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementTopIndexByName(const elementname: String): Integer */

int __stdcall GetGUIElementTopIndexByName(char *elementname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00869d10(*(undefined4 *)(iVar1 + 0x2b0),elementname);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  return iVar1;
}


// ====================================================================== //
// addr:      00678828
// name:      GetGUIElementUnderMouse
// signature: DWS-native: function GetGUIElementUnderMouse:Integer
// body_size: 19
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0076fe78, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementUnderMouse:Integer */

int __stdcall GetGUIElementUnderMouse(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_0076fe78();
  return iVar1;
}


// ====================================================================== //
// addr:      00675d24
// name:      GetGUIElementUseUserColor
// signature: DWS-native: function GetGUIElementUseUserColor(const index: Integer): Boolean
// body_size: 55
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementUseUserColor(const index: Integer): Boolean */

bool __stdcall GetGUIElementUseUserColor(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850), cVar1 != '\0')) {
    return (bool)*(undefined1 *)(iVar3 + 0xe0);
  }
  return false;
}


// ====================================================================== //
// addr:      00675cb8
// name:      GetGUIElementUserBlend
// signature: DWS-native: function GetGUIElementUserBlend(index: Integer): Float
// body_size: 51
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementUserBlend(index: Integer): Float */

float __stdcall GetGUIElementUserBlend(int index)

{
  undefined4 uVar1;
  float fVar2;
  
  uVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_007061c8(uVar1,index);
  if ((fVar2 != 0.0) && (fVar2 != 0.0)) {
    fVar2 = *(float *)((int)fVar2 + 0xdc);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00675db4
// name:      GetGUIElementUserColor
// signature: DWS-native: procedure GetGUIElementUserColor(const index: Integer; var r, g, b, a: Float)
// body_size: 91
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementUserColor(const index: Integer; var r, g, b, a: Float) */

void __stdcall GetGUIElementUserColor(int index,float *r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      *r = *(float *)(iVar3 + 0xe4);
      *(undefined4 *)g = *(undefined4 *)(iVar3 + 0xe8);
      *(undefined4 *)b = *(undefined4 *)(iVar3 + 0xec);
      *(undefined4 *)a = *(undefined4 *)(iVar3 + 0xf0);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067461c
// name:      GetGUIElementVAlign
// signature: DWS-native: function GetGUIElementVAlign(index: Integer): String
// body_size: 63
// callers (0): (none)
// callees (4): FUN_00405454, FUN_007061c8, FUN_00846ecc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementVAlign(index: Integer): String */

char * __stdcall GetGUIElementVAlign(int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405454(index,*(undefined4 *)PTR_DAT_008fc930);
  }
  else {
    pcVar3 = (char *)FUN_00846ecc(*(undefined1 *)(iVar2 + 0xb4),index);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00678398
// name:      GetGUIElementVScroll
// signature: DWS-native: function GetGUIElementVScroll(index: Integer): Integer
// body_size: 56
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementVScroll(index: Integer): Integer */

int __stdcall GetGUIElementVScroll(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a8e74), cVar1 != '\0')) {
    iVar3 = func_0x005a9d8c(iVar3);
    return iVar3;
  }
  return 0;
}


// ====================================================================== //
// addr:      00674a74
// name:      GetGUIElementVisible
// signature: DWS-native: function GetGUIElementVisible(index: Integer): Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementVisible(index: Integer): Boolean */

bool __stdcall GetGUIElementVisible(int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 100);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00675aa0
// name:      GetGUIElementWideText
// signature: DWS-native: procedure GetGUIElementWideText(index: Integer; atowidearg: Integer)
// body_size: 95
// callers (0): (none)
// callees (5): FUN_00405b84, FUN_00405cf8, FUN_004a6e54, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIElementWideText(index: Integer; atowidearg: Integer) */

void __stdcall GetGUIElementWideText(int index,int atowidearg)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  iVar1 = FUN_004a6e54(atowidearg,0,0xff);
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 == 0) || (iVar3 == 0)) {
    FUN_00405cf8(PTR_DAT_008fc6d8 + iVar1 * 4,*(undefined4 *)PTR_DAT_008fc930);
  }
  else {
    FUN_00405b84(PTR_DAT_008fc6d8 + iVar1 * 4,*(undefined4 *)(iVar3 + 0x1c4));
  }
  return;
}


// ====================================================================== //
// addr:      00675b44
// name:      GetGUIElementWideTextRect
// signature: DWS-native: function GetGUIElementWideTextRect(index: Integer; arg: Integer; var width: Integer; var height: Integer): Boolean
// body_size: 142
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405688, FUN_004a6e54, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementWideTextRect(index: Integer; arg: Integer; var width: Integer;
   var height: Integer): Boolean */

bool __stdcall GetGUIElementWideTextRect(int index,int arg,int *width,int *height)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int *piVar4;
  int iVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  puStack_1c = &LAB_00675bd2;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  uVar3 = GetDMScriptRoot();
  piVar4 = (int *)FUN_007061c8(uVar3,index);
  iVar5 = FUN_004a6e54(arg,0,0xff);
  if ((piVar4 == (int *)0x0) || (piVar4 == (int *)0x0)) {
    *width = 0;
    *height = 0;
  }
  else {
    FUN_00405688(&local_8,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar5 * 4));
    (**(code **)(*piVar4 + 0x150))(piVar4,local_8,width,height);
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00675bd9;
  puStack_1c = (undefined1 *)0x675bd1;
  uVar2 = FUN_00405400(&local_8,uStack_20,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      00674f78
// name:      GetGUIElementWidth
// signature: DWS-native: function GetGUIElementWidth(index: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementWidth(index: Integer): Integer */

int __stdcall GetGUIElementWidth(int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xa0);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00678544
// name:      GetGUIElementZOrder
// signature: DWS-native: function GetGUIElementZOrder(index: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_004cb730, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIElementZOrder(index: Integer): Integer */

int __stdcall GetGUIElementZOrder(int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x58) == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_004cb730();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00674b20
// name:      SetGUIElementAbsScaled
// signature: DWS-native: procedure SetGUIElementAbsScaled(index: Integer; absscaled: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementAbsScaled(index: Integer; absscaled: Boolean) */

void __stdcall SetGUIElementAbsScaled(int index,bool absscaled)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x101) = absscaled;
  }
  return;
}


// ====================================================================== //
// addr:      006746f4
// name:      SetGUIElementAlign
// signature: DWS-native: procedure SetGUIElementAlign(index: Integer; const halign: String; const valign: String)
// body_size: 56
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00846eec, FUN_00846f24, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementAlign(index: Integer; const halign: String; const valign:
   String) */

void __stdcall SetGUIElementAlign(int index,char *halign,char *valign)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    uVar1 = FUN_00846f24(halign);
    *(undefined1 *)(iVar3 + 0xb5) = uVar1;
    uVar1 = FUN_00846eec(valign);
    *(undefined1 *)(iVar3 + 0xb4) = uVar1;
  }
  return;
}


// ====================================================================== //
// addr:      006751d0
// name:      SetGUIElementAllPositionRect
// signature: DWS-native: procedure SetGUIElementAllPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)
// body_size: 96
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementAllPositionRect(index: Integer; x: Integer; y: Integer; width:
   Integer; height: Integer) */

void __stdcall SetGUIElementAllPositionRect(int index,int x,int y,int width,int height)

{
  undefined4 uVar1;
  int *piVar2;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_007061c8(uVar1,index);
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


// ====================================================================== //
// addr:      006750fc
// name:      SetGUIElementAllRect
// signature: DWS-native: procedure SetGUIElementAllRect(index: Integer; width: Integer; height: Integer)
// body_size: 78
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementAllRect(index: Integer; width: Integer; height: Integer) */

void __stdcall SetGUIElementAllRect(int index,int width,int height)

{
  undefined4 uVar1;
  int *piVar2;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_007061c8(uVar1,index);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0xb0))(piVar2,width);
    (**(code **)(*piVar2 + 0xb4))(piVar2,height);
    piVar2[0x28] = piVar2[0x2a];
    piVar2[0x29] = piVar2[0x2b];
  }
  return;
}


// ====================================================================== //
// addr:      00678408
// name:      SetGUIElementAllowScroll
// signature: DWS-native: procedure SetGUIElementAllowScroll(index: Integer; allow: Boolean)
// body_size: 37
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementAllowScroll(index: Integer; allow: Boolean) */

void __stdcall SetGUIElementAllowScroll(int index,bool allow)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if ((iVar2 != 0) && (iVar2 != 0)) {
    *(bool *)(iVar2 + 0xc5) = allow;
  }
  return;
}


// ====================================================================== //
// addr:      00678a28
// name:      SetGUIElementBackgroundCornerOffset
// signature: DWS-native: procedure SetGUIElementBackgroundCornerOffset(aindex: Integer; offset: Integer)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementBackgroundCornerOffset(aindex: Integer; offset: Integer) */

void __stdcall SetGUIElementBackgroundCornerOffset(int aindex,int offset)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f6e70);
    if (cVar1 != '\0') {
      *(int *)(iVar3 + 0x1b0) = offset;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00678914
// name:      SetGUIElementBackgroundMaterial
// signature: DWS-native: procedure SetGUIElementBackgroundMaterial(aindex: Integer; side: Integer; const matname: String)
// body_size: 181
// callers (0): (none)
// callees (12): FUN_0040470c, FUN_005f7ce8, FUN_005f7cf4, FUN_005f7d00, FUN_005f7d0c, FUN_005f7d18, FUN_005f7d24, FUN_005f7d30, ... +4 more
// ====================================================================== //


/* DWS-native: procedure SetGUIElementBackgroundMaterial(aindex: Integer; side: Integer; const
   matname: String) */

void __stdcall SetGUIElementBackgroundMaterial(int aindex,int side,char *matname)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f6e70), cVar1 != '\0')) {
    switch(side) {
    case 0:
      FUN_005f7d3c(iVar3,matname);
      break;
    case 1:
      FUN_005f7d00(iVar3,matname);
      break;
    case 2:
      FUN_005f7d48(iVar3,matname);
      break;
    case 3:
      FUN_005f7d24(iVar3,matname);
      break;
    case 4:
      FUN_005f7ce8(iVar3,matname);
      break;
    case -4:
      FUN_005f7cf4(iVar3,matname);
      break;
    case -3:
      FUN_005f7d18(iVar3,matname);
      break;
    case -2:
      FUN_005f7d30(iVar3,matname);
      break;
    case -1:
      FUN_005f7d0c(iVar3,matname);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006789f0
// name:      SetGUIElementBackgroundSideOffset
// signature: DWS-native: procedure SetGUIElementBackgroundSideOffset(aindex: Integer; offset: Integer)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementBackgroundSideOffset(aindex: Integer; offset: Integer) */

void __stdcall SetGUIElementBackgroundSideOffset(int aindex,int offset)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f6e70);
    if (cVar1 != '\0') {
      *(int *)(iVar3 + 0x1ac) = offset;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00678a60
// name:      SetGUIElementBackgroundTextureOffset
// signature: DWS-native: procedure SetGUIElementBackgroundTextureOffset(aindex: Integer; left, right, top, bottom, tilex, tiley: Float)
// body_size: 122
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_004a2130, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementBackgroundTextureOffset(aindex: Integer; left, right, top,
   bottom, tilex, tiley: Float) */

void __stdcall
SetGUIElementBackgroundTextureOffset
          (int aindex,float left,float right,float top,float bottom,float tilex,float tiley)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f6e70);
    if (cVar1 != '\0') {
      *(float *)(iVar3 + 0x1b4) = left;
      *(float *)(iVar3 + 0x1b8) = right;
      *(float *)(iVar3 + 0x1bc) = top;
      *(float *)(iVar3 + 0x1c0) = bottom;
      FUN_004a2130(&local_c);
      *(undefined4 *)(iVar3 + 0x1c4) = local_c;
      *(undefined4 *)(iVar3 + 0x1c8) = local_8;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00674b44
// name:      SetGUIElementBlink
// signature: DWS-native: procedure SetGUIElementBlink(index: Integer; interval: Float; count: Integer)
// body_size: 48
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_008690c8, FUN_0086911c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementBlink(index: Integer; interval: Float; count: Integer) */

void __stdcall SetGUIElementBlink(int index,float interval,int count)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    FUN_008690c8(iVar2);
    FUN_0086911c(iVar2,count);
  }
  return;
}


// ====================================================================== //
// addr:      00675c3c
// name:      SetGUIElementBlinkColor
// signature: DWS-native: procedure SetGUIElementBlinkColor(index: Integer; r: Float; g: Float; b: Float; a: Float)
// body_size: 87
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_004a21e8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementBlinkColor(index: Integer; r: Float; g: Float; b: Float; a:
   Float) */

void __stdcall SetGUIElementBlinkColor(int index,float r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar6 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867480);
    if (cVar1 != '\0') {
      FUN_004a21e8(&stack0xffffffec);
      puVar4 = (undefined4 *)(iVar3 + 0x1b0 + (uint)bVar6 * -8);
      *(undefined4 *)(iVar3 + 0x1ac) = local_14;
      puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
      *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
      *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
      puVar5[(uint)bVar6 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) +
            ((uint)bVar6 * -2 + 1) * 4);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00674b98
// name:      SetGUIElementBlinkMode
// signature: DWS-native: procedure SetGUIElementBlinkMode(index: Integer; mode: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_00868768, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementBlinkMode(index: Integer; mode: Integer) */

void __stdcall SetGUIElementBlinkMode(int index,int mode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    FUN_00868768(iVar2,mode & 0xff);
  }
  return;
}


// ====================================================================== //
// addr:      00677e9c
// name:      SetGUIElementButtonStyle
// signature: DWS-native: procedure SetGUIElementButtonStyle(index: Integer; const astyle: String)
// body_size: 59
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_0057d950, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementButtonStyle(index: Integer; const astyle: String) */

void __stdcall SetGUIElementButtonStyle(int index,char *astyle)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007061c8(uVar3,index);
  if (iVar4 != 0) {
    cVar1 = FUN_0040470c(iVar4,&PTR_FUN_0057d538);
    if (cVar1 != '\0') {
      uVar2 = FUN_0057d950(astyle);
      *(undefined1 *)(iVar4 + 0x2a5) = uVar2;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00677f28
// name:      SetGUIElementChecked
// signature: DWS-native: procedure SetGUIElementChecked(index: Integer; const avalue: Boolean)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementChecked(index: Integer; const avalue: Boolean) */

void __stdcall SetGUIElementChecked(int index,bool avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_0057d538);
    if (cVar1 != '\0') {
      *(bool *)(iVar3 + 0x2a6) = avalue;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00675be4
// name:      SetGUIElementColor
// signature: DWS-native: procedure SetGUIElementColor(index: Integer; r: Float; g: Float; b: Float; a: Float)
// body_size: 87
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_004a21e8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementColor(index: Integer; r: Float; g: Float; b: Float; a: Float)
    */

void __stdcall SetGUIElementColor(int index,float r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar6 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867480);
    if (cVar1 != '\0') {
      FUN_004a21e8(&stack0xffffffec);
      puVar4 = (undefined4 *)(iVar3 + 0x1a0 + (uint)bVar6 * -8);
      *(undefined4 *)(iVar3 + 0x19c) = local_14;
      puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
      *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
      *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
      puVar5[(uint)bVar6 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) +
            ((uint)bVar6 * -2 + 1) * 4);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067ce84
// name:      SetGUIElementColorAttention
// signature: DWS-native: procedure SetGUIElementColorAttention(index: Integer; r, g, b, a: Float)
// body_size: 87
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_004a21e8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementColorAttention(index: Integer; r, g, b, a: Float) */

void __stdcall SetGUIElementColorAttention(int index,float r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar6 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867480);
    if (cVar1 != '\0') {
      FUN_004a21e8(&stack0xffffffec);
      puVar4 = (undefined4 *)(iVar3 + 0x1d0 + (uint)bVar6 * -8);
      *(undefined4 *)(iVar3 + 0x1cc) = local_14;
      puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
      *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
      *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
      puVar5[(uint)bVar6 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) +
            ((uint)bVar6 * -2 + 1) * 4);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067cf34
// name:      SetGUIElementColorExtraInfo
// signature: DWS-native: procedure SetGUIElementColorExtraInfo(index: Integer; r, g, b, a: Float)
// body_size: 87
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_004a21e8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementColorExtraInfo(index: Integer; r, g, b, a: Float) */

void __stdcall SetGUIElementColorExtraInfo(int index,float r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar6 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867480);
    if (cVar1 != '\0') {
      FUN_004a21e8(&stack0xffffffec);
      puVar4 = (undefined4 *)(iVar3 + 0x1f0 + (uint)bVar6 * -8);
      *(undefined4 *)(iVar3 + 0x1ec) = local_14;
      puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
      *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
      *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
      puVar5[(uint)bVar6 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) +
            ((uint)bVar6 * -2 + 1) * 4);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067cedc
// name:      SetGUIElementColorInfo
// signature: DWS-native: procedure SetGUIElementColorInfo(index: Integer; r, g, b, a: Float)
// body_size: 87
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_004a21e8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementColorInfo(index: Integer; r, g, b, a: Float) */

void __stdcall SetGUIElementColorInfo(int index,float r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar6 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867480);
    if (cVar1 != '\0') {
      FUN_004a21e8(&stack0xffffffec);
      puVar4 = (undefined4 *)(iVar3 + 0x1e0 + (uint)bVar6 * -8);
      *(undefined4 *)(iVar3 + 0x1dc) = local_14;
      puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
      *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
      *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
      puVar5[(uint)bVar6 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) +
            ((uint)bVar6 * -2 + 1) * 4);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067cf8c
// name:      SetGUIElementColorWarning
// signature: DWS-native: procedure SetGUIElementColorWarning(index: Integer; r, g, b, a: Float)
// body_size: 87
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_004a21e8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementColorWarning(index: Integer; r, g, b, a: Float) */

void __stdcall SetGUIElementColorWarning(int index,float r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar6 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867480);
    if (cVar1 != '\0') {
      FUN_004a21e8(&stack0xffffffec);
      puVar4 = (undefined4 *)(iVar3 + 0x200 + (uint)bVar6 * -8);
      *(undefined4 *)(iVar3 + 0x1fc) = local_14;
      puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
      *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
      *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
      puVar5[(uint)bVar6 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) +
            ((uint)bVar6 * -2 + 1) * 4);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00677c34
// name:      SetGUIElementCurrentProperty
// signature: DWS-native: procedure SetGUIElementCurrentProperty(index: Integer; const sprop: String)
// body_size: 154
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_0040be30, FUN_0057efc4, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementCurrentProperty(index: Integer; const sprop: String) */

void __stdcall SetGUIElementCurrentProperty(int index,char *sprop)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_0057d538);
    if (cVar1 != '\0') {
      cVar1 = FUN_0040be30(sprop,"DownProperty");
      if (cVar1 == '\0') {
        cVar1 = FUN_0040be30(sprop,"CheckOnProperty");
        if (cVar1 == '\0') {
          cVar1 = FUN_0040be30(sprop,"UpProperty");
          if (cVar1 == '\0') {
            FUN_0057efc4(iVar3,*(undefined4 *)(iVar3 + 0x274));
          }
          else {
            FUN_0057efc4(iVar3,*(undefined4 *)(iVar3 + 0x270));
          }
        }
        else {
          FUN_0057efc4(iVar3,*(undefined4 *)(iVar3 + 0x26c));
        }
      }
      else {
        FUN_0057efc4(iVar3,*(undefined4 *)(iVar3 + 0x268));
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      00675544
// name:      SetGUIElementCursorByIndex
// signature: DWS-native: procedure SetGUIElementCursorByIndex(index: Integer; cursor: Integer)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementCursorByIndex(index: Integer; cursor: Integer) */

void __stdcall SetGUIElementCursorByIndex(int index,int cursor)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xb0) = cursor;
  }
  return;
}


// ====================================================================== //
// addr:      006754e0
// name:      SetGUIElementCursorByName
// signature: DWS-native: procedure SetGUIElementCursorByName(index: Integer; const cursor: String)
// body_size: 98
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005a6908, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementCursorByName(index: Integer; const cursor: String) */

void __stdcall SetGUIElementCursorByName(int index,char *cursor)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_005a6908(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0xf0),cursor);
    if (iVar4 == 0) {
      uVar2 = 0;
    }
    else {
      uVar2 = *(undefined4 *)(iVar4 + 0xc);
    }
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_0057d538);
    if (cVar1 != '\0') {
      *(undefined4 *)(*(int *)(iVar3 + 0x27c) + 0x1c) = uVar2;
    }
    *(undefined4 *)(iVar3 + 0xb0) = uVar2;
  }
  return;
}


// ====================================================================== //
// addr:      0067665c
// name:      SetGUIElementEditChar
// signature: DWS-native: procedure SetGUIElementEditChar(index: Integer; const editchar: String)
// body_size: 112
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_00405400, FUN_00405498, FUN_004056c0, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementEditChar(index: Integer; const editchar: String) */

void __stdcall SetGUIElementEditChar(int index,char *editchar)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined1 *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (undefined1 *)0x0;
  puStack_14 = &LAB_006766cc;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007061c8(uVar3,index);
  if (iVar4 != 0) {
    cVar2 = FUN_0040470c(iVar4,&PTR_FUN_005a6d00);
    if (cVar2 != '\0') {
      FUN_00405498(&local_8,editchar);
      iVar5 = FUN_004056c0(local_8);
      if (0 < iVar5) {
        *(undefined1 *)(iVar4 + 0x27c) = *local_8;
      }
    }
  }
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006766d3;
  puStack_14 = (undefined1 *)0x6766cb;
  FUN_00405400(&local_8,uStack_18,puVar1);
  return;
}


// ====================================================================== //
// addr:      006766dc
// name:      SetGUIElementEditFilter
// signature: DWS-native: procedure SetGUIElementEditFilter(index: Integer; const editchar: String)
// body_size: 59
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00405454, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementEditFilter(index: Integer; const editchar: String) */

void __stdcall SetGUIElementEditFilter(int index,char *editchar)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a6d00);
    if (cVar1 != '\0') {
      FUN_00405454(iVar3 + 0x284,editchar);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00676718
// name:      SetGUIElementEditMultiLineMode
// signature: DWS-native: procedure SetGUIElementEditMultiLineMode(index: Integer; amode: Boolean)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementEditMultiLineMode(index: Integer; amode: Boolean) */

void __stdcall SetGUIElementEditMultiLineMode(int index,bool amode)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a6d00);
    if (cVar1 != '\0') {
      *(bool *)(iVar3 + 0x28c) = amode;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006775ac
// name:      SetGUIElementEnabled
// signature: DWS-native: procedure SetGUIElementEnabled(index: Integer; value: Boolean)
// body_size: 69
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementEnabled(index: Integer; value: Boolean) */

void __stdcall SetGUIElementEnabled(int index,bool value)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  int *piVar4;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) != 0) {
    uVar3 = GetDMScriptRoot();
    piVar4 = (int *)FUN_007061c8(uVar3,index);
    if (piVar4 != (int *)0x0) {
      cVar1 = FUN_0040470c(piVar4,&PTR_FUN_0057d538);
      if (cVar1 != '\0') {
        (**(code **)(*piVar4 + 0x170))(piVar4,value);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      00676030
// name:      SetGUIElementFadeAutoDestroy
// signature: DWS-native: procedure SetGUIElementFadeAutoDestroy(index: Integer; enabled: Boolean)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementFadeAutoDestroy(index: Integer; enabled: Boolean) */

void __stdcall SetGUIElementFadeAutoDestroy(int index,bool enabled)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      *(bool *)(iVar3 + 0x21c) = enabled;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00675f94
// name:      SetGUIElementFadeCount
// signature: DWS-native: procedure SetGUIElementFadeCount(index: Integer; acount: Integer)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementFadeCount(index: Integer; acount: Integer) */

void __stdcall SetGUIElementFadeCount(int index,int acount)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      *(int *)(iVar3 + 0x224) = acount;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00675e80
// name:      SetGUIElementFadeInEnabled
// signature: DWS-native: procedure SetGUIElementFadeInEnabled(index: Integer; enabled: Boolean)
// body_size: 96
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementFadeInEnabled(index: Integer; enabled: Boolean) */

void __stdcall SetGUIElementFadeInEnabled(int index,bool enabled)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      if (enabled) {
        *(byte *)(iVar3 + 0x214) = *(byte *)(iVar3 + 0x214) | 1;
      }
      else {
        *(byte *)(iVar3 + 0x214) = *(byte *)(iVar3 + 0x214) & 0xfe;
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      00675ee4
// name:      SetGUIElementFadeOutEnabled
// signature: DWS-native: procedure SetGUIElementFadeOutEnabled(index: Integer; enabled: Boolean)
// body_size: 96
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementFadeOutEnabled(index: Integer; enabled: Boolean) */

void __stdcall SetGUIElementFadeOutEnabled(int index,bool enabled)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      if (enabled) {
        *(byte *)(iVar3 + 0x214) = *(byte *)(iVar3 + 0x214) | 2;
      }
      else {
        *(byte *)(iVar3 + 0x214) = *(byte *)(iVar3 + 0x214) & 0xfd;
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      00675f48
// name:      SetGUIElementFadeRecursiveEnabled
// signature: DWS-native: procedure SetGUIElementFadeRecursiveEnabled(index: Integer; enabled: Boolean)
// body_size: 73
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementFadeRecursiveEnabled(index: Integer; enabled: Boolean) */

void __stdcall SetGUIElementFadeRecursiveEnabled(int index,bool enabled)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      if (enabled) {
        *(undefined4 *)(iVar3 + 0x224) = 0xffffffff;
      }
      else {
        *(undefined4 *)(iVar3 + 0x224) = 1;
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      00676068
// name:      SetGUIElementFadeStart
// signature: DWS-native: procedure SetGUIElementFadeStart(index: Integer; enabled: Boolean)
// body_size: 55
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_007061c8, FUN_0086d31c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementFadeStart(index: Integer; enabled: Boolean) */

void __stdcall SetGUIElementFadeStart(int index,bool enabled)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      FUN_0086d31c(iVar3,enabled);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00675e10
// name:      SetGUIElementFadingTimes
// signature: DWS-native: procedure SetGUIElementFadingTimes(index: Integer; fadetime: Float; freezetime: Float)
// body_size: 105
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementFadingTimes(index: Integer; fadetime: Float; freezetime:
   Float) */

void __stdcall SetGUIElementFadingTimes(int index,float fadetime,float freezetime)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      if (0.0 <= fadetime) {
        *(float *)(iVar3 + 0x218) = fadetime;
      }
      if (0.0 <= freezetime) {
        *(float *)(iVar3 + 0x220) = freezetime;
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067885c
// name:      SetGUIElementFocusedHandle
// signature: DWS-native: procedure SetGUIElementFocusedHandle(aindex: Integer)
// body_size: 54
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00867f24, FUN_0086a1d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementFocusedHandle(aindex: Integer) */

void __stdcall SetGUIElementFocusedHandle(int aindex)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,aindex);
  if (iVar2 == 0) {
    iVar2 = FUN_00867f24();
    if (iVar2 != 0) {
      uVar1 = FUN_00867f24();
      FUN_0086a1d8(uVar1,0);
    }
  }
  else {
    FUN_0086a1d8(iVar2,1);
  }
  return;
}


// ====================================================================== //
// addr:      0067592c
// name:      SetGUIElementFont
// signature: DWS-native: procedure SetGUIElementFont(index: Integer; const font: String)
// body_size: 193
// callers (0): (none)
// callees (8): FUN_0040470c, FUN_00405454, FUN_005a4734, FUN_005a4e78, FUN_005a566c, FUN_007061c8, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementFont(index: Integer; const font: String) */

void __stdcall SetGUIElementFont(int index,char *font)

{
  char cVar1;
  undefined4 uVar2;
  int *piVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_007061c8(uVar2,index);
  if (piVar3 != (int *)0x0) {
    cVar1 = FUN_0040470c(piVar3,&PTR_FUN_00867480);
    if (cVar1 != '\0') {
      iVar4 = GetDMScriptRoot();
      iVar4 = FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
      iVar4 = FUN_005a4734(*(undefined4 *)(iVar4 + 0x26c),font);
      if (iVar4 == 0) {
        (**(code **)(*piVar3 + 0x138))(piVar3,0);
        iVar4 = GetDMScriptRoot();
        iVar4 = FUN_005a566c(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x100),font);
        if (iVar4 == 0) {
          (**(code **)(*piVar3 + 0x13c))(piVar3,0);
        }
        else {
          uVar2 = FUN_005a4e78(iVar4);
          (**(code **)(*piVar3 + 0x13c))(piVar3,uVar2);
        }
      }
      else {
        (**(code **)(*piVar3 + 0x138))(piVar3,*(undefined4 *)(iVar4 + 0xc));
      }
      FUN_00405454(piVar3 + 0x6f,font);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067784c
// name:      SetGUIElementFontHeight
// signature: DWS-native: procedure SetGUIElementFontHeight(const fontname: String; const val: Integer)
// body_size: 105
// callers (0): (none)
// callees (6): FUN_00540464, FUN_005a4734, FUN_005a4e78, FUN_005a566c, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementFontHeight(const fontname: String; const val: Integer) */

void __stdcall SetGUIElementFontHeight(char *fontname,int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005a4734(*(undefined4 *)(iVar1 + 0x26c),fontname);
  if (iVar1 == 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_005a566c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x100),fontname);
    if (iVar1 != 0) {
      FUN_005a4e78(iVar1);
      FUN_00540464();
    }
  }
  else {
    *(int *)(*(int *)(iVar1 + 0xc) + 0x48) = val;
  }
  return;
}


// ====================================================================== //
// addr:      00675fcc
// name:      SetGUIElementFreezeEnabled
// signature: DWS-native: procedure SetGUIElementFreezeEnabled(index: Integer; enabled: Boolean)
// body_size: 96
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementFreezeEnabled(index: Integer; enabled: Boolean) */

void __stdcall SetGUIElementFreezeEnabled(int index,bool enabled)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      if (enabled) {
        *(byte *)(iVar3 + 0x214) = *(byte *)(iVar3 + 0x214) | 4;
      }
      else {
        *(byte *)(iVar3 + 0x214) = *(byte *)(iVar3 + 0x214) & 0xfb;
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006746c8
// name:      SetGUIElementHAlign
// signature: DWS-native: procedure SetGUIElementHAlign(index: Integer; const halign: String)
// body_size: 42
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_00846f24, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementHAlign(index: Integer; const halign: String) */

void __stdcall SetGUIElementHAlign(int index,char *halign)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    uVar1 = FUN_00846f24(halign);
    *(undefined1 *)(iVar3 + 0xb5) = uVar1;
  }
  return;
}


// ====================================================================== //
// addr:      00674fe4
// name:      SetGUIElementHeight
// signature: DWS-native: procedure SetGUIElementHeight(index: Integer; height: Integer)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementHeight(index: Integer; height: Integer) */

void __stdcall SetGUIElementHeight(int index,int height)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xa4) = height;
  }
  return;
}


// ====================================================================== //
// addr:      00676bc0
// name:      SetGUIElementHint
// signature: DWS-native: procedure SetGUIElementHint(index: Integer; const hint: String)
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00405454, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementHint(index: Integer; const hint: String) */

void __stdcall SetGUIElementHint(int index,char *hint)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x17c,hint);
  }
  return;
}


// ====================================================================== //
// addr:      00677bfc
// name:      SetGUIElementHoverEnabled
// signature: DWS-native: procedure SetGUIElementHoverEnabled(index: Integer; value: Boolean)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementHoverEnabled(index: Integer; value: Boolean) */

void __stdcall SetGUIElementHoverEnabled(int index,bool value)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_0057d538);
    if (cVar1 != '\0') {
      *(bool *)(iVar3 + 0x2a4) = value;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00674ad8
// name:      SetGUIElementInstanced
// signature: DWS-native: procedure SetGUIElementInstanced(index: Integer; instanced: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementInstanced(index: Integer; instanced: Boolean) */

void __stdcall SetGUIElementInstanced(int index,bool instanced)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x100) = instanced;
  }
  return;
}


// ====================================================================== //
// addr:      00675074
// name:      SetGUIElementLogicHeight
// signature: DWS-native: procedure SetGUIElementLogicHeight(index: Integer; height: Integer)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementLogicHeight(index: Integer; height: Integer) */

void __stdcall SetGUIElementLogicHeight(int index,int height)

{
  undefined4 uVar1;
  int *piVar2;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_007061c8(uVar1,index);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0xb4))(piVar2,height);
  }
  return;
}


// ====================================================================== //
// addr:      00675188
// name:      SetGUIElementLogicPositionRect
// signature: DWS-native: procedure SetGUIElementLogicPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)
// body_size: 72
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementLogicPositionRect(index: Integer; x: Integer; y: Integer;
   width: Integer; height: Integer) */

void __stdcall SetGUIElementLogicPositionRect(int index,int x,int y,int width,int height)

{
  undefined4 uVar1;
  int *piVar2;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_007061c8(uVar1,index);
  if (piVar2 != (int *)0x0) {
    piVar2[0x2e] = x;
    piVar2[0x2f] = y;
    (**(code **)(*piVar2 + 0xb0))(piVar2,width);
    (**(code **)(*piVar2 + 0xb4))(piVar2,height);
  }
  return;
}


// ====================================================================== //
// addr:      006750c4
// name:      SetGUIElementLogicRect
// signature: DWS-native: procedure SetGUIElementLogicRect(index: Integer; width: Integer; height: Integer)
// body_size: 54
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementLogicRect(index: Integer; width: Integer; height: Integer) */

void __stdcall SetGUIElementLogicRect(int index,int width,int height)

{
  undefined4 uVar1;
  int *piVar2;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_007061c8(uVar1,index);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0xb0))(piVar2,width);
    (**(code **)(*piVar2 + 0xb4))(piVar2,height);
  }
  return;
}


// ====================================================================== //
// addr:      00675050
// name:      SetGUIElementLogicWidth
// signature: DWS-native: procedure SetGUIElementLogicWidth(index: Integer; width: Integer)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementLogicWidth(index: Integer; width: Integer) */

void __stdcall SetGUIElementLogicWidth(int index,int width)

{
  undefined4 uVar1;
  int *piVar2;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_007061c8(uVar1,index);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0xb0))(piVar2,width);
  }
  return;
}


// ====================================================================== //
// addr:      006770fc
// name:      SetGUIElementMaterial
// signature: DWS-native: procedure SetGUIElementMaterial(index: Integer; const material: String)
// body_size: 58
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementMaterial(index: Integer; const material: String) */

void __stdcall SetGUIElementMaterial(int index,char *material)

{
  char cVar1;
  undefined4 uVar2;
  int *piVar3;
  
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_007061c8(uVar2,index);
  if (piVar3 != (int *)0x0) {
    cVar1 = FUN_0040470c(piVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      (**(code **)(*piVar3 + 0x158))(piVar3,material);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067726c
// name:      SetGUIElementMaterialOffset
// signature: DWS-native: procedure SetGUIElementMaterialOffset(index: Integer; offsx, offsy: Integer)
// body_size: 65
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementMaterialOffset(index: Integer; offsx, offsy: Integer) */

void __stdcall SetGUIElementMaterialOffset(int index,int offsx,int offsy)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      *(int *)(iVar3 + 0x25c) = offsx;
      *(int *)(iVar3 + 0x260) = offsy;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00676788
// name:      SetGUIElementMaxTextLength
// signature: DWS-native: procedure SetGUIElementMaxTextLength(index: Integer; maxlen: Integer)
// body_size: 55
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005a7acc, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementMaxTextLength(index: Integer; maxlen: Integer) */

void __stdcall SetGUIElementMaxTextLength(int index,int maxlen)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a6d00);
    if (cVar1 != '\0') {
      FUN_005a7acc(iVar3,maxlen);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006784c8
// name:      SetGUIElementName
// signature: DWS-native: procedure SetGUIElementName(index: Integer; const name: String)
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00405454, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementName(index: Integer; const name: String) */

void __stdcall SetGUIElementName(int index,char *name)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x174,name);
  }
  return;
}


// ====================================================================== //
// addr:      006744d0
// name:      SetGUIElementPosition
// signature: DWS-native: procedure SetGUIElementPosition(index: Integer; x: Integer; y: Integer)
// body_size: 42
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementPosition(index: Integer; x: Integer; y: Integer) */

void __stdcall SetGUIElementPosition(int index,int x,int y)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xb8) = x;
    *(int *)(iVar2 + 0xbc) = y;
  }
  return;
}


// ====================================================================== //
// addr:      0067514c
// name:      SetGUIElementPositionRect
// signature: DWS-native: procedure SetGUIElementPositionRect(index: Integer; x: Integer; y: Integer; width: Integer; height: Integer)
// body_size: 60
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementPositionRect(index: Integer; x: Integer; y: Integer; width:
   Integer; height: Integer) */

void __stdcall SetGUIElementPositionRect(int index,int x,int y,int width,int height)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xb8) = x;
    *(int *)(iVar2 + 0xbc) = y;
    *(int *)(iVar2 + 0xa0) = width;
    *(int *)(iVar2 + 0xa4) = height;
  }
  return;
}


// ====================================================================== //
// addr:      00674488
// name:      SetGUIElementPositionX
// signature: DWS-native: procedure SetGUIElementPositionX(index: Integer; x: Integer)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementPositionX(index: Integer; x: Integer) */

void __stdcall SetGUIElementPositionX(int index,int x)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xb8) = x;
  }
  return;
}


// ====================================================================== //
// addr:      006744ac
// name:      SetGUIElementPositionY
// signature: DWS-native: procedure SetGUIElementPositionY(index: Integer; y: Integer)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementPositionY(index: Integer; y: Integer) */

void __stdcall SetGUIElementPositionY(int index,int y)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xbc) = y;
  }
  return;
}


// ====================================================================== //
// addr:      00675854
// name:      SetGUIElementPressState
// signature: DWS-native: procedure SetGUIElementPressState(index: Integer; const statename: String)
// body_size: 43
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_007708b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementPressState(index: Integer; const statename: String) */

void __stdcall SetGUIElementPressState(int index,char *statename)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 uVar3;
  
  uVar1 = GetDMScriptRoot();
  uVar1 = FUN_007061c8(uVar1,index);
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  FUN_007708b8(uVar3,uVar1,statename);
  return;
}


// ====================================================================== //
// addr:      00675098
// name:      SetGUIElementRect
// signature: DWS-native: procedure SetGUIElementRect(index: Integer; width: Integer; height: Integer)
// body_size: 42
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementRect(index: Integer; width: Integer; height: Integer) */

void __stdcall SetGUIElementRect(int index,int width,int height)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xa0) = width;
    *(int *)(iVar2 + 0xa4) = height;
  }
  return;
}


// ====================================================================== //
// addr:      006744fc
// name:      SetGUIElementScale
// signature: DWS-native: procedure SetGUIElementScale(index: Integer; x: Float; y: Float)
// body_size: 48
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementScale(index: Integer; x: Float; y: Float) */

void __stdcall SetGUIElementScale(int index,float x,float y)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    iVar2 = *(int *)(iVar2 + 0x50);
    *(float *)(iVar2 + 0x1c) = x;
    FUN_00890d34(iVar2,1,x,y);
  }
  return;
}


// ====================================================================== //
// addr:      006745cc
// name:      SetGUIElementScaleX
// signature: DWS-native: procedure SetGUIElementScaleX(index: Integer; x: Float)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementScaleX(index: Integer; x: Float) */

void __stdcall SetGUIElementScaleX(int index,float x)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x50),0,extraout_ECX,x);
  }
  return;
}


// ====================================================================== //
// addr:      006745f4
// name:      SetGUIElementScaleY
// signature: DWS-native: procedure SetGUIElementScaleY(index: Integer; y: Float)
// body_size: 40
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementScaleY(index: Integer; y: Float) */

void __stdcall SetGUIElementScaleY(int index,float y)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    FUN_00890d34(*(undefined4 *)(iVar2 + 0x50),1,extraout_ECX,y);
  }
  return;
}


// ====================================================================== //
// addr:      00676624
// name:      SetGUIElementSelStart
// signature: DWS-native: procedure SetGUIElementSelStart(index: Integer; selstart: Integer)
// body_size: 55
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005a7a04, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementSelStart(index: Integer; selstart: Integer) */

void __stdcall SetGUIElementSelStart(int index,int selstart)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a6d00);
    if (cVar1 != '\0') {
      FUN_005a7a04(iVar3,selstart);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00677184
// name:      SetGUIElementStateMaterial
// signature: DWS-native: procedure SetGUIElementStateMaterial(index: Integer; const anormalmat, ahovermat: String)
// body_size: 69
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_005a7c14, FUN_005a7c44, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementStateMaterial(index: Integer; const anormalmat, ahovermat:
   String) */

void __stdcall SetGUIElementStateMaterial(int index,char *anormalmat,char *ahovermat)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a6d00);
    if (cVar1 != '\0') {
      FUN_005a7c44(iVar3,anormalmat);
      FUN_005a7c14(iVar3,ahovermat);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00676af0
// name:      SetGUIElementStringTag
// signature: DWS-native: procedure SetGUIElementStringTag(index: Integer; const tag: String)
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00405454, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementStringTag(index: Integer; const tag: String) */

void __stdcall SetGUIElementStringTag(int index,char *tag)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0xfc,tag);
  }
  return;
}


// ====================================================================== //
// addr:      00676ab0
// name:      SetGUIElementTag
// signature: DWS-native: procedure SetGUIElementTag(index: Integer; tag: Integer)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementTag(index: Integer; tag: Integer) */

void __stdcall SetGUIElementTag(int index,int tag)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xc) = tag;
  }
  return;
}


// ====================================================================== //
// addr:      006759f0
// name:      SetGUIElementText
// signature: DWS-native: procedure SetGUIElementText(index: Integer; const text: String)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementText(index: Integer; const text: String) */

void __stdcall SetGUIElementText(int index,char *text)

{
  undefined4 uVar1;
  int *piVar2;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_007061c8(uVar1,index);
  if ((piVar2 != (int *)0x0) && (piVar2 != (int *)0x0)) {
    (**(code **)(*piVar2 + 0x140))(piVar2,text);
  }
  return;
}


// ====================================================================== //
// addr:      0067472c
// name:      SetGUIElementTextAlign
// signature: DWS-native: procedure SetGUIElementTextAlign(index: Integer; const halign: String; const valign: String; xoffset: Integer; yoffset: Integer)
// body_size: 95
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_007061c8, FUN_00846eec, FUN_00846f24, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementTextAlign(index: Integer; const halign: String; const valign:
   String; xoffset: Integer; yoffset: Integer) */

void __stdcall SetGUIElementTextAlign(int index,char *halign,char *valign,int xoffset,int yoffset)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007061c8(uVar3,index);
  if (iVar4 != 0) {
    cVar1 = FUN_0040470c(iVar4,&PTR_FUN_00867480);
    if (cVar1 != '\0') {
      uVar2 = FUN_00846f24(halign);
      *(undefined1 *)(iVar4 + 0x189) = uVar2;
      uVar2 = FUN_00846eec(valign);
      *(undefined1 *)(iVar4 + 0x188) = uVar2;
      *(int *)(iVar4 + 0x18c) = xoffset;
      *(int *)(iVar4 + 400) = yoffset;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067d1b0
// name:      SetGUIElementTextFormatted
// signature: DWS-native: procedure SetGUIElementTextFormatted(index: Integer; formatted: Boolean)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementTextFormatted(index: Integer; formatted: Boolean) */

void __stdcall SetGUIElementTextFormatted(int index,bool formatted)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867480);
    if (cVar1 != '\0') {
      *(bool *)(iVar3 + 0x1c9) = formatted;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006752e8
// name:      SetGUIElementTileScales
// signature: DWS-native: procedure SetGUIElementTileScales(index: Integer; x: Float; y: Float)
// body_size: 65
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementTileScales(index: Integer; x: Float; y: Float) */

void __stdcall SetGUIElementTileScales(int index,float x,float y)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      *(float *)(iVar3 + 0x254) = x;
      *(float *)(iVar3 + 600) = y;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00675cec
// name:      SetGUIElementUseUserColor
// signature: DWS-native: procedure SetGUIElementUseUserColor(const index: Integer; const useusercolor: Boolean)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementUseUserColor(const index: Integer; const useusercolor:
   Boolean) */

void __stdcall SetGUIElementUseUserColor(int index,bool useusercolor)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      *(bool *)(iVar3 + 0xe0) = useusercolor;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00675c94
// name:      SetGUIElementUserBlend
// signature: DWS-native: procedure SetGUIElementUserBlend(index: Integer; aalpha: Float)
// body_size: 36
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_00869174, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementUserBlend(index: Integer; aalpha: Float) */

void __stdcall SetGUIElementUserBlend(int index,float aalpha)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if ((iVar2 != 0) && (iVar2 != 0)) {
    FUN_00869174();
  }
  return;
}


// ====================================================================== //
// addr:      00675d5c
// name:      SetGUIElementUserColor
// signature: DWS-native: procedure SetGUIElementUserColor(const index: Integer; const r, g, b, a: Float)
// body_size: 87
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_004a21e8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIElementUserColor(const index: Integer; const r, g, b, a: Float) */

void __stdcall SetGUIElementUserColor(int index,float r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar6 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_00867850);
    if (cVar1 != '\0') {
      FUN_004a21e8(&stack0xffffffec);
      puVar4 = (undefined4 *)(iVar3 + 0xe8 + (uint)bVar6 * -8);
      *(undefined4 *)(iVar3 + 0xe4) = local_14;
      puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
      *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
      *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
      puVar5[(uint)bVar6 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) +
            ((uint)bVar6 * -2 + 1) * 4);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067469c
// name:      SetGUIElementVAlign
// signature: DWS-native: procedure SetGUIElementVAlign(index: Integer; const valign: String)
// body_size: 42
// callers (0): (none)
// callees (3): FUN_007061c8, FUN_00846eec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementVAlign(index: Integer; const valign: String) */

void __stdcall SetGUIElementVAlign(int index,char *valign)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    uVar1 = FUN_00846eec(valign);
    *(undefined1 *)(iVar3 + 0xb4) = uVar1;
  }
  return;
}


// ====================================================================== //
// addr:      00674a94
// name:      SetGUIElementVisible
// signature: DWS-native: procedure SetGUIElementVisible(index: Integer; visible: Boolean)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementVisible(index: Integer; visible: Boolean) */

void __stdcall SetGUIElementVisible(int index,bool visible)

{
  undefined4 uVar1;
  int *piVar2;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_007061c8(uVar1,index);
  if (piVar2 != (int *)0x0) {
    (**(code **)(*piVar2 + 0x38))(piVar2,visible);
  }
  return;
}


// ====================================================================== //
// addr:      00677d14
// name:      SetGUIElementVisibleProperties
// signature: DWS-native: procedure SetGUIElementVisibleProperties(index: Integer; const visprop, matname: String; const xoffset, yoffset, textxoffset, textyoffset, cursorind: Integer; const textcolorr, textcolorg, textcolorb, textcolora: Float)
// body_size: 242
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_0040be30, FUN_004a225c, FUN_0057dc54, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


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
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar6 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_0057d538);
    if (cVar1 != '\0') {
      cVar1 = FUN_0040be30(visprop,"DownProperty");
      if (cVar1 == '\0') {
        cVar1 = FUN_0040be30(visprop,"CheckOnProperty");
        if (cVar1 == '\0') {
          cVar1 = FUN_0040be30(visprop,"UpProperty");
          if (cVar1 == '\0') {
            cVar1 = FUN_0040be30(visprop,"HoverProperty");
            if (cVar1 == '\0') {
              iVar3 = *(int *)(iVar3 + 0x274);
            }
            else {
              iVar3 = *(int *)(iVar3 + 0x278);
            }
          }
          else {
            iVar3 = *(int *)(iVar3 + 0x270);
          }
        }
        else {
          iVar3 = *(int *)(iVar3 + 0x26c);
        }
      }
      else {
        iVar3 = *(int *)(iVar3 + 0x268);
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


// ====================================================================== //
// addr:      00675a5c
// name:      SetGUIElementWideText
// signature: DWS-native: procedure SetGUIElementWideText(index: Integer; afromwidearg: Integer)
// body_size: 66
// callers (0): (none)
// callees (3): FUN_004a6e54, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementWideText(index: Integer; afromwidearg: Integer) */

void __stdcall SetGUIElementWideText(int index,int afromwidearg)

{
  int iVar1;
  undefined4 uVar2;
  int *piVar3;
  
  iVar1 = FUN_004a6e54(afromwidearg,0,0xff);
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_007061c8(uVar2,index);
  if ((piVar3 != (int *)0x0) && (piVar3 != (int *)0x0)) {
    (**(code **)(*piVar3 + 0x144))(piVar3,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar1 * 4));
  }
  return;
}


// ====================================================================== //
// addr:      00674fc0
// name:      SetGUIElementWidth
// signature: DWS-native: procedure SetGUIElementWidth(index: Integer; width: Integer)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementWidth(index: Integer; width: Integer) */

void __stdcall SetGUIElementWidth(int index,int width)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xa0) = width;
  }
  return;
}


// ====================================================================== //
// addr:      006784f4
// name:      SetGUIElementZOrder
// signature: DWS-native: procedure SetGUIElementZOrder(index: Integer; z: Integer)
// body_size: 80
// callers (0): (none)
// callees (3): FUN_004c9d90, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIElementZOrder(index: Integer; z: Integer) */

void __stdcall SetGUIElementZOrder(int index,int z)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if ((iVar2 != 0) && (*(int *)(iVar2 + 0x58) != 0)) {
    if (z < 0) {
      z = 0;
    }
    iVar3 = FUN_004c9d90(*(undefined4 *)(iVar2 + 0x58));
    if (iVar3 <= z) {
      iVar3 = FUN_004c9d90(*(undefined4 *)(iVar2 + 0x58));
      z = iVar3 + -1;
    }
    (**(code **)(**(int **)(iVar2 + 0x58) + 0x7c))(*(int **)(iVar2 + 0x58),z,iVar2);
  }
  return;
}


