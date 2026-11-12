unit GuiAccessors91;
{$C-}{$R-}{$Q-}{$B-}{$A4}{$Z1}
interface
uses SysUtils;
type
TGuiNativeTBrush91=TObject;
TGuiNativeTFont91=TObject;
TGuiNativeTPen91=TObject;
TGuiNativeTFileName91=AnsiString;
TGuiNativeString91=AnsiString;
TGuiNativeTAlign91=(g91_4743592_alNone,g91_4743592_alTop,g91_4743592_alBottom,g91_4743592_alLeft,g91_4743592_alRight,g91_4743592_alClient,g91_4743592_alCustom);
TGuiNativeTAnchorKind91=(g91_4745352_akLeft,g91_4745352_akTop,g91_4745352_akRight,g91_4745352_akBottom);
TGuiNativeTAnchors91=set of TGuiNativeTAnchorKind91;
TGuiNativeBoolean91=Boolean;
TGuiNativeTSizeConstraints91=TObject;
TGuiNativeTPicture91=TObject;
TGuiNativeTPopupMenu91=TObject;
TGuiNativeCardinal91=Cardinal;
TGuiNativeTAlignment91=(g91_4332568_taLeftJustify,g91_4332568_taRightJustify,g91_4332568_taCenter);
TGuiNativeTBevelCut91=(g91_4749156_bvNone,g91_4749156_bvLowered,g91_4749156_bvRaised,g91_4749156_bvSpace);
TGuiNativeTBevelWidth91=Cardinal;
TGuiNativeTBorderWidth91=Cardinal;
TGuiNativeTCaption91=AnsiString;
TGuiNativeTColor91=Integer;
TGuiNativeTTabOrder91=SmallInt;
TGuiNativeTCursor91=SmallInt;
TGuiNativeInteger91=Integer;
TGuiNativeTLabelPosition91=(g91_4468348_lpAbove,g91_4468348_lpBelow,g91_4468348_lpLeft,g91_4468348_lpRight);
TGuiNativeChar91=Byte;
TGuiNativeTBasicAction91=TObject;
TGuiNativeTBitmap91=TObject;
TGuiNativeTNumGlyphs91=Byte;
TGuiNativeTCustomImageList91=TObject;
TGuiNativeTShortCut91=Word;
TGuiNativeTShortCutList91=TObject;
TGuiNativeTStaticListItems91=TObject;
TGuiNativeTTabSheet91=TObject;
TGuiNativeTImageIndex91=Integer;
TGuiNativeTWidth91=Integer;
TGuiNativeTIconArrangement91=(g91_4516528_iaTop,g91_4516528_iaLeft);
TGuiNativeTMenuItem91=TObject;
TGuiNativeTToolButtonStyle91=(g91_4517700_tbsButton,g91_4517700_tbsCheck,g91_4517700_tbsDropDown,g91_4517700_tbsSeparator,g91_4517700_tbsDivider);
TGuiNativeTEdgeBorder91=(g91_4444484_ebLeft,g91_4444484_ebTop,g91_4444484_ebRight,g91_4444484_ebBottom);
TGuiNativeTEdgeBorders91=set of TGuiNativeTEdgeBorder91;
TGuiNativeTMainMenu91=TObject;
TGuiNativeTWinControl91=TObject;
TGuiNativeTStrings91=TObject;
TGuiNativeTCheckBoxState91=(g91_4609960_cbUnchecked,g91_4609960_cbChecked,g91_4609960_cbGrayed);
TGuiNativeTControlScrollBar91=TObject;
TGuiNativeTBorderIcon91=(g91_4659848_biSystemMenu,g91_4659848_biMinimize,g91_4659848_biMaximize,g91_4659848_biHelp);
TGuiNativeTBorderIcons91=set of TGuiNativeTBorderIcon91;
TGuiNativeTFormBorderStyle91=(g91_4657152_bsNone,g91_4657152_bsSingle,g91_4657152_bsSizeable,g91_4657152_bsDialog,g91_4657152_bsToolWindow,g91_4657152_bsSizeToolWin);
TGuiNativeTFormStyle91=(g91_4659768_fsNormal,g91_4659768_fsMDIChild,g91_4659768_fsMDIForm,g91_4659768_fsStayOnTop);
TGuiNativeTIcon91=TObject;
TGuiNativeTPosition91=(g91_4659952_poDesigned,g91_4659952_poDefault,g91_4659952_poDefaultPosOnly,g91_4659952_poDefaultSizeOnly,g91_4659952_poScreenCenter,g91_4659952_poDesktopCenter,g91_4659952_poMainFormCenter,g91_4659952_poOwnerFormCenter);
TGuiNativeTWindowState91=(g91_4656608_wsNormal,g91_4656608_wsMinimized,g91_4656608_wsMaximized);
TGuiNativeByte91=Byte;
TGuiNativeTBiDiMode91=(g91_4332684_bdLeftToRight,g91_4332684_bdRightToLeft,g91_4332684_bdRightToLeftNoAlign,g91_4332684_bdRightToLeftReadingOnly);
TGuiNativeTHelpContext91=Integer;
TGuiNativeTConstraintSize91=Cardinal;
TGuiNativeTDrawingStyle91=(g91_4710180_dsFocus,g91_4710180_dsSelected,g91_4710180_dsNormal,g91_4710180_dsTransparent);
TGuiNativeTOSWObjectsSorting91=(g91_8978408_osInherited,g91_8978408_osNone,g91_8978408_osRenderFarthestFirst,g91_8978408_osRenderBlendedLast,g91_8978408_osRenderNearestFirst);
TGuiNativeSingle91=Single;
TGuiNativeTOSWCoordinates91=TObject;
TGuiNativeTOSWBehaviours91=TObject;
TGuiNativeTOSWObjectEffects91=TObject;
TGuiNativeTOSWMaterial91=TObject;
TGuiNativeTOSWColor91=TObject;
TGuiNativeTOSWVisibilityCulling91=(g91_8978536_vcInherited,g91_8978536_vcNone,g91_8978536_vcObjectBased,g91_8978536_vcHierarchical);
TGuiNativeTFogMode91=(g91_5015612_fmLinear,g91_5015612_fmExp,g91_5015612_fmExp2);
TGuiNativeTFogDistance91=(g91_5015672_fdDefault,g91_5015672_fdEyeRadial,g91_5015672_fdEyePlane);
TGuiNativeTOSWFogEnvironment91=TObject;
TGuiNativeTContextOption91=(g91_5006368_roDoubleBuffer,g91_5006368_roStencilBuffer,g91_5006368_roRenderToWindow,g91_5006368_roTwoSideLighting,g91_5006368_roStereo,g91_5006368_roDestinationAlpha,g91_5006368_roNoColorBuffer,g91_5006368_roNoColorBufferClear,g91_5006368_roNoSwapBuffers);
TGuiNativeTContextOptions91=set of TGuiNativeTContextOption91;
TGuiNativeTOSWAntiAliasing91=(g91_4976768_aaDefault,g91_4976768_aaNone,g91_4976768_aa2x,g91_4976768_aa2xHQ,g91_4976768_aa4x,g91_4976768_aa4xHQ);
TGuiNativeTOSWShadeModel91=(g91_5016276_smDefault,g91_5016276_smSmooth,g91_5016276_smFlat);
TGuiNativeTOSWCamera91=TObject;
TGuiNativeTOSWSceneBuffer91=TObject;
TGuiNativeTOSWTextureMappingMode91=(g91_5143528_tmmUser,g91_5143528_tmmObjectLinear,g91_5143528_tmmEyeLinear,g91_5143528_tmmSphere,g91_5143528_tmmCubeMapReflection,g91_5143528_tmmCubeMapNormal,g91_5143528_tmmCubeMapLight0,g91_5143528_tmmEyePlane,g91_5143528_tmmCubeMapCamera);
TGuiNativeTOSWCoordinates491=TObject;
TGuiNativeTOSWTexture91=TObject;
TGuiNativeTOSWFaceProperties91=TObject;
TGuiNativeTMaterialOption91=(g91_5146768_moIgnoreFog,g91_5146768_moNoLighting);
TGuiNativeTMaterialOptions91=set of TGuiNativeTMaterialOption91;
TGuiNativeTOSWTextureLibrary91=TObject;
TGuiNativeTOSWLibMaterial91=TObject;
TGuiNativeTOSWTextureEx91=TObject;
TGuiNativeTMeshMode91=(g91_8978020_mmTriangleStrip,g91_8978020_mmTriangleFan,g91_8978020_mmTriangles,g91_8978020_mmQuadStrip,g91_8978020_mmQuads,g91_8978020_mmPolygon);
TGuiNativeTVertexMode91=(g91_8978128_vmV,g91_8978128_vmVN,g91_8978128_vmVNC,g91_8978128_vmVNCT,g91_8978128_vmVNT,g91_8978128_vmVT);
TGuiNativeTOSWScene91=TObject;
TGuiNativeTOSWCadencerMode91=(g91_5284180_cmManual,g91_5284180_cmASAP,g91_5284180_cmApplicationIdle);
TGuiNativeTOSWCadencer91=TObject;
TGuiNativeTSpriteColorMode91=(g91_8947140_scmFade,g91_8947140_scmInner,g91_8947140_scmOuter,g91_8947140_scmNone);
TGuiNativeTPFXLifeColors91=TObject;
TGuiNativeTOSWDataSampleBase91=TObject;
TGuiNativeTOSWSoundSamples91=TObject;
TGuiNativeTOSWSoundLibrary91=TObject;
TGuiNativeTOSWCustomBitmapFont91=TObject;
TGuiNativeTOSWTextLayout91=(g91_8982884_tlTop,g91_8982884_tlCenter,g91_8982884_tlBottom);
TGuiNativeTOSWTextHorzAdjust91=(g91_5498728_haLeft,g91_5498728_haCenter,g91_5498728_haRight);
TGuiNativeTOSWTextVertAdjust91=(g91_5498804_vaTop,g91_5498804_vaCenter,g91_5498804_vaBottom);
TGuiNativeTOSWSamplingScale91=TObject;
TGuiNativeTHeightFieldOption91=(g91_5511828_hfoTextureCoordinates,g91_5511828_hfoTwoSided);
TGuiNativeTHeightFieldOptions91=set of TGuiNativeTHeightFieldOption91;
TGuiNativeTOSWMaterialLibrary91=TObject;
TGuiNativeTMeshNormalsOrientation91=(g91_5204704_mnoDefault,g91_5204704_mnoInvert);
TGuiNativeTOSWStaticImposterBuilderCoronas91=TObject;
TGuiNativeTXLODActorItem91=TObject;
TGuiNativeTXLODActorCollection91=TObject;
TGuiNativeTXLODActor91=TObject;
TGuiNativeTXDummyCollection91=TObject;
TGuiNativeTXMaterialLibraryInterfaceCollection91=TObject;
TGuiNativeTXStateMachine91=TObject;
TGuiNativeTXObjectCollection91=TObject;
TGuiNativeTXLODActorLibItem91=TObject;
TGuiNativeTXProperties91=TObject;
TGuiNativeTXLODActorLibrary91=TObject;
TGuiNativeTCollection91=TObject;
TGuiNativeTOSWScreenDepth91=(g91_5745196_sd8bits,g91_5745196_sd16bits,g91_5745196_sd24bits,g91_5745196_sd32bits);
TGuiNativeTForm91=TObject;
TGuiNativeHWND91=Cardinal;
TGuiNativeTXViewerMode91=(g91_5749828_vmNone,g91_5749828_vmWindow,g91_5749828_vmFullScreen,g91_5749828_vmMemory);
TGuiNativeTOSWFlareGradient91=TObject;
TGuiNativeTOSWRenderPoint91=TObject;
TGuiNativeTXSkyDomeBand91=TObject;
TGuiNativeTXDateTimeManager91=TObject;
TGuiNativeTXMaterialLibraryInterface91=TObject;
TGuiNativeTXLightPatterns91=TObject;
TGuiNativeTOSWTextAdjust91=TObject;
TGuiNativeTClientType91=(g91_5938972_ctNonBlocking,g91_5938972_ctBlocking);
TGuiNativeTServerType91=(g91_5938900_stNonBlocking,g91_5938900_stThreadBlocking);
TGuiNativeTIdSocketHandles91=TObject;
TGuiNativeTXHDRType91=(g91_5315284_htNone,g91_5315284_htPseudoHDR);
TGuiNativeTGridOption91=(g91_6191488_goFixedVertLine,g91_6191488_goFixedHorzLine,g91_6191488_goVertLine,g91_6191488_goHorzLine,g91_6191488_goRangeSelect,g91_6191488_goDrawFocusSelected,g91_6191488_goRowSizing,g91_6191488_goColSizing,g91_6191488_goRowMoving,g91_6191488_goColMoving,g91_6191488_goEditing,g91_6191488_goTabs,g91_6191488_goRowSelect,g91_6191488_goAlwaysShowEditor,g91_6191488_goThumbTracking);
TGuiNativeTGridOptions91=set of TGuiNativeTGridOption91;
TGuiNativeTOSWDamping91=TObject;
TGuiNativeTLineSplineMode91=(g91_8864700_lsmLines,g91_8864700_lsmCubicSpline,g91_8864700_lsmBezierSpline,g91_8864700_lsmNURBSCurve,g91_8864700_lsmSegments,g91_8864700_lsmLoop);
TGuiNativeDouble91=Double;
TGuiNativeTOSWMovementPath91=TObject;
TGuiNativeTXPFXType91=(g91_7727176_pfxNone,g91_7727176_pfxPerlin,g91_7727176_pfxFire,g91_7727176_pfxTracer,g91_7727176_pfxThor,g91_7727176_pfxFountain,g91_7727176_pfxTrail,g91_7727176_pfxAtmosphere,g91_7727176_pfxSprite,g91_7727176_pfxAnimatedSprite);
TGuiNativeTOSWParticleFXRenderer91=TObject;
TGuiNativeTOSWFireFXRenderer91=TObject;
TGuiNativeTXTracerFXRenderer91=TObject;
TGuiNativeTOSWThorFXRenderer91=TObject;
TGuiNativeTOSWFountainFXRenderer91=TObject;
TGuiNativeTOSWTrailFXRenderer91=TObject;
TGuiNativeTOSWAtmosphereFXRenderer91=TObject;
TGuiNativeTOSWSpriteFXRenderer91=TObject;
TGuiNativeTOSWAnimatedSpriteFXRenderer91=TObject;
TGuiNativeTXPFXItem91=TObject;
TGuiNativeTXSpacePartition91=TObject;
TGuiNativeTOSWLineBase91=TObject;
TGuiNativeTObject91=TObject;
TGuiNativeTOSWBaseSceneObject91=TObject;
TGuiNativeTXGameObject91=TObject;
TGuiNativeTXLightPattern91=TObject;
TGuiNativeTSpriteFrameDimensions91=(g91_8305016_sfdAuto,g91_8305016_sfdManual);
TGuiNativeTSpriteAnimation91=TObject;
TGuiNativeTSpriteAnimationMode91=(g91_8306304_samNone,g91_8306304_samPlayOnce,g91_8306304_samLoop,g91_8306304_samBounceForward,g91_8306304_samBounceBackward,g91_8306304_samLoopBackward);
TGuiNativeTXTerrainSet91=TObject;
TGuiNativeTXSoundLibrary91=TObject;
TGuiNativeTOSWBSoundEmitter91=TObject;
TGuiNativeTOSWBaseSoundSource91=TObject;
TGuiNativeTXCmd91=TObject;
TGuiNativeTXWaterManager91=TObject;
TGuiNativeTXShaderType91=(g91_8747676_stNone,g91_8747676_stSM20,g91_8747676_stSM30);
TGuiNativeTXShaderTarget91=(g91_8747744_stHF,g91_8747744_stDef,g91_8747744_stNon,g91_8747744_stGrass,g91_8747744_stDecal,g91_8747744_stDecalCubeMap,g91_8747744_stCustom);
TGuiNativeTXCustomShader91=TObject;
TGuiNativeTOSWCameraInvarianceMode91=(g91_5006216_cimNone,g91_5006216_cimPosition,g91_5006216_cimOrientation);
TGuiNativeWord91=Word;
TGuiNativeTOSWLinesNodes91=TObject;
TGuiNativeTLineNodesAspect91=(g91_8864608_lnaInvisible,g91_8864608_lnaAxes,g91_8864608_lnaCube,g91_8864608_lnaDodecahedron);
TGuiNativeTLinesOption91=(g91_8866144_loUseNodeColorForLines,g91_8866144_loColorLogicXor);
TGuiNativeTLinesOptions91=set of TGuiNativeTLinesOption91;
TGuiNativeTOSWThorFXManager91=TObject;
TGuiNativeTOSWFireFXManager91=TObject;
TGuiNativeTOSWParticleFXManager91=TObject;
TGuiNativeTConnectKind91=(g91_9333188_ckRunningOrNew,g91_9333188_ckNewInstance,g91_9333188_ckRunningInstance,g91_9333188_ckRemote,g91_9333188_ckAttachToInterface);
TTImageCenterSet91=class(TObject)
Reserved4:array[0..372]of Byte;
StoredValue:TGuiNativeBoolean91;
procedure NativeNotify(Sender:TObject);
procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTImageProportionalSet91=class(TObject)
Reserved4:array[0..376]of Byte;
StoredValue:TGuiNativeBoolean91;
procedure NativeNotify(Sender:TObject);
procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTImageStretchSet91=class(TObject)
Reserved4:array[0..371]of Byte;
StoredValue:TGuiNativeBoolean91;
procedure NativeNotify(Sender:TObject);
procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTTimerEnabledSet91=class(TObject)
Reserved4:array[0..59]of Byte;
StoredValue:TGuiNativeBoolean91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTTimerIntervalSet91=class(TObject)
Reserved4:array[0..43]of Byte;
StoredValue:TGuiNativeCardinal91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeCardinal91);
end;
TTPanelAlignmentSet91=class(TObject)
Reserved4:array[0..539]of Byte;
StoredValue:TGuiNativeTAlignment91;
procedure VirtualReserved0;virtual;abstract;
procedure VirtualReserved1;virtual;abstract;
procedure VirtualReserved2;virtual;abstract;
procedure VirtualReserved3;virtual;abstract;
procedure VirtualReserved4;virtual;abstract;
procedure VirtualReserved5;virtual;abstract;
procedure VirtualReserved6;virtual;abstract;
procedure VirtualReserved7;virtual;abstract;
procedure VirtualReserved8;virtual;abstract;
procedure VirtualReserved9;virtual;abstract;
procedure VirtualReserved10;virtual;abstract;
procedure VirtualReserved11;virtual;abstract;
procedure VirtualReserved12;virtual;abstract;
procedure VirtualReserved13;virtual;abstract;
procedure VirtualReserved14;virtual;abstract;
procedure VirtualReserved15;virtual;abstract;
procedure VirtualReserved16;virtual;abstract;
procedure VirtualReserved17;virtual;abstract;
procedure VirtualReserved18;virtual;abstract;
procedure VirtualReserved19;virtual;abstract;
procedure VirtualReserved20;virtual;abstract;
procedure VirtualReserved21;virtual;abstract;
procedure VirtualReserved22;virtual;abstract;
procedure VirtualReserved23;virtual;abstract;
procedure VirtualReserved24;virtual;abstract;
procedure VirtualReserved25;virtual;abstract;
procedure VirtualReserved26;virtual;abstract;
procedure VirtualReserved27;virtual;abstract;
procedure VirtualReserved28;virtual;abstract;
procedure VirtualReserved29;virtual;abstract;
procedure VirtualReserved30;virtual;abstract;
procedure NativeNotify;virtual;abstract;
procedure SetValue(Value:TGuiNativeTAlignment91);
end;
TTPanelParentBackgroundGet91=class(TObject)
Reserved4:array[0..77]of Byte;
StoredValue:Byte;

function GetValue:TGuiNativeBoolean91;
end;
TTSplitterBeveledSet91=class(TObject)
Reserved4:array[0..360]of Byte;
StoredValue:TGuiNativeBoolean91;
procedure VirtualReserved0;virtual;abstract;
procedure VirtualReserved1;virtual;abstract;
procedure VirtualReserved2;virtual;abstract;
procedure VirtualReserved3;virtual;abstract;
procedure VirtualReserved4;virtual;abstract;
procedure VirtualReserved5;virtual;abstract;
procedure VirtualReserved6;virtual;abstract;
procedure VirtualReserved7;virtual;abstract;
procedure VirtualReserved8;virtual;abstract;
procedure VirtualReserved9;virtual;abstract;
procedure VirtualReserved10;virtual;abstract;
procedure VirtualReserved11;virtual;abstract;
procedure VirtualReserved12;virtual;abstract;
procedure VirtualReserved13;virtual;abstract;
procedure VirtualReserved14;virtual;abstract;
procedure VirtualReserved15;virtual;abstract;
procedure VirtualReserved16;virtual;abstract;
procedure VirtualReserved17;virtual;abstract;
procedure VirtualReserved18;virtual;abstract;
procedure VirtualReserved19;virtual;abstract;
procedure VirtualReserved20;virtual;abstract;
procedure VirtualReserved21;virtual;abstract;
procedure VirtualReserved22;virtual;abstract;
procedure VirtualReserved23;virtual;abstract;
procedure VirtualReserved24;virtual;abstract;
procedure VirtualReserved25;virtual;abstract;
procedure VirtualReserved26;virtual;abstract;
procedure VirtualReserved27;virtual;abstract;
procedure VirtualReserved28;virtual;abstract;
procedure VirtualReserved29;virtual;abstract;
procedure VirtualReserved30;virtual;abstract;
procedure VirtualReserved31;virtual;abstract;
procedure NativeNotify;virtual;abstract;
procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTBoundLabelHeightGet91=class(TObject)
Reserved4:array[0..71]of Byte;
StoredValue:TGuiNativeInteger91;

function GetValue:TGuiNativeInteger91;
end;
TTBoundLabelLeftGet91=class(TObject)
Reserved4:array[0..59]of Byte;
StoredValue:TGuiNativeInteger91;

function GetValue:TGuiNativeInteger91;
end;
TTBoundLabelTopGet91=class(TObject)
Reserved4:array[0..63]of Byte;
StoredValue:TGuiNativeInteger91;

function GetValue:TGuiNativeInteger91;
end;
TTBoundLabelWidthGet91=class(TObject)
Reserved4:array[0..67]of Byte;
StoredValue:TGuiNativeInteger91;

function GetValue:TGuiNativeInteger91;
end;
TTSpeedButtonGroupIndexSet91=class(TObject)
Reserved4:array[0..355]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
PTTSpeedButtonGlyphGet91Part1=^TTTSpeedButtonGlyphGet91Part1;TTTSpeedButtonGlyphGet91Part1=record
Reserved0:array[0..3]of Byte;
StoredValue:TGuiNativeTBitmap91;
end;
TTSpeedButtonGlyphGet91=class(TObject)
Reserved4:array[0..359]of Byte;
Link1:PTTSpeedButtonGlyphGet91Part1;

function GetValue:TGuiNativeTBitmap91;
end;
PTTSpeedButtonNumGlyphsGet91Part1=^TTTSpeedButtonNumGlyphsGet91Part1;TTTSpeedButtonNumGlyphsGet91Part1=record
Reserved0:array[0..31]of Byte;
StoredValue:TGuiNativeTNumGlyphs91;
end;
TTSpeedButtonNumGlyphsGet91=class(TObject)
Reserved4:array[0..359]of Byte;
Link1:PTTSpeedButtonNumGlyphsGet91Part1;

function GetValue:TGuiNativeTNumGlyphs91;
end;
TTTabSheetTabVisibleSet91=class(TObject)
Reserved4:array[0..523]of Byte;
StoredValue:TGuiNativeBoolean91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTListColumnImageIndexSet91=class(TObject)
Reserved4:array[0..23]of Byte;
StoredValue:TGuiNativeTImageIndex91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeTImageIndex91);
end;
TTToolButtonGroupedSet91=class(TObject)
Reserved4:array[0..358]of Byte;
StoredValue:TGuiNativeBoolean91;
procedure VirtualReserved0;virtual;abstract;
procedure VirtualReserved1;virtual;abstract;
procedure VirtualReserved2;virtual;abstract;
procedure VirtualReserved3;virtual;abstract;
procedure VirtualReserved4;virtual;abstract;
procedure VirtualReserved5;virtual;abstract;
procedure VirtualReserved6;virtual;abstract;
procedure VirtualReserved7;virtual;abstract;
procedure VirtualReserved8;virtual;abstract;
procedure VirtualReserved9;virtual;abstract;
procedure VirtualReserved10;virtual;abstract;
procedure VirtualReserved11;virtual;abstract;
procedure VirtualReserved12;virtual;abstract;
procedure VirtualReserved13;virtual;abstract;
procedure VirtualReserved14;virtual;abstract;
procedure VirtualReserved15;virtual;abstract;
procedure VirtualReserved16;virtual;abstract;
procedure VirtualReserved17;virtual;abstract;
procedure VirtualReserved18;virtual;abstract;
procedure VirtualReserved19;virtual;abstract;
procedure VirtualReserved20;virtual;abstract;
procedure VirtualReserved21;virtual;abstract;
procedure VirtualReserved22;virtual;abstract;
procedure VirtualReserved23;virtual;abstract;
procedure VirtualReserved24;virtual;abstract;
procedure VirtualReserved25;virtual;abstract;
procedure VirtualReserved26;virtual;abstract;
procedure VirtualReserved27;virtual;abstract;
procedure VirtualReserved28;virtual;abstract;
procedure VirtualReserved29;virtual;abstract;
procedure VirtualReserved30;virtual;abstract;
procedure VirtualReserved31;virtual;abstract;
procedure VirtualReserved32;virtual;abstract;
procedure VirtualReserved33;virtual;abstract;
procedure VirtualReserved34;virtual;abstract;
procedure VirtualReserved35;virtual;abstract;
procedure VirtualReserved36;virtual;abstract;
procedure VirtualReserved37;virtual;abstract;
procedure VirtualReserved38;virtual;abstract;
procedure NativeNotify;virtual;abstract;
procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTMainMenuBiDiModeSet91=class(TObject)
Reserved4:array[0..43]of Byte;
StoredValue:TGuiNativeTBiDiMode91;
Reserved31:array[0..15]of Byte;
NativeState41:Byte;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeTBiDiMode91);
end;
PTTPopupMenuHelpContextGet91Part1=^TTTPopupMenuHelpContextGet91Part1;TTTPopupMenuHelpContextGet91Part1=record
Reserved0:array[0..83]of Byte;
StoredValue:TGuiNativeTHelpContext91;
end;
TTPopupMenuHelpContextGet91=class(TObject)
Reserved4:array[0..47]of Byte;
Link1:PTTPopupMenuHelpContextGet91Part1;

function GetValue:TGuiNativeTHelpContext91;
end;
TTOSWImmaterialSceneObjectObjectsSortingSet91=class(TObject)
Reserved4:array[0..112]of Byte;
StoredValue:TGuiNativeTOSWObjectsSorting91;

procedure SetValue(Value:TGuiNativeTOSWObjectsSorting91);
end;
TTOSWFogEnvironmentFogModeSet91=class(TObject)
Reserved4:array[0..35]of Byte;
StoredValue:TGuiNativeTFogMode91;

procedure SetValue(Value:TGuiNativeTFogMode91);
end;
TTOSWFogEnvironmentFogDistanceSet91=class(TObject)
Reserved4:array[0..36]of Byte;
StoredValue:TGuiNativeTFogDistance91;

procedure SetValue(Value:TGuiNativeTFogDistance91);
end;
TTOSWSceneBufferBackgroundColorSet91=class(TObject)
Reserved4:array[0..271]of Byte;
StoredValue:TGuiNativeTColor91;

procedure SetValue(Value:TGuiNativeTColor91);
end;
TTOSWSceneBufferFaceCullingSet91=class(TObject)
Reserved4:array[0..267]of Byte;
StoredValue:TGuiNativeBoolean91;

procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTOSWSceneBufferFogEnableSet91=class(TObject)
Reserved4:array[0..268]of Byte;
StoredValue:TGuiNativeBoolean91;

procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTOSWSceneBufferLightingSet91=class(TObject)
Reserved4:array[0..269]of Byte;
StoredValue:TGuiNativeBoolean91;

procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTOSWSceneBufferAntiAliasingSet91=class(TObject)
Reserved4:array[0..283]of Byte;
StoredValue:TGuiNativeTOSWAntiAliasing91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeTOSWAntiAliasing91);
end;
TTOSWSceneBufferDirectAntiAliasingSet91=class(TObject)
Reserved4:array[0..283]of Byte;
StoredValue:TGuiNativeTOSWAntiAliasing91;

procedure SetValue(Value:TGuiNativeTOSWAntiAliasing91);
end;
TTOSWSceneBufferShadeModelSet91=class(TObject)
Reserved4:array[0..288]of Byte;
StoredValue:TGuiNativeTOSWShadeModel91;

procedure SetValue(Value:TGuiNativeTOSWShadeModel91);
end;
TTXLODActorLODIndexSet91=class(TObject)
Reserved4:array[0..347]of Byte;
StoredValue:TGuiNativeInteger91;
Reserved164:array[0..11]of Byte;
NativeState170:Integer;

procedure SetValue(Value:TGuiNativeInteger91);
end;
TTXLODActorActorIndexSet91=class(TObject)
Reserved4:array[0..343]of Byte;
StoredValue:TGuiNativeInteger91;
Reserved160:array[0..15]of Byte;
NativeState170:Integer;

procedure SetValue(Value:TGuiNativeInteger91);
end;
TTXLODActorLibItemLODActorRequestedGet91=class(TObject)
Reserved4:array[0..15]of Byte;
StoredValue:Byte;

function GetValue:TGuiNativeBoolean91;
end;
TTXViewerFormSet91=class(TObject)
Reserved4:array[0..67]of Byte;
StoredValue:TGuiNativeTForm91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeTForm91);
end;
TTXArrowBrushProceduralSet91=class(TObject)
Reserved4:array[0..251]of Byte;
StoredValue:TGuiNativeBoolean91;

procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTXPhysicalFallBehaviourEnabledSet91=class(TObject)
Reserved4:array[0..47]of Byte;
NativeState34:Integer;
Reserved38:array[0..16]of Byte;
StoredValue:TGuiNativeBoolean91;

procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTXTurnObjectBehaviourEnabledSet91=class(TObject)
Reserved4:array[0..11]of Byte;
NativeState10:Integer;
Reserved14:array[0..3]of Byte;
StoredValue:TGuiNativeBoolean91;

procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTXProjectUseMultithreadedModeSet91=class(TObject)
Reserved4:array[0..460]of Byte;
StoredValue:TGuiNativeBoolean91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTXMiniMapCameraSet91=class(TObject)
Reserved4:array[0..387]of Byte;
StoredValue:TGuiNativeTOSWCamera91;
Reserved18C:array[0..3]of Byte;
NativeState190:Byte;

procedure SetValue(Value:TGuiNativeTOSWCamera91);
end;
TTXMiniMapTextureWidthSet91=class(TObject)
Reserved4:array[0..399]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
TTXMiniMapTextureHeightSet91=class(TObject)
Reserved4:array[0..403]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
TTSpriteAnimFrameOffsetXSet91=class(TObject)
Reserved4:array[0..7]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
TTSpriteAnimFrameOffsetYSet91=class(TObject)
Reserved4:array[0..11]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
TTSpriteAnimFrameWidthSet91=class(TObject)
Reserved4:array[0..15]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
TTSpriteAnimFrameHeightSet91=class(TObject)
Reserved4:array[0..19]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
TTSpriteAnimMarginsLeftSet91=class(TObject)
Reserved4:array[0..3]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
TTSpriteAnimMarginsTopSet91=class(TObject)
Reserved4:array[0..7]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
TTSpriteAnimMarginsRightSet91=class(TObject)
Reserved4:array[0..11]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
TTSpriteAnimMarginsBottomSet91=class(TObject)
Reserved4:array[0..15]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
TTSpriteAnimationFrameWidthSet91=class(TObject)
Reserved4:array[0..19]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
TTSpriteAnimationFrameHeightSet91=class(TObject)
Reserved4:array[0..23]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
TTSpriteAnimationDimensionsSet91=class(TObject)
Reserved4:array[0..47]of Byte;
StoredValue:TGuiNativeTSpriteFrameDimensions91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeTSpriteFrameDimensions91);
end;
TTSpriteAnimationIntervalSet91=class(TObject)
Reserved4:array[0..27]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
TTOSWAnimatedSpriteIntervalSet91=class(TObject)
Reserved4:array[0..167]of Byte;
StoredValue:TGuiNativeInteger91;

procedure SetValue(Value:TGuiNativeInteger91);
end;
TTOSWAnimatedSpriteAnimationModeSet91=class(TObject)
Reserved4:array[0..181]of Byte;
StoredValue:TGuiNativeTSpriteAnimationMode91;

procedure SetValue(Value:TGuiNativeTSpriteAnimationMode91);
end;
TTOSWAnimatedSpriteMirrorUSet91=class(TObject)
Reserved4:array[0..179]of Byte;
StoredValue:TGuiNativeBoolean91;

procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTOSWAnimatedSpriteMirrorVSet91=class(TObject)
Reserved4:array[0..180]of Byte;
StoredValue:TGuiNativeBoolean91;

procedure SetValue(Value:TGuiNativeBoolean91);
end;
TTXTriggerManagerDateTimeManagerSet91=class(TObject)
Reserved4:array[0..51]of Byte;
StoredValue:TGuiNativeTXDateTimeManager91;

procedure SetValue(Value:TGuiNativeTXDateTimeManager91);
end;
TTOSWDummyCubeCamInvarianceModeSet91=class(TObject)
Reserved4:array[0..163]of Byte;
StoredValue:TGuiNativeTOSWCameraInvarianceMode91;

procedure SetValue(Value:TGuiNativeTOSWCameraInvarianceMode91);
end;
TTOSWThorFXManagerMaxPointsSet91=class(TObject)
Reserved4:array[0..55]of Byte;
StoredValue:TGuiNativeInteger91;
procedure NativeNotify;
procedure SetValue(Value:TGuiNativeInteger91);
end;
implementation
procedure TTImageCenterSet91.NativeNotify(Sender:TObject);begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTImageCenterSet91.SetValue(Value:TGuiNativeBoolean91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify(Self);
end;
end;
procedure TTImageProportionalSet91.NativeNotify(Sender:TObject);begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTImageProportionalSet91.SetValue(Value:TGuiNativeBoolean91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify(Self);
end;
end;
procedure TTImageStretchSet91.NativeNotify(Sender:TObject);begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTImageStretchSet91.SetValue(Value:TGuiNativeBoolean91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify(Self);
end;
end;
procedure TTTimerEnabledSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTTimerEnabledSet91.SetValue(Value:TGuiNativeBoolean91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTTimerIntervalSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTTimerIntervalSet91.SetValue(Value:TGuiNativeCardinal91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTPanelAlignmentSet91.SetValue(Value:TGuiNativeTAlignment91);
begin
StoredValue:=Value;
NativeNotify;
end;
function TTPanelParentBackgroundGet91.GetValue:TGuiNativeBoolean91;
begin
Result:=((StoredValue and 4)<>0);
end;
procedure TTSplitterBeveledSet91.SetValue(Value:TGuiNativeBoolean91);
begin
StoredValue:=Value;
NativeNotify;
end;
function TTBoundLabelHeightGet91.GetValue:TGuiNativeInteger91;
begin
Result:=StoredValue;
end;
function TTBoundLabelLeftGet91.GetValue:TGuiNativeInteger91;
begin
Result:=StoredValue;
end;
function TTBoundLabelTopGet91.GetValue:TGuiNativeInteger91;
begin
Result:=StoredValue;
end;
function TTBoundLabelWidthGet91.GetValue:TGuiNativeInteger91;
begin
Result:=StoredValue;
end;
procedure TTSpeedButtonGroupIndexSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTSpeedButtonGroupIndexSet91.SetValue(Value:TGuiNativeInteger91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
function TTSpeedButtonGlyphGet91.GetValue:TGuiNativeTBitmap91;
begin
Result:=Link1^.StoredValue;
end;
function TTSpeedButtonNumGlyphsGet91.GetValue:TGuiNativeTNumGlyphs91;
begin
Result:=Link1^.StoredValue;
end;
procedure TTTabSheetTabVisibleSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTTabSheetTabVisibleSet91.SetValue(Value:TGuiNativeBoolean91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTListColumnImageIndexSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTListColumnImageIndexSet91.SetValue(Value:TGuiNativeTImageIndex91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;


procedure TTToolButtonGroupedSet91.SetValue(Value:TGuiNativeBoolean91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTMainMenuBiDiModeSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTMainMenuBiDiModeSet91.SetValue(Value:TGuiNativeTBiDiMode91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeState41:=0;
NativeNotify;
end;
end;
function TTPopupMenuHelpContextGet91.GetValue:TGuiNativeTHelpContext91;
begin
Result:=Link1^.StoredValue;
end;

procedure TTOSWImmaterialSceneObjectObjectsSortingSet91.SetValue(Value:TGuiNativeTOSWObjectsSorting91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;
procedure TTOSWFogEnvironmentFogModeSet91.SetValue(Value:TGuiNativeTFogMode91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;
procedure TTOSWFogEnvironmentFogDistanceSet91.SetValue(Value:TGuiNativeTFogDistance91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;
procedure TTOSWSceneBufferBackgroundColorSet91.SetValue(Value:TGuiNativeTColor91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;
procedure TTOSWSceneBufferFaceCullingSet91.SetValue(Value:TGuiNativeBoolean91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;
procedure TTOSWSceneBufferFogEnableSet91.SetValue(Value:TGuiNativeBoolean91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;
procedure TTOSWSceneBufferLightingSet91.SetValue(Value:TGuiNativeBoolean91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;
procedure TTOSWSceneBufferAntiAliasingSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTOSWSceneBufferAntiAliasingSet91.SetValue(Value:TGuiNativeTOSWAntiAliasing91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTOSWSceneBufferDirectAntiAliasingSet91.SetValue(Value:TGuiNativeTOSWAntiAliasing91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;
procedure TTOSWSceneBufferShadeModelSet91.SetValue(Value:TGuiNativeTOSWShadeModel91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;









procedure TTXLODActorLODIndexSet91.SetValue(Value:TGuiNativeInteger91);
begin
StoredValue:=Value;
NativeState170:=0;
end;
procedure TTXLODActorActorIndexSet91.SetValue(Value:TGuiNativeInteger91);
begin
StoredValue:=Value;
NativeState170:=0;
end;
function TTXLODActorLibItemLODActorRequestedGet91.GetValue:TGuiNativeBoolean91;
begin
Result:=((StoredValue and 2)<>0);
end;

procedure TTXViewerFormSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTXViewerFormSet91.SetValue(Value:TGuiNativeTForm91);
begin
StoredValue:=Value;
NativeNotify;
end;
procedure TTXArrowBrushProceduralSet91.SetValue(Value:TGuiNativeBoolean91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;
procedure TTXPhysicalFallBehaviourEnabledSet91.SetValue(Value:TGuiNativeBoolean91);
begin
StoredValue:=Value;
NativeState34:=0;
end;
procedure TTXTurnObjectBehaviourEnabledSet91.SetValue(Value:TGuiNativeBoolean91);
begin
StoredValue:=Value;
NativeState10:=0;
end;

procedure TTXProjectUseMultithreadedModeSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTXProjectUseMultithreadedModeSet91.SetValue(Value:TGuiNativeBoolean91);
begin
StoredValue:=Value;
NativeNotify;
end;
procedure TTXMiniMapCameraSet91.SetValue(Value:TGuiNativeTOSWCamera91);
begin
StoredValue:=Value;
NativeState190:=0;
end;
procedure TTXMiniMapTextureWidthSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTXMiniMapTextureWidthSet91.SetValue(Value:TGuiNativeInteger91);
begin
StoredValue:=Value;
NativeNotify;
end;
procedure TTXMiniMapTextureHeightSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTXMiniMapTextureHeightSet91.SetValue(Value:TGuiNativeInteger91);
begin
StoredValue:=Value;
NativeNotify;
end;
procedure TTSpriteAnimFrameOffsetXSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTSpriteAnimFrameOffsetXSet91.SetValue(Value:TGuiNativeInteger91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTSpriteAnimFrameOffsetYSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTSpriteAnimFrameOffsetYSet91.SetValue(Value:TGuiNativeInteger91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTSpriteAnimFrameWidthSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTSpriteAnimFrameWidthSet91.SetValue(Value:TGuiNativeInteger91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTSpriteAnimFrameHeightSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTSpriteAnimFrameHeightSet91.SetValue(Value:TGuiNativeInteger91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTSpriteAnimMarginsLeftSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTSpriteAnimMarginsLeftSet91.SetValue(Value:TGuiNativeInteger91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTSpriteAnimMarginsTopSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTSpriteAnimMarginsTopSet91.SetValue(Value:TGuiNativeInteger91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTSpriteAnimMarginsRightSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTSpriteAnimMarginsRightSet91.SetValue(Value:TGuiNativeInteger91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTSpriteAnimMarginsBottomSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTSpriteAnimMarginsBottomSet91.SetValue(Value:TGuiNativeInteger91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTSpriteAnimationFrameWidthSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTSpriteAnimationFrameWidthSet91.SetValue(Value:TGuiNativeInteger91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTSpriteAnimationFrameHeightSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTSpriteAnimationFrameHeightSet91.SetValue(Value:TGuiNativeInteger91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTSpriteAnimationDimensionsSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTSpriteAnimationDimensionsSet91.SetValue(Value:TGuiNativeTSpriteFrameDimensions91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTSpriteAnimationIntervalSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTSpriteAnimationIntervalSet91.SetValue(Value:TGuiNativeInteger91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
procedure TTOSWAnimatedSpriteIntervalSet91.SetValue(Value:TGuiNativeInteger91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;
procedure TTOSWAnimatedSpriteAnimationModeSet91.SetValue(Value:TGuiNativeTSpriteAnimationMode91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;
procedure TTOSWAnimatedSpriteMirrorUSet91.SetValue(Value:TGuiNativeBoolean91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;
procedure TTOSWAnimatedSpriteMirrorVSet91.SetValue(Value:TGuiNativeBoolean91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;
procedure TTXTriggerManagerDateTimeManagerSet91.SetValue(Value:TGuiNativeTXDateTimeManager91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;
procedure TTOSWDummyCubeCamInvarianceModeSet91.SetValue(Value:TGuiNativeTOSWCameraInvarianceMode91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
end;
end;




procedure TTOSWThorFXManagerMaxPointsSet91.NativeNotify;begin raise Exception.Create('Retained native GUI notification boundary');end;
procedure TTOSWThorFXManagerMaxPointsSet91.SetValue(Value:TGuiNativeInteger91);
begin
if Value<>StoredValue then begin
StoredValue:=Value;
NativeNotify;
end;
end;
end.
