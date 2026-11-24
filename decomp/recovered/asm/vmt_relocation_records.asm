; PE IMAGE_REL_BASED_HIGHLOW for Delphi 32-bit virtual method pointer slots.
bits 32
%macro vmt_slots 3
  %assign slot %2
  %rep %3
    dw (3 << 12) | ((%1 + slot * 4) & 0xfff)
    %assign slot slot + 1
  %endrep
%endmacro
  incbin "../opaque.bin", 5244928, 6606
  vmt_slots 0x418cbc, 0, 15 ; TCustomVariantType
  incbin "../opaque.bin", 5251564, 2820
  vmt_slots 0x4223a0, 0, 4 ; TList
  incbin "../opaque.bin", 5254392, 76
  vmt_slots 0x4224d0, 0, 3 ; TPersistent
  incbin "../opaque.bin", 5254474, 46
  vmt_slots 0x4225c0, 0, 4 ; TInterfacedPersistent
  incbin "../opaque.bin", 5254528, 34
  vmt_slots 0x422674, 0, 8 ; TCollectionItem
  incbin "../opaque.bin", 5254578, 38
  vmt_slots 0x42272c, 0, 10 ; TCollection
  incbin "../opaque.bin", 5254636, 42
  vmt_slots 0x422800, 0, 10 ; TOwnedCollection
  incbin "../opaque.bin", 5254698, 38
  vmt_slots 0x4228f4, 0, 32 ; TStrings
  incbin "../opaque.bin", 5254800, 36
  vmt_slots 0x422a24, 0, 38 ; TStringList
  incbin "../opaque.bin", 5254912, 28
  vmt_slots 0x422b3c, 0, 7 ; TStream
  incbin "../opaque.bin", 5254954, 28
  vmt_slots 0x422be0, 0, 7 ; THandleStream
  incbin "../opaque.bin", 5254996, 22
  vmt_slots 0x422c58, 0, 7 ; TFileStream
  incbin "../opaque.bin", 5255032, 22
  vmt_slots 0x422ccc, 0, 7 ; TCustomMemoryStream
  incbin "../opaque.bin", 5255068, 22
  vmt_slots 0x422d48, 0, 8 ; TMemoryStream
  incbin "../opaque.bin", 5255106, 24
  vmt_slots 0x422dc4, 0, 7 ; TStringStream
  incbin "../opaque.bin", 5255144, 24
  vmt_slots 0x422e4c, 0, 7 ; TResourceStream
  incbin "../opaque.bin", 5255182, 54
  vmt_slots 0x422fd8, 0, 10 ; TStreamAdapter
  incbin "../opaque.bin", 5255256, 8
  vmt_slots 0x422fd8, 10, 1 ; TStreamAdapter
  incbin "../opaque.bin", 5255266, 44
  vmt_slots 0x4230bc, 0, 4 ; TFiler
  incbin "../opaque.bin", 5255318, 24
  vmt_slots 0x423120, 0, 10 ; TReader
  incbin "../opaque.bin", 5255362, 26
  vmt_slots 0x4231b0, 0, 5 ; TWriter
  incbin "../opaque.bin", 5255398, 46
  vmt_slots 0x423280, 0, 2 ; TThread
  incbin "../opaque.bin", 5255448, 60
  vmt_slots 0x4233f4, 0, 12 ; TComponent
  incbin "../opaque.bin", 5255532, 66
  vmt_slots 0x423554, 0, 8 ; TBasicActionLink
  incbin "../opaque.bin", 5255614, 26
  vmt_slots 0x4235d4, 0, 18 ; TBasicAction
  incbin "../opaque.bin", 5255676, 776
  vmt_slots 0x4289b4, 0, 1 ; TPropFixup
  incbin "../opaque.bin", 5256454, 26
  vmt_slots 0x428a2c, 0, 1 ; TPropIntfFixup
  incbin "../opaque.bin", 5256482, 1414
  vmt_slots 0x42fe58, 0, 3 ; TGraphicsObject
  incbin "../opaque.bin", 5257902, 40
  vmt_slots 0x42ff2c, 0, 3 ; TFont
  incbin "../opaque.bin", 5257948, 82
  vmt_slots 0x4300a8, 0, 3 ; TPen
  incbin "../opaque.bin", 5258036, 52
  vmt_slots 0x4301a8, 0, 3 ; TBrush
  incbin "../opaque.bin", 5258094, 42
  vmt_slots 0x43026c, 0, 6 ; TCanvas
  incbin "../opaque.bin", 5258148, 76
  vmt_slots 0x4304c8, 0, 25 ; TGraphic
  incbin "../opaque.bin", 5258274, 50
  vmt_slots 0x43061c, 0, 4 ; TPicture
  incbin "../opaque.bin", 5258332, 34
  vmt_slots 0x4306c8, 0, 1 ; TSharedImage
  incbin "../opaque.bin", 5258368, 22
  vmt_slots 0x430728, 0, 1 ; TMetafileImage
  incbin "../opaque.bin", 5258392, 24
  vmt_slots 0x430788, 0, 25 ; TMetafile
  incbin "../opaque.bin", 5258466, 28
  vmt_slots 0x430868, 0, 1 ; TBitmapImage
  incbin "../opaque.bin", 5258496, 24
  vmt_slots 0x4308c8, 0, 28 ; TBitmap
  incbin "../opaque.bin", 5258576, 28
  vmt_slots 0x4309b0, 0, 1 ; TIconImage
  incbin "../opaque.bin", 5258606, 24
  vmt_slots 0x430a0c, 0, 25 ; TIcon
  incbin "../opaque.bin", 5258680, 504
  vmt_slots 0x434588, 0, 4 ; TFileFormatsList
  incbin "../opaque.bin", 5259192, 254
  vmt_slots 0x43621c, 0, 6 ; TBitmapCanvas
  incbin "../opaque.bin", 5259458, 640
  vmt_slots 0x43a4a0, 0, 4 ; TObjectList
  incbin "../opaque.bin", 5260106, 22
  vmt_slots 0x43a508, 0, 4 ; TComponentList
  incbin "../opaque.bin", 5260136, 22
  vmt_slots 0x43a574, 0, 3 ; TOrderedList
  incbin "../opaque.bin", 5260164, 22
  vmt_slots 0x43a5dc, 0, 3 ; TStack
  incbin "../opaque.bin", 5260192, 24
  vmt_slots 0x43a730, 0, 12 ; TComponentListNexus
  incbin "../opaque.bin", 5260240, 540
  vmt_slots 0x43c3a8, 0, 2 ; TSynchroObject
  incbin "../opaque.bin", 5260784, 22
  vmt_slots 0x43c40c, 0, 2 ; THandleObject
  incbin "../opaque.bin", 5260810, 22
  vmt_slots 0x43c470, 0, 2 ; TEvent
  incbin "../opaque.bin", 5260836, 22
  vmt_slots 0x43c4cc, 0, 2 ; TSimpleEvent
  incbin "../opaque.bin", 5260862, 22
  vmt_slots 0x43c530, 0, 2 ; TCriticalSection
  incbin "../opaque.bin", 5260888, 402
  vmt_slots 0x43d228, 0, 51 ; TToolWindow
  incbin "../opaque.bin", 5261392, 40
  vmt_slots 0x43d390, 0, 61 ; TToolDockForm
  incbin "../opaque.bin", 5261554, 184
  vmt_slots 0x43ded8, 0, 16 ; TCommonDialog
  incbin "../opaque.bin", 5261770, 86
  vmt_slots 0x43e2ac, 0, 17 ; TOpenDialog
  incbin "../opaque.bin", 5261890, 84
  vmt_slots 0x43e5a4, 0, 17 ; TSaveDialog
  incbin "../opaque.bin", 5262008, 42
  vmt_slots 0x43e768, 0, 16 ; TFindDialog
  incbin "../opaque.bin", 5262082, 44
  vmt_slots 0x43e89c, 0, 16 ; TReplaceDialog
  incbin "../opaque.bin", 5262158, 202
  vmt_slots 0x43f710, 0, 50 ; TRedirectorWindow
  incbin "../opaque.bin", 5262460, 82
  vmt_slots 0x43fef0, 0, 61 ; TMessageForm
  incbin "../opaque.bin", 5262664, 272
  vmt_slots 0x44113c, 0, 36 ; TImage
  incbin "../opaque.bin", 5263008, 138
  vmt_slots 0x441768, 0, 36 ; TBevel
  incbin "../opaque.bin", 5263218, 70
  vmt_slots 0x441984, 0, 12 ; TTimer
  incbin "../opaque.bin", 5263312, 46
  vmt_slots 0x441a98, 0, 51 ; TCustomPanel
  incbin "../opaque.bin", 5263460, 44
  vmt_slots 0x441c14, 0, 51 ; TPanel
  incbin "../opaque.bin", 5263606, 238
  vmt_slots 0x4425ec, 0, 38 ; TSplitter
  incbin "../opaque.bin", 5263920, 90
  vmt_slots 0x442908, 0, 37 ; TBoundLabel
  incbin "../opaque.bin", 5264084, 156
  vmt_slots 0x442f10, 0, 58 ; TCustomLabeledEdit
  incbin "../opaque.bin", 5264356, 44
  vmt_slots 0x44309c, 0, 58 ; TLabeledEdit
  incbin "../opaque.bin", 5264516, 686
  vmt_slots 0x4460b0, 0, 7 ; TClipboard
  incbin "../opaque.bin", 5265216, 146
  vmt_slots 0x4469dc, 0, 31 ; TSpeedButtonActionLink
  incbin "../opaque.bin", 5265424, 26
  vmt_slots 0x446abc, 0, 36 ; TSpeedButton
  incbin "../opaque.bin", 5265522, 188
  vmt_slots 0x44700c, 0, 17 ; TGlyphList
  incbin "../opaque.bin", 5265744, 240
  vmt_slots 0x449098, 0, 18 ; TOpenPictureDialog
  incbin "../opaque.bin", 5266020, 44
  vmt_slots 0x4491b8, 0, 51 ; TSilentPaintPanel
  incbin "../opaque.bin", 5266166, 280
  vmt_slots 0x44a7dc, 0, 11 ; TListControlItem
  incbin "../opaque.bin", 5266468, 50
  vmt_slots 0x44a9b4, 0, 11 ; TListControlItems
  incbin "../opaque.bin", 5266540, 50
  vmt_slots 0x44ab78, 0, 24 ; TCustomListAction
  incbin "../opaque.bin", 5266638, 40
  vmt_slots 0x44acf4, 0, 24 ; TVirtualListAction
  incbin "../opaque.bin", 5266726, 96
  vmt_slots 0x44b040, 0, 11 ; TStaticListItems
  incbin "../opaque.bin", 5266844, 30
  vmt_slots 0x44b0f8, 0, 25 ; TStaticListAction
  incbin "../opaque.bin", 5266924, 82
  vmt_slots 0x44b3fc, 0, 38 ; TListActionLink
  incbin "../opaque.bin", 5267082, 174
  vmt_slots 0x44c5c0, 0, 54 ; TCustomTabControl
  incbin "../opaque.bin", 5267364, 56
  vmt_slots 0x44c76c, 0, 50 ; TTabSheet
  incbin "../opaque.bin", 5267520, 154
  vmt_slots 0x44cd44, 0, 55 ; TPageControl
  incbin "../opaque.bin", 5267784, 258
  vmt_slots 0x44d800, 0, 50 ; TTrackBar
  incbin "../opaque.bin", 5268142, 192
  vmt_slots 0x44df8c, 0, 29 ; TProgressBar
  incbin "../opaque.bin", 5268392, 8
  vmt_slots 0x44df8c, 29, 21 ; TProgressBar
  incbin "../opaque.bin", 5268442, 144
  vmt_slots 0x44e568, 0, 2 ; TConversion
  incbin "../opaque.bin", 5268590, 32
  vmt_slots 0x44e608, 0, 8 ; TListColumn
  incbin "../opaque.bin", 5268638, 68
  vmt_slots 0x44e7cc, 0, 10 ; TListColumns
  incbin "../opaque.bin", 5268726, 34
  vmt_slots 0x44e880, 0, 3 ; TListItem
  incbin "../opaque.bin", 5268766, 32
  vmt_slots 0x44e918, 0, 3 ; TListItems
  incbin "../opaque.bin", 5268804, 32
  vmt_slots 0x44e9a4, 0, 8 ; TWorkArea
  incbin "../opaque.bin", 5268852, 32
  vmt_slots 0x44ea50, 0, 10 ; TWorkAreas
  incbin "../opaque.bin", 5268904, 34
  vmt_slots 0x44eb34, 0, 3 ; TIconOptions
  incbin "../opaque.bin", 5268944, 44
  vmt_slots 0x44ec34, 0, 75 ; TCustomListView
  incbin "../opaque.bin", 5269138, 84
  vmt_slots 0x44ee94, 0, 38 ; TListViewActionLink
  incbin "../opaque.bin", 5269298, 26
  vmt_slots 0x44eff0, 0, 4 ; TToolButtonActionLink
  incbin "../opaque.bin", 5269332, 8
  vmt_slots 0x44eff0, 4, 27 ; TToolButtonActionLink
  incbin "../opaque.bin", 5269394, 26
  vmt_slots 0x44f0d0, 0, 40 ; TToolButton
  incbin "../opaque.bin", 5269500, 246
  vmt_slots 0x44fa94, 0, 56 ; TToolBar
  incbin "../opaque.bin", 5269858, 344
  vmt_slots 0x450734, 0, 13 ; TComboExItem
  incbin "../opaque.bin", 5270228, 36
  vmt_slots 0x450868, 0, 12 ; TComboExItems
  incbin "../opaque.bin", 5270288, 30
  vmt_slots 0x45091c, 0, 34 ; TComboBoxExStrings
  incbin "../opaque.bin", 5270386, 34
  vmt_slots 0x450a34, 0, 68 ; TCustomComboBoxEx
  incbin "../opaque.bin", 5270556, 44
  vmt_slots 0x450c0c, 0, 38 ; TComboBoxExActionLink
  incbin "../opaque.bin", 5270676, 36
  vmt_slots 0x450df4, 0, 32 ; TTabStrings
  incbin "../opaque.bin", 5270776, 332
  vmt_slots 0x454b24, 0, 38 ; TSubItems
  incbin "../opaque.bin", 5271184, 994
  vmt_slots 0x4609c0, 0, 2 ; TThemeServices
  incbin "../opaque.bin", 5272182, 212
  vmt_slots 0x461810, 0, 51 ; TCustomGroupBox
  incbin "../opaque.bin", 5272496, 38
  vmt_slots 0x461980, 0, 51 ; TGroupBox
  incbin "../opaque.bin", 5272636, 190
  vmt_slots 0x4620f8, 0, 37 ; TCustomLabel
  incbin "../opaque.bin", 5272900, 44
  vmt_slots 0x46223c, 0, 37 ; TLabel
  incbin "../opaque.bin", 5273018, 172
  vmt_slots 0x46291c, 0, 58 ; TCustomEdit
  incbin "../opaque.bin", 5273306, 50
  vmt_slots 0x462ad8, 0, 58 ; TEdit
  incbin "../opaque.bin", 5273472, 228
  vmt_slots 0x463420, 0, 60 ; TCustomMemo
  incbin "../opaque.bin", 5273820, 38
  vmt_slots 0x4635ac, 0, 60 ; TMemo
  incbin "../opaque.bin", 5273978, 234
  vmt_slots 0x463fbc, 0, 17 ; TCustomComboBoxStrings
  incbin "../opaque.bin", 5274246, 10
  vmt_slots 0x463fbc, 17, 15 ; TCustomComboBoxStrings
  incbin "../opaque.bin", 5274286, 32
  vmt_slots 0x4640d4, 0, 68 ; TCustomCombo
  incbin "../opaque.bin", 5274454, 64
  vmt_slots 0x46432c, 0, 71 ; TCustomComboBox
  incbin "../opaque.bin", 5274660, 48
  vmt_slots 0x464514, 0, 71 ; TComboBox
  incbin "../opaque.bin", 5274850, 210
  vmt_slots 0x464ed0, 0, 31 ; TButtonActionLink
  incbin "../opaque.bin", 5275122, 26
  vmt_slots 0x464fac, 0, 21 ; TButtonControl
  incbin "../opaque.bin", 5275190, 10
  vmt_slots 0x464fac, 21, 31 ; TButtonControl
  incbin "../opaque.bin", 5275262, 40
  vmt_slots 0x465120, 0, 53 ; TButton
  incbin "../opaque.bin", 5275408, 176
  vmt_slots 0x46583c, 0, 53 ; TCustomCheckBox
  incbin "../opaque.bin", 5275690, 46
  vmt_slots 0x4659e0, 0, 53 ; TCheckBox
  incbin "../opaque.bin", 5275842, 222
  vmt_slots 0x4662c0, 0, 64 ; TCustomListBox
  incbin "../opaque.bin", 5276192, 70
  vmt_slots 0x4664e4, 0, 64 ; TListBox
  incbin "../opaque.bin", 5276390, 240
  vmt_slots 0x466f48, 0, 46 ; TCustomStaticText
  incbin "../opaque.bin", 5276722, 10
  vmt_slots 0x466f48, 46, 4 ; TCustomStaticText
  incbin "../opaque.bin", 5276740, 38
  vmt_slots 0x4670b4, 0, 50 ; TStaticText
  incbin "../opaque.bin", 5276878, 184
  vmt_slots 0x46780c, 0, 32 ; TMemoStrings
  incbin "../opaque.bin", 5277126, 30
  vmt_slots 0x467910, 0, 32 ; TComboBoxStrings
  incbin "../opaque.bin", 5277220, 30
  vmt_slots 0x467a1c, 0, 32 ; TListBoxStrings
  incbin "../opaque.bin", 5277314, 576
  vmt_slots 0x46e26c, 0, 21 ; THintAction
  incbin "../opaque.bin", 5277932, 266
  vmt_slots 0x46f0f4, 0, 18 ; TContainedAction
  incbin "../opaque.bin", 5278234, 58
  vmt_slots 0x46f2b0, 0, 14 ; TCustomActionList
  incbin "../opaque.bin", 5278320, 38
  vmt_slots 0x46f38c, 0, 14 ; TActionList
  incbin "../opaque.bin", 5278386, 44
  vmt_slots 0x46f518, 0, 38 ; TShortCutList
  incbin "../opaque.bin", 5278506, 40
  vmt_slots 0x46f670, 0, 21 ; TCustomAction
  incbin "../opaque.bin", 5278588, 40
  vmt_slots 0x46f778, 0, 21 ; TAction
  incbin "../opaque.bin", 5278670, 86
  vmt_slots 0x46fa80, 0, 30 ; TActionLink
  incbin "../opaque.bin", 5278816, 138
  vmt_slots 0x470bd4, 0, 3 ; TControlScrollBar
  incbin "../opaque.bin", 5278960, 84
  vmt_slots 0x470e70, 0, 53 ; TScrollingWinControl
  incbin "../opaque.bin", 5279150, 70
  vmt_slots 0x4710d8, 0, 53 ; TScrollBox
  incbin "../opaque.bin", 5279326, 278
  vmt_slots 0x471dd8, 0, 61 ; TCustomForm
  incbin "../opaque.bin", 5279726, 166
  vmt_slots 0x4720dc, 0, 61 ; TForm
  incbin "../opaque.bin", 5280014, 392
  vmt_slots 0x472e7c, 0, 61 ; TCustomDockForm
  incbin "../opaque.bin", 5280528, 88
  vmt_slots 0x4730ac, 0, 12 ; TScreen
  incbin "../opaque.bin", 5280640, 72
  vmt_slots 0x473300, 0, 12 ; TApplication
  incbin "../opaque.bin", 5280736, 1532
  vmt_slots 0x47e010, 0, 17 ; TCustomImageList
  incbin "../opaque.bin", 5282302, 326
  vmt_slots 0x47fd5c, 0, 31 ; TMenuActionLink
  incbin "../opaque.bin", 5282690, 28
  vmt_slots 0x47fe34, 0, 18 ; TMenuItem
  incbin "../opaque.bin", 5282754, 156
  vmt_slots 0x480258, 0, 15 ; TMenu
  incbin "../opaque.bin", 5282940, 40
  vmt_slots 0x48034c, 0, 15 ; TMainMenu
  incbin "../opaque.bin", 5283010, 82
  vmt_slots 0x480630, 0, 17 ; TPopupMenu
  incbin "../opaque.bin", 5283126, 76
  vmt_slots 0x4808d4, 0, 5 ; TPopupList
  incbin "../opaque.bin", 5283212, 22
  vmt_slots 0x480940, 0, 3 ; TMenuItemStack
  incbin "../opaque.bin", 5283240, 678
  vmt_slots 0x48624c, 0, 9 ; TDragObject
  incbin "../opaque.bin", 5283936, 28
  vmt_slots 0x4862f0, 0, 11 ; TBaseDragControlObject
  incbin "../opaque.bin", 5283986, 28
  vmt_slots 0x4863b4, 0, 11 ; TDragControlObject
  incbin "../opaque.bin", 5284036, 22
  vmt_slots 0x486440, 0, 11 ; TDragControlObjectEx
  incbin "../opaque.bin", 5284080, 22
  vmt_slots 0x4864d0, 0, 15 ; TDragDockObject
  incbin "../opaque.bin", 5284132, 28
  vmt_slots 0x486594, 0, 15 ; TDragDockObjectEx
  incbin "../opaque.bin", 5284190, 24
  vmt_slots 0x486630, 0, 6 ; TControlCanvas
  incbin "../opaque.bin", 5284226, 28
  vmt_slots 0x4866d0, 0, 31 ; TControlActionLink
  incbin "../opaque.bin", 5284316, 54
  vmt_slots 0x48694c, 0, 5 ; TSizeConstraints
  incbin "../opaque.bin", 5284380, 230
  vmt_slots 0x487200, 0, 35 ; TControl
  incbin "../opaque.bin", 5284680, 220
  vmt_slots 0x487610, 0, 31 ; TWinControlActionLink
  incbin "../opaque.bin", 5284962, 58
  vmt_slots 0x4878e4, 0, 50 ; TWinControl
  incbin "../opaque.bin", 5285120, 246
  vmt_slots 0x487cc0, 0, 36 ; TGraphicControl
  incbin "../opaque.bin", 5285438, 34
  vmt_slots 0x487de0, 0, 51 ; TCustomControl
  incbin "../opaque.bin", 5285574, 34
  vmt_slots 0x487f3c, 0, 49 ; THintWindow
  incbin "../opaque.bin", 5285706, 10
  vmt_slots 0x487f3c, 49, 7 ; THintWindow
  incbin "../opaque.bin", 5285730, 38
  vmt_slots 0x4880b8, 0, 17 ; TDragImageList
  incbin "../opaque.bin", 5285802, 30
  vmt_slots 0x488184, 0, 17 ; TImageList
  incbin "../opaque.bin", 5285866, 112
  vmt_slots 0x4884f0, 0, 11 ; TDockTree
  incbin "../opaque.bin", 5286000, 46
  vmt_slots 0x4885c8, 0, 60 ; TCustomListControl
  incbin "../opaque.bin", 5286166, 30
  vmt_slots 0x488748, 0, 62 ; TCustomMultiSelectListControl
  incbin "../opaque.bin", 5286320, 76
  vmt_slots 0x488d6c, 0, 4 ; TSiteList
  incbin "../opaque.bin", 5286404, 1642
  vmt_slots 0x4974ec, 0, 7 ; TCustomZlibStream
  incbin "../opaque.bin", 5288060, 24
  vmt_slots 0x497570, 0, 7 ; TCompressionStream
  incbin "../opaque.bin", 5288098, 22
  vmt_slots 0x4975ec, 0, 7 ; TDecompressionStream
  incbin "../opaque.bin", 5288134, 684
  vmt_slots 0x4a148c, 0, 10 ; TOSWMemoryStream
  incbin "../opaque.bin", 5288838, 24
  vmt_slots 0x4a1524, 0, 8 ; TOSWProgressStream
  incbin "../opaque.bin", 5288878, 24
  vmt_slots 0x4a15a4, 0, 10 ; TOSWDMemoryStream
  incbin "../opaque.bin", 5288922, 26
  vmt_slots 0x4a163c, 0, 10 ; TOSWZipWriter
  incbin "../opaque.bin", 5288968, 24
  vmt_slots 0x4a16d0, 0, 10 ; TOSWZipReader
  incbin "../opaque.bin", 5289012, 658
  vmt_slots 0x4a8838, 0, 17 ; TBaseList
  incbin "../opaque.bin", 5289704, 30
  vmt_slots 0x4a8900, 0, 27 ; TBaseVectorList
  incbin "../opaque.bin", 5289788, 30
  vmt_slots 0x4a89f8, 0, 27 ; TAffineVectorList
  incbin "../opaque.bin", 5289872, 30
  vmt_slots 0x4a8af8, 0, 27 ; TVectorList
  incbin "../opaque.bin", 5289956, 30
  vmt_slots 0x4a8be8, 0, 27 ; TMatrixList
  incbin "../opaque.bin", 5290040, 30
  vmt_slots 0x4a8cd8, 0, 17 ; TTexPointList
  incbin "../opaque.bin", 5290104, 30
  vmt_slots 0x4a8da8, 0, 17 ; TIntegerList
  incbin "../opaque.bin", 5290168, 30
  vmt_slots 0x4a8e78, 0, 17 ; TSingleList
  incbin "../opaque.bin", 5290232, 30
  vmt_slots 0x4a8f40, 0, 17 ; TByteList
  incbin "../opaque.bin", 5290296, 40
  vmt_slots 0x4a9008, 0, 27 ; TQuaternionList
  incbin "../opaque.bin", 5290390, 30
  vmt_slots 0x4a9100, 0, 17 ; TPtrList
  incbin "../opaque.bin", 5290454, 106
  vmt_slots 0x4aace4, 0, 2 ; TRegExpr
  incbin "../opaque.bin", 5290564, 7518
  vmt_slots 0x4bf1ec, 0, 13 ; TOSWContext
  incbin "../opaque.bin", 5298108, 22
  vmt_slots 0x4bf278, 0, 4 ; TOSWContextHandle
  incbin "../opaque.bin", 5298138, 28
  vmt_slots 0x4bf318, 0, 4 ; TOSWVirtualHandle
  incbin "../opaque.bin", 5298174, 22
  vmt_slots 0x4bf388, 0, 4 ; TOSWListHandle
  incbin "../opaque.bin", 5298204, 22
  vmt_slots 0x4bf3f4, 0, 4 ; TOSWTextureHandle
  incbin "../opaque.bin", 5298234, 28
  vmt_slots 0x4bf494, 0, 4 ; TOSWOcclusionQueryHandle
  incbin "../opaque.bin", 5298270, 22
  vmt_slots 0x4bf50c, 0, 4 ; TOSWGLSLHandle
  incbin "../opaque.bin", 5298300, 28
  vmt_slots 0x4bf5a4, 0, 4 ; TOSWShaderHandle
  incbin "../opaque.bin", 5298336, 22
  vmt_slots 0x4bf614, 0, 4 ; TOSWVertexShaderHandle
  incbin "../opaque.bin", 5298366, 22
  vmt_slots 0x4bf688, 0, 4 ; TOSWFragmentShaderHandle
  incbin "../opaque.bin", 5298396, 22
  vmt_slots 0x4bf700, 0, 4 ; TOSWProgramHandle
  incbin "../opaque.bin", 5298426, 28
  vmt_slots 0x4bf7a0, 0, 4 ; TOSWRBOHandle
  incbin "../opaque.bin", 5298462, 22
  vmt_slots 0x4bf80c, 0, 4 ; TOSWFBOHandle
  incbin "../opaque.bin", 5298492, 576
  vmt_slots 0x4c1ff8, 0, 2 ; TOSWBitmap32
  incbin "../opaque.bin", 5299072, 8
  vmt_slots 0x4c1ff8, 2, 1 ; TOSWBitmap32
  incbin "../opaque.bin", 5299082, 82
  vmt_slots 0x4c2f0c, 0, 13 ; TOSWApplicationFileIO
  incbin "../opaque.bin", 5299190, 50
  vmt_slots 0x4c3060, 0, 11 ; TDataFile
  incbin "../opaque.bin", 5299262, 256
  vmt_slots 0x4c4078, 0, 13 ; TOSWCollectionItem
  incbin "../opaque.bin", 5299544, 40
  vmt_slots 0x4c4180, 0, 7 ; TOSWCollection
  incbin "../opaque.bin", 5299598, 148
  vmt_slots 0x4c5afc, 0, 1 ; TOSWSilhouette
  incbin "../opaque.bin", 5299748, 22
  vmt_slots 0x4c5b5c, 0, 4 ; TBaseConnectivity
  incbin "../opaque.bin", 5299778, 22
  vmt_slots 0x4c5bcc, 0, 5 ; TConnectivity
  incbin "../opaque.bin", 5299810, 114
  vmt_slots 0x4c659c, 0, 44 ; TOSWBaseSceneObject
  incbin "../opaque.bin", 5300012, 38
  vmt_slots 0x4c66f8, 0, 30 ; TOSWBaseBehaviour
  incbin "../opaque.bin", 5300110, 30
  vmt_slots 0x4c67fc, 0, 30 ; TOSWBehaviour
  incbin "../opaque.bin", 5300200, 32
  vmt_slots 0x4c68f8, 0, 7 ; TOSWBehaviours
  incbin "../opaque.bin", 5300246, 32
  vmt_slots 0x4c69a4, 0, 41 ; TOSWObjectEffect
  incbin "../opaque.bin", 5300360, 30
  vmt_slots 0x4c6ad4, 0, 41 ; TOSWObjectPostEffect
  incbin "../opaque.bin", 5300472, 30
  vmt_slots 0x4c6c0c, 0, 41 ; TOSWObjectPrePostEffect
  incbin "../opaque.bin", 5300584, 32
  vmt_slots 0x4c6d48, 0, 7 ; TOSWObjectEffects
  incbin "../opaque.bin", 5300630, 34
  vmt_slots 0x4c6df8, 0, 44 ; TOSWCustomSceneObject
  incbin "../opaque.bin", 5300752, 32
  vmt_slots 0x4c6f4c, 0, 44 ; TOSWSceneRootObject
  incbin "../opaque.bin", 5300872, 38
  vmt_slots 0x4c708c, 0, 44 ; TOSWImmaterialSceneObject
  incbin "../opaque.bin", 5300998, 94
  vmt_slots 0x4c73f0, 0, 44 ; TOSWCameraInvariantObject
  incbin "../opaque.bin", 5301180, 30
  vmt_slots 0x4c753c, 0, 44 ; TOSWSceneObject
  incbin "../opaque.bin", 5301298, 102
  vmt_slots 0x4c78f8, 0, 44 ; TOSWDirectOpenGL
  incbin "../opaque.bin", 5301488, 50
  vmt_slots 0x4c7ae8, 0, 44 ; TOSWRenderPoint
  incbin "../opaque.bin", 5301626, 34
  vmt_slots 0x4c7c3c, 0, 44 ; TOSWProxyObject
  incbin "../opaque.bin", 5301748, 94
  vmt_slots 0x4c7fac, 0, 21 ; TOSWLightSource
  incbin "../opaque.bin", 5301884, 8
  vmt_slots 0x4c7fac, 21, 23 ; TOSWLightSource
  incbin "../opaque.bin", 5301938, 94
  vmt_slots 0x4c83d0, 0, 44 ; TOSWCamera
  incbin "../opaque.bin", 5302120, 88
  vmt_slots 0x4c8744, 0, 15 ; TOSWScene
  incbin "../opaque.bin", 5302238, 52
  vmt_slots 0x4c890c, 0, 5 ; TOSWFogEnvironment
  incbin "../opaque.bin", 5302300, 68
  vmt_slots 0x4c8ba8, 0, 5 ; TOSWSceneBuffer
  incbin "../opaque.bin", 5302378, 142
  vmt_slots 0x4c90f4, 0, 17 ; TOSWNonVisualViewer
  incbin "../opaque.bin", 5302554, 66
  vmt_slots 0x4c92bc, 0, 17 ; TOSWMemoryViewer
  incbin "../opaque.bin", 5302654, 872
  vmt_slots 0x4d2e30, 0, 1 ; TJPEGData
  incbin "../opaque.bin", 5303528, 24
  vmt_slots 0x4d2e8c, 0, 25 ; TJPEGImage
  incbin "../opaque.bin", 5303602, 922
  vmt_slots 0x4e621c, 0, 8 ; TOSWGraphicFormatItem
  incbin "../opaque.bin", 5304540, 34
  vmt_slots 0x4e62f4, 0, 11 ; TOSWGraphicFormats
  incbin "../opaque.bin", 5304596, 92
  vmt_slots 0x4e6738, 0, 1 ; TOSWBlankTIE
  incbin "../opaque.bin", 5304690, 22
  vmt_slots 0x4e6798, 0, 1 ; TOSWPersistentTIE
  incbin "../opaque.bin", 5304714, 22
  vmt_slots 0x4e67fc, 0, 1 ; TOSWPicFileTIE
  incbin "../opaque.bin", 5304738, 98
  vmt_slots 0x4e6cf0, 0, 5 ; TOSWColor
  incbin "../opaque.bin", 5304846, 60
  vmt_slots 0x4e6f54, 0, 17 ; TOSWTextureImage
  incbin "../opaque.bin", 5304940, 38
  vmt_slots 0x4e7028, 0, 17 ; TOSWRefTextureImage
  incbin "../opaque.bin", 5305012, 28
  vmt_slots 0x4e70fc, 0, 1 ; TOSWTextureImageEditor
  incbin "../opaque.bin", 5305042, 24
  vmt_slots 0x4e7164, 0, 17 ; TOSWBlankImage
  incbin "../opaque.bin", 5305100, 38
  vmt_slots 0x4e7270, 0, 17 ; TOSWPictureImage
  incbin "../opaque.bin", 5305172, 30
  vmt_slots 0x4e7344, 0, 17 ; TOSWPersistentImage
  incbin "../opaque.bin", 5305236, 38
  vmt_slots 0x4e743c, 0, 17 ; TOSWPicFileImage
  incbin "../opaque.bin", 5305308, 38
  vmt_slots 0x4e7548, 0, 17 ; TOSWDDSImage
  incbin "../opaque.bin", 5305380, 44
  vmt_slots 0x4e7690, 0, 17 ; TOSWCubeMapImage
  incbin "../opaque.bin", 5305458, 68
  vmt_slots 0x4e784c, 0, 17 ; TOSWFloatDataImage
  incbin "../opaque.bin", 5305560, 38
  vmt_slots 0x4e7960, 0, 26 ; TOSWShader
  incbin "../opaque.bin", 5305650, 102
  vmt_slots 0x4e7ea8, 0, 8 ; TOSWTexture
  incbin "../opaque.bin", 5305768, 182
  vmt_slots 0x4e8374, 0, 8 ; TOSWTextureExItem
  incbin "../opaque.bin", 5305966, 50
  vmt_slots 0x4e84c4, 0, 10 ; TOSWTextureEx
  incbin "../opaque.bin", 5306036, 32
  vmt_slots 0x4e857c, 0, 1 ; TOSWShaderTexExItem
  incbin "../opaque.bin", 5306070, 24
  vmt_slots 0x4e85f4, 0, 1 ; TOSWShaderTexEx
  incbin "../opaque.bin", 5306096, 32
  vmt_slots 0x4e869c, 0, 5 ; TOSWFaceProperties
  incbin "../opaque.bin", 5306138, 72
  vmt_slots 0x4e893c, 0, 8 ; TOSWLibTexture
  incbin "../opaque.bin", 5306226, 34
  vmt_slots 0x4e89f8, 0, 10 ; TOSWTextureLibrary
  incbin "../opaque.bin", 5306280, 34
  vmt_slots 0x4e8ac4, 0, 5 ; TOSWMaterial
  incbin "../opaque.bin", 5306324, 110
  vmt_slots 0x4e8dcc, 0, 8 ; TOSWLibMaterial
  incbin "../opaque.bin", 5306450, 72
  vmt_slots 0x4e8ff8, 0, 2 ; TOSWLibMaterials
  incbin "../opaque.bin", 5306526, 10
  vmt_slots 0x4e8ff8, 2, 8 ; TOSWLibMaterials
  incbin "../opaque.bin", 5306552, 32
  vmt_slots 0x4e90b0, 0, 15 ; TOSWMaterialLibrary
  incbin "../opaque.bin", 5306614, 1278
  vmt_slots 0x4f29b8, 0, 5 ; TVertexList
  incbin "../opaque.bin", 5307902, 30
  vmt_slots 0x4f2a4c, 0, 44 ; TOSWMesh
  incbin "../opaque.bin", 5308020, 346
  vmt_slots 0x4f517c, 0, 5 ; TFaceGroupConnectivity
  incbin "../opaque.bin", 5308376, 22
  vmt_slots 0x4f51f4, 0, 4 ; TOSWBaseMeshConnectivity
  incbin "../opaque.bin", 5308406, 52
  vmt_slots 0x4f5844, 0, 25 ; TBaseMeshObject
  incbin "../opaque.bin", 5308508, 34
  vmt_slots 0x4f5950, 0, 16 ; TSkeletonFrame
  incbin "../opaque.bin", 5308574, 32
  vmt_slots 0x4f5a38, 0, 20 ; TSkeletonFrameList
  incbin "../opaque.bin", 5308646, 30
  vmt_slots 0x4f5b24, 0, 24 ; TSkeletonBoneList
  incbin "../opaque.bin", 5308724, 30
  vmt_slots 0x4f5c1c, 0, 24 ; TSkeletonRootBoneList
  incbin "../opaque.bin", 5308802, 32
  vmt_slots 0x4f5d1c, 0, 24 ; TSkeletonBone
  incbin "../opaque.bin", 5308882, 32
  vmt_slots 0x4f5e1c, 0, 20 ; TSkeletonColliderList
  incbin "../opaque.bin", 5308954, 30
  vmt_slots 0x4f5f0c, 0, 16 ; TSkeleton
  incbin "../opaque.bin", 5309016, 30
  vmt_slots 0x4f5fd4, 0, 11 ; TMeshObject
  incbin "../opaque.bin", 5309068, 8
  vmt_slots 0x4f5fd4, 11, 19 ; TMeshObject
  incbin "../opaque.bin", 5309114, 30
  vmt_slots 0x4f60d8, 0, 23 ; TMeshObjectList
  incbin "../opaque.bin", 5309190, 30
  vmt_slots 0x4f61c8, 0, 25 ; TMeshMorphTarget
  incbin "../opaque.bin", 5309270, 30
  vmt_slots 0x4f62c4, 0, 20 ; TMeshMorphTargetList
  incbin "../opaque.bin", 5309340, 30
  vmt_slots 0x4f63b4, 0, 30 ; TMorphableMeshObject
  incbin "../opaque.bin", 5309430, 32
  vmt_slots 0x4f64cc, 0, 30 ; TSkinnedMeshObject
  incbin "../opaque.bin", 5309522, 34
  vmt_slots 0x4f65f4, 0, 29 ; TFaceGroup
  incbin "../opaque.bin", 5309614, 32
  vmt_slots 0x4f6708, 0, 29 ; TFGVertexIndexList
  incbin "../opaque.bin", 5309704, 30
  vmt_slots 0x4f6818, 0, 29 ; TFGVertexNormalTexIndexList
  incbin "../opaque.bin", 5309792, 30
  vmt_slots 0x4f6938, 0, 29 ; TFGIndexTexCoordList
  incbin "../opaque.bin", 5309880, 30
  vmt_slots 0x4f6a4c, 0, 20 ; TFaceGroups
  incbin "../opaque.bin", 5309950, 34
  vmt_slots 0x4f6b7c, 0, 12 ; TVectorFile
  incbin "../opaque.bin", 5310008, 30
  vmt_slots 0x4f6c38, 0, 57 ; TOSWBaseMesh
  incbin "../opaque.bin", 5310152, 70
  vmt_slots 0x4f6f8c, 0, 20 ; TVectorFileFormatsList
  incbin "../opaque.bin", 5310262, 1972
  vmt_slots 0x50a250, 0, 12 ; TOSWCadencer
  incbin "../opaque.bin", 5312258, 72
  vmt_slots 0x50a52c, 0, 14 ; TOSWCustomCadencedComponent
  incbin "../opaque.bin", 5312358, 30
  vmt_slots 0x50a608, 0, 14 ; TOSWCadencedComponent
  incbin "../opaque.bin", 5312416, 268
  vmt_slots 0x50bbe8, 0, 23 ; TOSWPerlinPFXManager
  incbin "../opaque.bin", 5312730, 608
  vmt_slots 0x510f14, 0, 44 ; TXSelectionBrush
  incbin "../opaque.bin", 5313426, 284
  vmt_slots 0x512a14, 0, 3 ; TOSWSoundSampling
  incbin "../opaque.bin", 5313716, 38
  vmt_slots 0x512b30, 0, 16 ; TOSWSoundFile
  incbin "../opaque.bin", 5313786, 36
  vmt_slots 0x512c2c, 0, 16 ; TOSWWAVFile
  incbin "../opaque.bin", 5313854, 38
  vmt_slots 0x512d38, 0, 16 ; TOSWMP3File
  incbin "../opaque.bin", 5313924, 38
  vmt_slots 0x512e44, 0, 16 ; TOSWOGGFile
  incbin "../opaque.bin", 5313994, 36
  vmt_slots 0x512f58, 0, 4 ; TOSWSoundFileFormatsList
  incbin "../opaque.bin", 5314038, 116
  vmt_slots 0x513a6c, 0, 3 ; TOSWDataSampleBase
  incbin "../opaque.bin", 5314160, 32
  vmt_slots 0x513b08, 0, 8 ; TOSWSoundSample
  incbin "../opaque.bin", 5314208, 80
  vmt_slots 0x513e8c, 0, 10 ; TOSWSoundSamples
  incbin "../opaque.bin", 5314308, 32
  vmt_slots 0x513f48, 0, 12 ; TOSWSoundLibrary
  incbin "../opaque.bin", 5314364, 52
  vmt_slots 0x5140a4, 0, 8 ; TOSWBaseSoundSource
  incbin "../opaque.bin", 5314432, 100
  vmt_slots 0x514404, 0, 8 ; TOSWSoundSource
  incbin "../opaque.bin", 5314548, 36
  vmt_slots 0x51461c, 0, 26 ; TOSWSoundManager
  incbin "../opaque.bin", 5314636, 32
  vmt_slots 0x514720, 0, 30 ; TOSWBSoundEmitter
  incbin "../opaque.bin", 5314728, 30
  vmt_slots 0x514824, 0, 20 ; TOSWSoundEmittersList
  incbin "../opaque.bin", 5314798, 282
  vmt_slots 0x517160, 0, 20 ; TDSList
  incbin "../opaque.bin", 5315120, 30
  vmt_slots 0x517228, 0, 2 ; TDSToken
  incbin "../opaque.bin", 5315154, 26
  vmt_slots 0x517298, 0, 3 ; TDSTokenizer
  incbin "../opaque.bin", 5315186, 134
  vmt_slots 0x517f98, 0, 11 ; TDSTypeArray
  incbin "../opaque.bin", 5315342, 132
  vmt_slots 0x518788, 0, 2 ; TDSPasToken
  incbin "../opaque.bin", 5315478, 22
  vmt_slots 0x5187e8, 0, 3 ; TDSPasTokenizer
  incbin "../opaque.bin", 5315506, 218
  vmt_slots 0x519248, 0, 19 ; TDSUnit
  incbin "../opaque.bin", 5315762, 318
  vmt_slots 0x51b654, 0, 1 ; TDSWatcher
  incbin "../opaque.bin", 5316082, 154
  vmt_slots 0x51ca44, 0, 23 ; TDSProgramBlock
  incbin "../opaque.bin", 5316282, 22
  vmt_slots 0x51cafc, 0, 22 ; TDSProgram
  incbin "../opaque.bin", 5316348, 138
  vmt_slots 0x51d7a4, 0, 22 ; TDSTypeClass
  incbin "../opaque.bin", 5316530, 62
  vmt_slots 0x51dd8c, 0, 11 ; TDSTypeString
  incbin "../opaque.bin", 5316614, 352
  vmt_slots 0x51eb58, 0, 21 ; TDSBaseObjectList
  incbin "../opaque.bin", 5317008, 30
  vmt_slots 0x51ec38, 0, 10 ; TDSBaseObject
  incbin "../opaque.bin", 5317058, 30
  vmt_slots 0x51ecf4, 0, 10 ; TDSBaseDataObject
  incbin "../opaque.bin", 5317108, 22
  vmt_slots 0x51ed7c, 0, 11 ; TDSTypeBase
  incbin "../opaque.bin", 5317152, 30
  vmt_slots 0x51ee24, 0, 10 ; TDSConstant
  incbin "../opaque.bin", 5317202, 26
  vmt_slots 0x51eec0, 0, 10 ; TDSVariable
  incbin "../opaque.bin", 5317248, 22
  vmt_slots 0x51ef40, 0, 11 ; TDSLabel
  incbin "../opaque.bin", 5317292, 28
  vmt_slots 0x51efe8, 0, 6 ; TDSFunction
  incbin "../opaque.bin", 5317332, 8
  vmt_slots 0x51efe8, 6, 6 ; TDSFunction
  incbin "../opaque.bin", 5317352, 30
  vmt_slots 0x51f094, 0, 22 ; TDSTypeCompileBase
  incbin "../opaque.bin", 5317426, 366
  vmt_slots 0x52145c, 0, 2 ; TX64_Token
  incbin "../opaque.bin", 5317796, 22
  vmt_slots 0x5214bc, 0, 3 ; TX64_Tokenizer
  incbin "../opaque.bin", 5317824, 140
  vmt_slots 0x522018, 0, 1 ; TX64_Mnemonic
  incbin "../opaque.bin", 5317966, 24
  vmt_slots 0x522078, 0, 1 ; TX64_LibMnemonics
  incbin "../opaque.bin", 5317992, 24
  vmt_slots 0x5220ec, 0, 1 ; TX64_Library
  incbin "../opaque.bin", 5318018, 1352
  vmt_slots 0x52d954, 0, 1 ; TX64_InstrStream
  incbin "../opaque.bin", 5319372, 62
  vmt_slots 0x52e648, 0, 1 ; TX64_LinkerProg
  incbin "../opaque.bin", 5319436, 22
  vmt_slots 0x52e6a8, 0, 1 ; TX64_Linker
  incbin "../opaque.bin", 5319460, 108
  vmt_slots 0x52f074, 0, 1 ; TDSCompileProgInfo
  incbin "../opaque.bin", 5319570, 22
  vmt_slots 0x52f0d8, 0, 1 ; TDSCompilerFuncCall
  incbin "../opaque.bin", 5319594, 50
  vmt_slots 0x52f1cc, 0, 10 ; TDSCompiler
  incbin "../opaque.bin", 5319664, 446
  vmt_slots 0x534d78, 0, 20 ; TDSManager
  incbin "../opaque.bin", 5320150, 646
  vmt_slots 0x53ae94, 0, 16 ; TOSWCustomBitmapFont
  incbin "../opaque.bin", 5320828, 34
  vmt_slots 0x53af84, 0, 16 ; TOSWBitmapFont
  incbin "../opaque.bin", 5320894, 56
  vmt_slots 0x53b0f0, 0, 44 ; TOSWFlatText
  incbin "../opaque.bin", 5321038, 490
  vmt_slots 0x53e848, 0, 3 ; TOSWTextAdjust
  incbin "../opaque.bin", 5321534, 48
  vmt_slots 0x53e96c, 0, 44 ; TOSWSpaceText
  incbin "../opaque.bin", 5321670, 34
  vmt_slots 0x53eabc, 0, 44 ; TOSWSpaceText2D
  incbin "../opaque.bin", 5321792, 28
  vmt_slots 0x53ebf8, 0, 4 ; TFontManager
  incbin "../opaque.bin", 5321828, 320
  vmt_slots 0x5414c8, 0, 1 ; TOSWInstancePoolItem
  incbin "../opaque.bin", 5322150, 22
  vmt_slots 0x541530, 0, 1 ; TOSWInstancePoolCollection
  incbin "../opaque.bin", 5322174, 66
  vmt_slots 0x5418b4, 0, 5 ; TOSWSamplingScale
  incbin "../opaque.bin", 5322250, 76
  vmt_slots 0x541bc4, 0, 44 ; TOSWHeightField
  incbin "../opaque.bin", 5322414, 144
  vmt_slots 0x542aac, 0, 28 ; TTGAImage
  incbin "../opaque.bin", 5322614, 310
  vmt_slots 0x543f04, 0, 20 ; TXTileBlockLibrary
  incbin "../opaque.bin", 5322964, 310
  vmt_slots 0x5459cc, 0, 1 ; TXRenderPoolItem
  incbin "../opaque.bin", 5323276, 22
  vmt_slots 0x545a30, 0, 1 ; TXRenderPoolCollection
  incbin "../opaque.bin", 5323300, 22
  vmt_slots 0x545a98, 0, 1 ; TXShaderPoolItem
  incbin "../opaque.bin", 5323324, 22
  vmt_slots 0x545afc, 0, 1 ; TXShaderPoolCollection
  incbin "../opaque.bin", 5323348, 22
  vmt_slots 0x545b64, 0, 1 ; TXRenderShaderLODPoolCollection
  incbin "../opaque.bin", 5323372, 892
  vmt_slots 0x54a914, 0, 1 ; TMaterialList
  incbin "../opaque.bin", 5324266, 22
  vmt_slots 0x54a974, 0, 1 ; TObjectList
  incbin "../opaque.bin", 5324290, 22
  vmt_slots 0x54a9d0, 0, 1 ; TKeyFramer
  incbin "../opaque.bin", 5324314, 24
  vmt_slots 0x54aa2c, 0, 2 ; TFile3DS
  incbin "../opaque.bin", 5324342, 472
  vmt_slots 0x54ef64, 0, 12 ; TOSW3DSVectorFile
  incbin "../opaque.bin", 5324838, 140
  vmt_slots 0x54ffe4, 0, 7 ; TOSWMD2VectorFile
  incbin "../opaque.bin", 5324992, 8
  vmt_slots 0x54ffe4, 7, 5 ; TOSWMD2VectorFile
  incbin "../opaque.bin", 5325010, 124
  vmt_slots 0x5508f0, 0, 8 ; TXAnimation
  incbin "../opaque.bin", 5325150, 52
  vmt_slots 0x550a50, 0, 10 ; TXAnimations
  incbin "../opaque.bin", 5325222, 34
  vmt_slots 0x550b30, 0, 60 ; TXBaseActor
  incbin "../opaque.bin", 5325376, 276
  vmt_slots 0x5539ec, 0, 12 ; TOSWOSMVectorFile
  incbin "../opaque.bin", 5325676, 162
  vmt_slots 0x5545d4, 0, 8 ; TLWChunk
  incbin "../opaque.bin", 5325854, 30
  vmt_slots 0x554670, 0, 8 ; TLWSubChunk
  incbin "../opaque.bin", 5325900, 28
  vmt_slots 0x554710, 0, 5 ; TLWChunkList
  incbin "../opaque.bin", 5325938, 24
  vmt_slots 0x554780, 0, 9 ; TLWParentChunk
  incbin "../opaque.bin", 5325980, 32
  vmt_slots 0x554828, 0, 9 ; TLWPnts
  incbin "../opaque.bin", 5326030, 36
  vmt_slots 0x5548e0, 0, 9 ; TLWPols
  incbin "../opaque.bin", 5326084, 36
  vmt_slots 0x554998, 0, 8 ; TLWVMap
  incbin "../opaque.bin", 5326136, 34
  vmt_slots 0x554a4c, 0, 8 ; TLWTags
  incbin "../opaque.bin", 5326186, 32
  vmt_slots 0x554ae4, 0, 9 ; TLWSurf
  incbin "../opaque.bin", 5326236, 36
  vmt_slots 0x554b9c, 0, 9 ; TLWLayr
  incbin "../opaque.bin", 5326290, 34
  vmt_slots 0x554c4c, 0, 8 ; TLWPTag
  incbin "../opaque.bin", 5326340, 60
  vmt_slots 0x554d6c, 0, 9 ; TLWClip
  incbin "../opaque.bin", 5326418, 340
  vmt_slots 0x55713c, 0, 12 ; TOSWLWOVectorFile
  incbin "../opaque.bin", 5326782, 198
  vmt_slots 0x558090, 0, 12 ; TOSWOSSVectorFile
  incbin "../opaque.bin", 5327004, 86
  vmt_slots 0x558894, 0, 12 ; TOSWOBJVectorFile
  incbin "../opaque.bin", 5327114, 56
  vmt_slots 0x5589c8, 0, 38 ; TOSWMTLFile
  incbin "../opaque.bin", 5327246, 36
  vmt_slots 0x558bd8, 0, 29 ; TOBJFGVertexNormalTexIndexList
  incbin "../opaque.bin", 5327340, 348
  vmt_slots 0x55b508, 0, 1 ; TXMeshObjectsData
  incbin "../opaque.bin", 5327690, 30
  vmt_slots 0x55b5b4, 0, 1 ; TXMeshObjectsLibrary
  incbin "../opaque.bin", 5327722, 74
  vmt_slots 0x55baec, 0, 7 ; TImposter
  incbin "../opaque.bin", 5327810, 60
  vmt_slots 0x55bd70, 0, 18 ; TOSWImposterBuilder
  incbin "../opaque.bin", 5327906, 88
  vmt_slots 0x55c0e4, 0, 8 ; TOSWStaticImposterBuilderCorona
  incbin "../opaque.bin", 5328010, 42
  vmt_slots 0x55c218, 0, 11 ; TOSWStaticImposterBuilderCoronas
  incbin "../opaque.bin", 5328074, 30
  vmt_slots 0x55c304, 0, 7 ; TStaticImposter
  incbin "../opaque.bin", 5328118, 24
  vmt_slots 0x55c37c, 0, 18 ; TOSWStaticImposterBuilder
  incbin "../opaque.bin", 5328178, 474
  vmt_slots 0x560418, 0, 60 ; TXLODActor
  incbin "../opaque.bin", 5328772, 820
  vmt_slots 0x567584, 0, 44 ; TXDummyCollection
  incbin "../opaque.bin", 5329680, 32
  vmt_slots 0x5676c8, 0, 8 ; TXLODActorLibItem
  incbin "../opaque.bin", 5329728, 76
  vmt_slots 0x567958, 0, 10 ; TXLODActorLibrary
  incbin "../opaque.bin", 5329824, 132
  vmt_slots 0x568730, 0, 44 ; TXLODProxyActor
  incbin "../opaque.bin", 5330044, 76
  vmt_slots 0x56a738, 0, 1 ; TXStateMachineLibrary
  incbin "../opaque.bin", 5330122, 1056
  vmt_slots 0x56d794, 0, 3 ; TOSWFMODSAMPLE
  incbin "../opaque.bin", 5331184, 22
  vmt_slots 0x56d7fc, 0, 26 ; TOSWSMFMOD
  incbin "../opaque.bin", 5331258, 1474
  vmt_slots 0x570a34, 0, 16 ; TOSWOGGVorbisFile
  incbin "../opaque.bin", 5332764, 28
  vmt_slots 0x570b04, 0, 3 ; TOSWOpenALSample
  incbin "../opaque.bin", 5332798, 22
  vmt_slots 0x570b70, 0, 26 ; TOSWSMOpenAL
  incbin "../opaque.bin", 5332872, 326
  vmt_slots 0x572674, 0, 8 ; TXRace
  incbin "../opaque.bin", 5333214, 80
  vmt_slots 0x5729cc, 0, 10 ; TXRaces
  incbin "../opaque.bin", 5333314, 122
  vmt_slots 0x5734d4, 0, 8 ; TXObjectItem
  incbin "../opaque.bin", 5333452, 100
  vmt_slots 0x5737b0, 0, 10 ; TXObjectCollection
  incbin "../opaque.bin", 5333572, 182
  vmt_slots 0x574438, 0, 57 ; TXCoverMesh
  incbin "../opaque.bin", 5333868, 464
  vmt_slots 0x576ba4, 0, 4 ; TXSeasonSetLibrary
  incbin "../opaque.bin", 5334340, 102
  vmt_slots 0x577420, 0, 3 ; TXPatternFreq
  incbin "../opaque.bin", 5334448, 26
  vmt_slots 0x577498, 0, 20 ; TXPatternFreqs
  incbin "../opaque.bin", 5334514, 28
  vmt_slots 0x577574, 0, 3 ; TXBridgePatternFreq
  incbin "../opaque.bin", 5334548, 24
  vmt_slots 0x5775e0, 0, 20 ; TXBridgePatternFreqs
  incbin "../opaque.bin", 5334612, 70
  vmt_slots 0x577ad4, 0, 13 ; TOSWWin32Context
  incbin "../opaque.bin", 5334708, 408
  vmt_slots 0x5796ac, 0, 53 ; TOSWSceneViewer
  incbin "../opaque.bin", 5335222, 300
  vmt_slots 0x57aad0, 0, 17 ; TOSWFullScreenViewer
  incbin "../opaque.bin", 5335556, 210
  vmt_slots 0x57bcdc, 0, 12 ; TXViewer
  incbin "../opaque.bin", 5335790, 298
  vmt_slots 0x57d538, 0, 93 ; TXButton
  incbin "../opaque.bin", 5336274, 32
  vmt_slots 0x57d728, 0, 8 ; TXButtonItem
  incbin "../opaque.bin", 5336322, 38
  vmt_slots 0x57d81c, 0, 10 ; TXButtonCollection
  incbin "../opaque.bin", 5336380, 226
  vmt_slots 0x57f180, 0, 5 ; TOSWFlareGradient
  incbin "../opaque.bin", 5336616, 48
  vmt_slots 0x57f2bc, 0, 44 ; TOSWLensFlare
  incbin "../opaque.bin", 5336752, 134
  vmt_slots 0x57f79c, 0, 44 ; TOSWTextureLensFlare
  incbin "../opaque.bin", 5336974, 918
  vmt_slots 0x58adec, 0, 8 ; TXStar
  incbin "../opaque.bin", 5337908, 38
  vmt_slots 0x58aee4, 0, 10 ; TXStars
  incbin "../opaque.bin", 5337966, 184
  vmt_slots 0x58be3c, 0, 44 ; TXSkyDome
  incbin "../opaque.bin", 5338238, 404
  vmt_slots 0x58f554, 0, 8 ; TXCloudItem
  incbin "../opaque.bin", 5338658, 66
  vmt_slots 0x58f83c, 0, 10 ; TXCloudsCollection
  incbin "../opaque.bin", 5338744, 34
  vmt_slots 0x58f928, 0, 44 ; TXCloud
  incbin "../opaque.bin", 5338866, 62
  vmt_slots 0x58fb68, 0, 44 ; TXCloudsBlock
  incbin "../opaque.bin", 5339016, 374
  vmt_slots 0x5935b8, 0, 17 ; TOSWProcTextureNoise
  incbin "../opaque.bin", 5339424, 48
  vmt_slots 0x593744, 0, 1 ; TOSWProcTextureNoiseTIE
  incbin "../opaque.bin", 5339474, 154
  vmt_slots 0x5944cc, 0, 8 ; TXParticleItem
  incbin "../opaque.bin", 5339644, 84
  vmt_slots 0x5948fc, 0, 10 ; TXParticleCollection
  incbin "../opaque.bin", 5339748, 36
  vmt_slots 0x5949f4, 0, 44 ; TXParticleCube
  incbin "../opaque.bin", 5339872, 356
  vmt_slots 0x5978d8, 0, 14 ; TXCameraTrackList
  incbin "../opaque.bin", 5340256, 254
  vmt_slots 0x599c78, 0, 44 ; TXArrowBrush
  incbin "../opaque.bin", 5340598, 358
  vmt_slots 0x59cac8, 0, 44 ; TXEnvironment
  incbin "../opaque.bin", 5341044, 440
  vmt_slots 0x5a1b18, 0, 8 ; TXMMPrimitiveItem
  incbin "../opaque.bin", 5341500, 34
  vmt_slots 0x5a1bdc, 0, 11 ; TXMMPrimitiveCollection
  incbin "../opaque.bin", 5341556, 94
  vmt_slots 0x5a21d0, 0, 1 ; TOSWKeyboard
  incbin "../opaque.bin", 5341652, 508
  vmt_slots 0x5a3f5c, 0, 8 ; TXFontItem
  incbin "../opaque.bin", 5342176, 50
  vmt_slots 0x5a4074, 0, 10 ; TXFontCollection
  incbin "../opaque.bin", 5342246, 114
  vmt_slots 0x5a4a54, 0, 8 ; TXWideFontItem
  incbin "../opaque.bin", 5342376, 84
  vmt_slots 0x5a4dfc, 0, 10 ; TXWideFontCollection
  incbin "../opaque.bin", 5342480, 136
  vmt_slots 0x5a58cc, 0, 44 ; TOSWHUDSprite
  incbin "../opaque.bin", 5342704, 78
  vmt_slots 0x5a5de0, 0, 8 ; TXCursorItem
  incbin "../opaque.bin", 5342798, 56
  vmt_slots 0x5a5fdc, 0, 9 ; TXCursorsCollection
  incbin "../opaque.bin", 5342872, 8
  vmt_slots 0x5a5fdc, 9, 1 ; TXCursorsCollection
  incbin "../opaque.bin", 5342882, 38
  vmt_slots 0x5a60f4, 0, 44 ; TXCursorLayer
  incbin "../opaque.bin", 5343008, 112
  vmt_slots 0x5a6d00, 0, 92 ; TXEditControl
  incbin "../opaque.bin", 5343304, 140
  vmt_slots 0x5a7d0c, 0, 92 ; TXGuiScroll
  incbin "../opaque.bin", 5343628, 30
  vmt_slots 0x5a7efc, 0, 65 ; TXGuiHScroll
  incbin "../opaque.bin", 5343788, 8
  vmt_slots 0x5a7efc, 65, 27 ; TXGuiHScroll
  incbin "../opaque.bin", 5343850, 30
  vmt_slots 0x5a80f4, 0, 92 ; TXGuiVScroll
  incbin "../opaque.bin", 5344064, 86
  vmt_slots 0x5a8e74, 0, 94 ; TXGuiLayer
  incbin "../opaque.bin", 5344338, 238
  vmt_slots 0x5aa1c4, 0, 5 ; TCustomWinSocket
  incbin "../opaque.bin", 5344586, 40
  vmt_slots 0x5aa294, 0, 5 ; TClientWinSocket
  incbin "../opaque.bin", 5344636, 22
  vmt_slots 0x5aa308, 0, 5 ; TServerClientWinSocket
  incbin "../opaque.bin", 5344668, 36
  vmt_slots 0x5aa404, 0, 6 ; TServerWinSocket
  incbin "../opaque.bin", 5344716, 40
  vmt_slots 0x5aa4b4, 0, 2 ; TServerAcceptThread
  incbin "../opaque.bin", 5344760, 22
  vmt_slots 0x5aa51c, 0, 6 ; TServerClientThread
  incbin "../opaque.bin", 5344794, 32
  vmt_slots 0x5aa5c4, 0, 15 ; TAbstractSocket
  incbin "../opaque.bin", 5344856, 36
  vmt_slots 0x5aa6ac, 0, 15 ; TCustomSocket
  incbin "../opaque.bin", 5344922, 30
  vmt_slots 0x5aa76c, 0, 15 ; TClientSocket
  incbin "../opaque.bin", 5344982, 70
  vmt_slots 0x5aa9f0, 0, 15 ; TCustomServerSocket
  incbin "../opaque.bin", 5345082, 30
  vmt_slots 0x5aaabc, 0, 15 ; TServerSocket
  incbin "../opaque.bin", 5345142, 524
  vmt_slots 0x5ad940, 0, 1 ; EIdSocketError
  incbin "../opaque.bin", 5345668, 258
  vmt_slots 0x5aed88, 0, 4 ; TIdSocketList
  incbin "../opaque.bin", 5345934, 24
  vmt_slots 0x5aedf4, 0, 33 ; TIdStack
  incbin "../opaque.bin", 5346024, 350
  vmt_slots 0x5af7a0, 0, 4 ; TIdSocketListWindows
  incbin "../opaque.bin", 5346382, 22
  vmt_slots 0x5af814, 0, 33 ; TIdStackWindows
  incbin "../opaque.bin", 5346470, 368
  vmt_slots 0x5b0ef8, 0, 12 ; TIdBaseComponent
  incbin "../opaque.bin", 5346862, 66
  vmt_slots 0x5b1124, 0, 15 ; TIdComponent
  incbin "../opaque.bin", 5346958, 116
  vmt_slots 0x5b1478, 0, 10 ; TIdSocketHandles
  incbin "../opaque.bin", 5347094, 32
  vmt_slots 0x5b1534, 0, 11 ; TIdSocketHandle
  incbin "../opaque.bin", 5347148, 284
  vmt_slots 0x5b1f8c, 0, 2 ; TIdBaseThread
  incbin "../opaque.bin", 5347436, 24
  vmt_slots 0x5b1ff0, 0, 4 ; TIdThread
  incbin "../opaque.bin", 5347468, 8
  vmt_slots 0x5b1ff0, 4, 11 ; TIdThread
  incbin "../opaque.bin", 5347498, 80
  vmt_slots 0x5b252c, 0, 18 ; TIdUDPBase
  incbin "../opaque.bin", 5347614, 66
  vmt_slots 0x5b2944, 0, 15 ; TIdUDPListenerThread
  incbin "../opaque.bin", 5347710, 26
  vmt_slots 0x5b29e4, 0, 19 ; TIdUDPServer
  incbin "../opaque.bin", 5347774, 90
  vmt_slots 0x5b30c4, 0, 18 ; TIdUDPClient
  incbin "../opaque.bin", 5347900, 46
  vmt_slots 0x5b325c, 0, 1 ; TXLanPublicServer
  incbin "../opaque.bin", 5347948, 24
  vmt_slots 0x5b32c0, 0, 1 ; TXLanPublicServerClient
  incbin "../opaque.bin", 5347974, 30
  vmt_slots 0x5b334c, 0, 1 ; TXLanPublicServerSession
  incbin "../opaque.bin", 5348006, 216
  vmt_slots 0x5b4a18, 0, 5 ; TXLanServerInfoBase
  incbin "../opaque.bin", 5348232, 32
  vmt_slots 0x5b4ab8, 0, 4 ; TXLanClientInfoBase
  incbin "../opaque.bin", 5348272, 28
  vmt_slots 0x5b4b44, 0, 16 ; TXLan
  incbin "../opaque.bin", 5348332, 66
  vmt_slots 0x5b4c94, 0, 3 ; TSendDataThread
  incbin "../opaque.bin", 5348404, 650
  vmt_slots 0x5bb3c0, 0, 85 ; TXPerfView
  incbin "../opaque.bin", 5349224, 98
  vmt_slots 0x5bbda8, 0, 44 ; TXAIRegionViewer
  incbin "../opaque.bin", 5349410, 74
  vmt_slots 0x5bc3d8, 0, 28 ; TXBaseGaussShader
  incbin "../opaque.bin", 5349540, 48
  vmt_slots 0x5bc5b0, 0, 28 ; TXPHDRGaussShader
  incbin "../opaque.bin", 5349644, 90
  vmt_slots 0x5bd050, 0, 26 ; TXPHDRFilterShader
  incbin "../opaque.bin", 5349786, 102
  vmt_slots 0x5bd8dc, 0, 26 ; TXPHDRToneMapShader
  incbin "../opaque.bin", 5349940, 1232
  vmt_slots 0x5d63d4, 0, 8 ; TXGroupDataViewerItem
  incbin "../opaque.bin", 5351188, 54
  vmt_slots 0x5d663c, 0, 10 ; TXGroupDataViewerCollection
  incbin "../opaque.bin", 5351262, 30
  vmt_slots 0x5d670c, 0, 8 ; TXGroupZoneItem
  incbin "../opaque.bin", 5351308, 58
  vmt_slots 0x5d685c, 0, 10 ; TXGroupZonesCollection
  incbin "../opaque.bin", 5351386, 30
  vmt_slots 0x5d6924, 0, 44 ; TXGroupDataViewer
  incbin "../opaque.bin", 5351504, 70
  vmt_slots 0x5d6de4, 0, 8 ; TXPlayerZoneItem
  incbin "../opaque.bin", 5351590, 30
  vmt_slots 0x5d6e98, 0, 10 ; TXPlayerZonesCollection
  incbin "../opaque.bin", 5351640, 164
  vmt_slots 0x5d9728, 0, 44 ; TXHighlightRender
  incbin "../opaque.bin", 5351892, 72
  vmt_slots 0x5d9f70, 0, 12 ; TXRender
  incbin "../opaque.bin", 5351988, 44
  vmt_slots 0x5da064, 0, 44 ; TXRenderTree
  incbin "../opaque.bin", 5352120, 384
  vmt_slots 0x5dc820, 0, 8 ; TXProgressBarCollectionItem
  incbin "../opaque.bin", 5352520, 34
  vmt_slots 0x5dc908, 0, 10 ; TXProgressBarCollection
  incbin "../opaque.bin", 5352574, 62
  vmt_slots 0x5dcd58, 0, 8 ; TXTileCollisionTag
  incbin "../opaque.bin", 5352652, 36
  vmt_slots 0x5dce64, 0, 8 ; TXAngleCollisionTag
  incbin "../opaque.bin", 5352704, 38
  vmt_slots 0x5dcf80, 0, 10 ; TXTileCollisionTagCollection
  incbin "../opaque.bin", 5352762, 46
  vmt_slots 0x5dd084, 0, 10 ; TXAngleCollisionTagCollection
  incbin "../opaque.bin", 5352828, 88
  vmt_slots 0x5dd8d8, 0, 1 ; TXLocaleTable
  incbin "../opaque.bin", 5352918, 196
  vmt_slots 0x5de7bc, 0, 1 ; TXWideStack
  incbin "../opaque.bin", 5353116, 26
  vmt_slots 0x5de82c, 0, 1 ; TXWideTable
  incbin "../opaque.bin", 5353144, 240
  vmt_slots 0x5df81c, 0, 1 ; TXSchemeObject
  incbin "../opaque.bin", 5353386, 22
  vmt_slots 0x5df87c, 0, 1 ; TXSchemeTower
  incbin "../opaque.bin", 5353410, 24
  vmt_slots 0x5df8dc, 0, 20 ; TXSchemeTowerList
  incbin "../opaque.bin", 5353474, 52
  vmt_slots 0x5dfa1c, 0, 20 ; TXSchemeDonjonList
  incbin "../opaque.bin", 5353566, 74
  vmt_slots 0x5dfdd8, 0, 20 ; TXCastleSchemeList
  incbin "../opaque.bin", 5353680, 32
  vmt_slots 0x5dfebc, 0, 8 ; TXCastleSchemesItem
  incbin "../opaque.bin", 5353728, 36
  vmt_slots 0x5dffd0, 0, 10 ; TXCastleSchemesCollection
  incbin "../opaque.bin", 5353784, 256
  vmt_slots 0x5e08a4, 0, 14 ; TXQueryMachine
  incbin "../opaque.bin", 5354068, 740
  vmt_slots 0x5e56f8, 0, 63 ; TCustomMaskEdit
  incbin "../opaque.bin", 5354934, 222
  vmt_slots 0x5e7808, 0, 65 ; TInplaceEdit
  incbin "../opaque.bin", 5355286, 88
  vmt_slots 0x5e7c04, 0, 58 ; TCustomGrid
  incbin "../opaque.bin", 5355490, 162
  vmt_slots 0x5e7fc8, 0, 14 ; TCustomDrawGrid
  incbin "../opaque.bin", 5355680, 8
  vmt_slots 0x5e7fc8, 14, 44 ; TCustomDrawGrid
  incbin "../opaque.bin", 5355776, 42
  vmt_slots 0x5e815c, 0, 58 ; TDrawGrid
  incbin "../opaque.bin", 5355934, 226
  vmt_slots 0x5e8b9c, 0, 32 ; TStringGridStrings
  incbin "../opaque.bin", 5356224, 32
  vmt_slots 0x5e8ca8, 0, 58 ; TStringGrid
  incbin "../opaque.bin", 5356372, 386
  vmt_slots 0x5ef54c, 0, 32 ; TStringSparseList
  incbin "../opaque.bin", 5356822, 184
  vmt_slots 0x5f0a64, 0, 1 ; TProfilerManager
  incbin "../opaque.bin", 5357008, 100
  vmt_slots 0x5f1328, 0, 5 ; TOSWDamping
  incbin "../opaque.bin", 5357118, 36
  vmt_slots 0x5f1428, 0, 30 ; TOSWBInertia
  incbin "../opaque.bin", 5357214, 268
  vmt_slots 0x5f2de0, 0, 78 ; TXGroupHUDItem
  incbin "../opaque.bin", 5357638, 30
  vmt_slots 0x5f2fa0, 0, 24 ; TXGroupHUDCollection
  incbin "../opaque.bin", 5357716, 8
  vmt_slots 0x5f2fa0, 24, 54 ; TXGroupHUDCollection
  incbin "../opaque.bin", 5357832, 114
  vmt_slots 0x5f44a4, 0, 92 ; TXGuiListBox
  incbin "../opaque.bin", 5358130, 30
  vmt_slots 0x5f469c, 0, 93 ; TXGuiComboBox
  incbin "../opaque.bin", 5358346, 182
  vmt_slots 0x5f65e8, 0, 93 ; TXGuiPageControlItem
  incbin "../opaque.bin", 5358714, 32
  vmt_slots 0x5f67f8, 0, 92 ; TXGuiPageControl
  incbin "../opaque.bin", 5358930, 54
  vmt_slots 0x5f6e70, 0, 79 ; TXGuiBackground
  incbin "../opaque.bin", 5359142, 458
  vmt_slots 0x5fa2b4, 0, 61 ; TExecuteForm
  incbin "../opaque.bin", 5359722, 1178
  vmt_slots 0x604134, 0, 8 ; TOSWPathNode
  incbin "../opaque.bin", 5360916, 72
  vmt_slots 0x604320, 0, 11 ; TOSWPathNodes
  incbin "../opaque.bin", 5361010, 34
  vmt_slots 0x6043dc, 0, 8 ; TOSWMovementPath
  incbin "../opaque.bin", 5361060, 54
  vmt_slots 0x604594, 0, 11 ; TOSWMovementPaths
  incbin "../opaque.bin", 5361136, 32
  vmt_slots 0x604658, 0, 30 ; TOSWMovement
  incbin "../opaque.bin", 5361228, 2648
  vmt_slots 0x611bfc, 0, 30 ; TXPoolBehaviour
  incbin "../opaque.bin", 5363936, 54
  vmt_slots 0x611d80, 0, 1 ; TXRayCastBehaviourAxis
  incbin "../opaque.bin", 5363992, 24
  vmt_slots 0x611de8, 0, 30 ; TXProgressChildrenBehaviour
  incbin "../opaque.bin", 5364076, 30
  vmt_slots 0x611f04, 0, 30 ; TXMiniMapPrimitiveBehaviour
  incbin "../opaque.bin", 5364166, 88
  vmt_slots 0x6120f4, 0, 30 ; TXConditionMachineBehaviour
  incbin "../opaque.bin", 5364314, 30
  vmt_slots 0x612210, 0, 30 ; TXProgressStateMachineBehaviour
  incbin "../opaque.bin", 5364404, 30
  vmt_slots 0x612334, 0, 30 ; TXRayCastBehaviour
  incbin "../opaque.bin", 5364494, 32
  vmt_slots 0x61243c, 0, 30 ; TXMoveRotateWaveBehaviour
  incbin "../opaque.bin", 5364586, 38
  vmt_slots 0x612574, 0, 30 ; TXRotationBehaviour
  incbin "../opaque.bin", 5364684, 32
  vmt_slots 0x612694, 0, 30 ; TXTiltBehaviour
  incbin "../opaque.bin", 5364776, 46
  vmt_slots 0x6128c0, 0, 30 ; TXPhysicalFallBehaviour
  incbin "../opaque.bin", 5364882, 64
  vmt_slots 0x612bf0, 0, 30 ; TXTurnObjectBehaviour
  incbin "../opaque.bin", 5365006, 40
  vmt_slots 0x612d94, 0, 30 ; TXTLFAnimationBehaviour
  incbin "../opaque.bin", 5365106, 34
  vmt_slots 0x612ecc, 0, 30 ; TXThrowBehaviour
  incbin "../opaque.bin", 5365200, 56
  vmt_slots 0x6130ec, 0, 30 ; TXTLFAnimationChildrenBehaviour
  incbin "../opaque.bin", 5365316, 32
  vmt_slots 0x613234, 0, 30 ; TXRollBehaviour
  incbin "../opaque.bin", 5365408, 30
  vmt_slots 0x613338, 0, 30 ; TXThrowUpBehaviour
  incbin "../opaque.bin", 5365498, 30
  vmt_slots 0x613440, 0, 30 ; TXDecalTransformBehaviour
  incbin "../opaque.bin", 5365588, 52
  vmt_slots 0x6135b4, 0, 30 ; TXDecalChildrenBehaviour
  incbin "../opaque.bin", 5365700, 30
  vmt_slots 0x6136cc, 0, 30 ; TXDelayDestroyBehaviour
  incbin "../opaque.bin", 5365790, 52
  vmt_slots 0x613844, 0, 30 ; TXDelayDestroyListBehaviour
  incbin "../opaque.bin", 5365902, 20412
  vmt_slots 0x6bcc84, 0, 7 ; TXReadMemoryStream
  incbin "../opaque.bin", 5386328, 44
  vmt_slots 0x6bcd54, 0, 1 ; TXHash128
  incbin "../opaque.bin", 5386374, 22
  vmt_slots 0x6bcdb0, 0, 1 ; TXHashMessageDigest
  incbin "../opaque.bin", 5386398, 22
  vmt_slots 0x6bce14, 0, 5 ; TXHashMessageDigest4
  incbin "../opaque.bin", 5386430, 22
  vmt_slots 0x6bce8c, 0, 6 ; TXHashMessageDigest5
  incbin "../opaque.bin", 5386464, 1594
  vmt_slots 0x6c8650, 0, 41 ; TXAlphaFadeAnimationEffect
  incbin "../opaque.bin", 5388140, 40
  vmt_slots 0x6c87cc, 0, 41 ; TXZBufferEffect
  incbin "../opaque.bin", 5388262, 58
  vmt_slots 0x6c897c, 0, 41 ; TXLifeColorEffect
  incbin "../opaque.bin", 5388402, 40
  vmt_slots 0x6c8adc, 0, 41 ; TXSecMaterialEffect
  incbin "../opaque.bin", 5388524, 32
  vmt_slots 0x6c8c28, 0, 41 ; TXRenderDeferredEffect
  incbin "../opaque.bin", 5388638, 30
  vmt_slots 0x6c8d68, 0, 41 ; TXTLFAnimationEffect
  incbin "../opaque.bin", 5388750, 32
  vmt_slots 0x6c8ea4, 0, 41 ; TXAlphaFadeAroundEffect
  incbin "../opaque.bin", 5388864, 32
  vmt_slots 0x6c8ff8, 0, 2 ; TXHighlightEffect
  incbin "../opaque.bin", 5388900, 8
  vmt_slots 0x6c8ff8, 2, 39 ; TXHighlightEffect
  incbin "../opaque.bin", 5388986, 4378
  vmt_slots 0x6eb540, 0, 2 ; TXDebugLines
  incbin "../opaque.bin", 5393368, 26
  vmt_slots 0x6eb5a4, 0, 13 ; TXDebugLinesManager
  incbin "../opaque.bin", 5393420, 3412
  vmt_slots 0x6f4224, 0, 13 ; TSteamCallbacksManager
  incbin "../opaque.bin", 5396858, 4770
  vmt_slots 0x7055c8, 0, 20 ; TXDMScript
  incbin "../opaque.bin", 5401668, 102
  vmt_slots 0x7057c4, 0, 20 ; TXSerialProcList
  incbin "../opaque.bin", 5401810, 28
  vmt_slots 0x7058a0, 0, 2 ; TScriptThread
  incbin "../opaque.bin", 5401842, 1136
  vmt_slots 0x70efc4, 0, 12 ; TXProject
  incbin "../opaque.bin", 5403002, 1054
  vmt_slots 0x7183e0, 0, 20 ; TXTileMapSchemesList
  incbin "../opaque.bin", 5404096, 52
  vmt_slots 0x718524, 0, 20 ; TXRiverColorList
  incbin "../opaque.bin", 5404188, 30
  vmt_slots 0x718604, 0, 20 ; TXColorPatternsList
  incbin "../opaque.bin", 5404258, 30
  vmt_slots 0x7186e4, 0, 20 ; TXTileChallengeList
  incbin "../opaque.bin", 5404328, 32
  vmt_slots 0x7187e8, 0, 20 ; TXBridgeInfoList
  incbin "../opaque.bin", 5404400, 724
  vmt_slots 0x71b9dc, 0, 8 ; TXTownType
  incbin "../opaque.bin", 5405140, 44
  vmt_slots 0x71bb5c, 0, 10 ; TXTownTypeCollection
  incbin "../opaque.bin", 5405204, 32
  vmt_slots 0x71bc38, 0, 20 ; TXTownChildList
  incbin "../opaque.bin", 5405276, 30
  vmt_slots 0x71bd0c, 0, 20 ; TXTownList
  incbin "../opaque.bin", 5405346, 30
  vmt_slots 0x71bdd8, 0, 20 ; TXFractionList
  incbin "../opaque.bin", 5405416, 874
  vmt_slots 0x7282f8, 0, 8 ; TXVariationItem
  incbin "../opaque.bin", 5406306, 40
  vmt_slots 0x728450, 0, 10 ; TXVariationsCollection
  incbin "../opaque.bin", 5406366, 58
  vmt_slots 0x72858c, 0, 20 ; TXCastleBlockSet
  incbin "../opaque.bin", 5406464, 36
  vmt_slots 0x7286cc, 0, 20 ; TXCastleBlockSetList
  incbin "../opaque.bin", 5406540, 32
  vmt_slots 0x7287b8, 0, 8 ; TXCastleColorMapItem
  incbin "../opaque.bin", 5406588, 36
  vmt_slots 0x7288d0, 0, 10 ; TXCastleColorMapCollection
  incbin "../opaque.bin", 5406644, 56
  vmt_slots 0x728a0c, 0, 20 ; TXDonjonColorList
  incbin "../opaque.bin", 5406740, 32
  vmt_slots 0x728af0, 0, 8 ; TXDonjonColorMapItem
  incbin "../opaque.bin", 5406788, 36
  vmt_slots 0x728c04, 0, 10 ; TXDonjonColorMapCollection
  incbin "../opaque.bin", 5406844, 32
  vmt_slots 0x728cd4, 0, 8 ; TXPatternListItem
  incbin "../opaque.bin", 5406892, 36
  vmt_slots 0x728de0, 0, 10 ; TXPatternListCollection
  incbin "../opaque.bin", 5406948, 32
  vmt_slots 0x728ea8, 0, 8 ; TXCastleTypeItem
  incbin "../opaque.bin", 5406996, 68
  vmt_slots 0x7290fc, 0, 10 ; TXCastleTypeCollection
  incbin "../opaque.bin", 5407084, 462
  vmt_slots 0x72d3c0, 0, 20 ; TXGlobalPatternList
  incbin "../opaque.bin", 5407586, 30
  vmt_slots 0x72d4a4, 0, 20 ; TXGlobalTileList
  incbin "../opaque.bin", 5407656, 82
  vmt_slots 0x72d754, 0, 20 ; TXTileSmoothList
  incbin "../opaque.bin", 5407778, 70
  vmt_slots 0x72df60, 0, 8 ; TXTerrainLocalParamsItem
  incbin "../opaque.bin", 5407864, 66
  vmt_slots 0x72e230, 0, 10 ; TXTerrainLocalParamsCollection
  incbin "../opaque.bin", 5407950, 42
  vmt_slots 0x72e358, 0, 8 ; TXTileCoverItem
  incbin "../opaque.bin", 5408008, 34
  vmt_slots 0x72e438, 0, 10 ; TXTileCoverCollection
  incbin "../opaque.bin", 5408062, 32
  vmt_slots 0x72e4f8, 0, 8 ; TXHeightTileZoneItem
  incbin "../opaque.bin", 5408110, 40
  vmt_slots 0x72e648, 0, 10 ; TXHeightTileZonesCollection
  incbin "../opaque.bin", 5408170, 36
  vmt_slots 0x72e724, 0, 8 ; TXAngleTileZoneItem
  incbin "../opaque.bin", 5408222, 38
  vmt_slots 0x72e854, 0, 10 ; TXAngleTileZonesCollection
  incbin "../opaque.bin", 5408280, 56
  vmt_slots 0x72e990, 0, 20 ; TXPatternLocalZonesList
  incbin "../opaque.bin", 5408376, 60
  vmt_slots 0x72eaf8, 0, 20 ; TXPatternCoverList
  incbin "../opaque.bin", 5408476, 58
  vmt_slots 0x72ec4c, 0, 20 ; TXTerrainLocalPreset
  incbin "../opaque.bin", 5408574, 40
  vmt_slots 0x72edbc, 0, 20 ; TXTerrainLocalPresetList
  incbin "../opaque.bin", 5408654, 64
  vmt_slots 0x72ef6c, 0, 20 ; TXLightPatternList
  incbin "../opaque.bin", 5408758, 40
  vmt_slots 0x72f04c, 0, 8 ; TXClimaticZoneItem
  incbin "../opaque.bin", 5408814, 44
  vmt_slots 0x72f218, 0, 10 ; TXClimaticZonesCollection
  incbin "../opaque.bin", 5408878, 36
  vmt_slots 0x72f328, 0, 20 ; TXClimaticZoneParamsList
  incbin "../opaque.bin", 5408954, 324
  vmt_slots 0x731db8, 0, 20 ; TXRecordManager
  incbin "../opaque.bin", 5409318, 506
  vmt_slots 0x73691c, 0, 4 ; TXLanClientInfo
  incbin "../opaque.bin", 5409832, 22
  vmt_slots 0x736988, 0, 20 ; TXLanManager
  incbin "../opaque.bin", 5409894, 86
  vmt_slots 0x7371ec, 0, 1 ; TXUserProfile
  incbin "../opaque.bin", 5409982, 542
  vmt_slots 0x73a944, 0, 44 ; TXWaterField
  incbin "../opaque.bin", 5410612, 842
  vmt_slots 0x742ba4, 0, 44 ; TXEditorBrush
  incbin "../opaque.bin", 5411542, 480
  vmt_slots 0x7485f0, 0, 8 ; TXBlockVariationItem
  incbin "../opaque.bin", 5412038, 36
  vmt_slots 0x748708, 0, 10 ; TXBlockVariationCollection
  incbin "../opaque.bin", 5412094, 32
  vmt_slots 0x7487d8, 0, 8 ; TXWallBlockItem
  incbin "../opaque.bin", 5412142, 46
  vmt_slots 0x748970, 0, 10 ; TXWallBlockCollection
  incbin "../opaque.bin", 5412208, 32
  vmt_slots 0x748a38, 0, 8 ; TXMainWallBlockItem
  incbin "../opaque.bin", 5412256, 62
  vmt_slots 0x748cf4, 0, 10 ; TXMainWallBlockCollection
  incbin "../opaque.bin", 5412338, 32
  vmt_slots 0x748dc4, 0, 8 ; TXCastleItem
  incbin "../opaque.bin", 5412386, 46
  vmt_slots 0x748f48, 0, 10 ; TXCastleCollection
  incbin "../opaque.bin", 5412452, 76
  vmt_slots 0x7490f4, 0, 1 ; TXCastleWall
  incbin "../opaque.bin", 5412530, 2880
  vmt_slots 0x75dce8, 0, 4 ; TXPickedObjects
  incbin "../opaque.bin", 5415418, 44
  vmt_slots 0x75de98, 0, 4 ; TXPickedGameObjects
  incbin "../opaque.bin", 5415470, 122
  vmt_slots 0x75ea30, 0, 8 ; TXPFXItem
  incbin "../opaque.bin", 5415608, 116
  vmt_slots 0x75ed48, 0, 10 ; TXPFXCollection
  incbin "../opaque.bin", 5415744, 98
  vmt_slots 0x75f04c, 0, 8 ; TXPFXLibSource
  incbin "../opaque.bin", 5415858, 72
  vmt_slots 0x75f32c, 0, 10 ; TXPFXSourceLibrary
  incbin "../opaque.bin", 5415950, 394
  vmt_slots 0x761ef8, 0, 44 ; TOSWFOWRender
  incbin "../opaque.bin", 5416432, 192
  vmt_slots 0x764608, 0, 44 ; TXGraphDebugger
  incbin "../opaque.bin", 5416712, 70
  vmt_slots 0x764bc4, 0, 44 ; TXPatternMask
  incbin "../opaque.bin", 5416870, 72
  vmt_slots 0x765c3c, 0, 44 ; TXArmiesViewer
  incbin "../opaque.bin", 5417030, 66
  vmt_slots 0x7664ec, 0, 8 ; TXAIRegion
  incbin "../opaque.bin", 5417112, 128
  vmt_slots 0x766a04, 0, 10 ; TXAIRegions
  incbin "../opaque.bin", 5417260, 32
  vmt_slots 0x766ad8, 0, 14 ; TXAIRegionManager
  incbin "../opaque.bin", 5417320, 300
  vmt_slots 0x7694d4, 0, 5 ; TXProgressBarTypeBase
  incbin "../opaque.bin", 5417630, 22
  vmt_slots 0x76954c, 0, 5 ; TXProgressBarTypeStretchWidth
  incbin "../opaque.bin", 5417662, 22
  vmt_slots 0x7695cc, 0, 5 ; TXProgressBarTypeStretchHeight
  incbin "../opaque.bin", 5417694, 22
  vmt_slots 0x76964c, 0, 5 ; TXProgressBarTypeOffsetWidth
  incbin "../opaque.bin", 5417726, 22
  vmt_slots 0x7696cc, 0, 5 ; TXProgressBarTypeOffsetHeight
  incbin "../opaque.bin", 5417758, 22
  vmt_slots 0x76974c, 0, 5 ; TXProgressBarTypeRotate
  incbin "../opaque.bin", 5417790, 22
  vmt_slots 0x7697c4, 0, 5 ; TXProgressBarTypeRandomMat
  incbin "../opaque.bin", 5417822, 22
  vmt_slots 0x769840, 0, 5 ; TXProgressBarTypeRandomText
  incbin "../opaque.bin", 5417854, 22
  vmt_slots 0x7698bc, 0, 5 ; TXProgressBarTypeRandomTextW
  incbin "../opaque.bin", 5417886, 22
  vmt_slots 0x76993c, 0, 5 ; TXProgressBarTypeSetup
  incbin "../opaque.bin", 5417918, 28
  vmt_slots 0x7699dc, 0, 94 ; TXProgressBar
  incbin "../opaque.bin", 5418134, 268
  vmt_slots 0x76b214, 0, 78 ; TXGUICameraControl
  incbin "../opaque.bin", 5418558, 32
  vmt_slots 0x76b3d8, 0, 94 ; TXBaseControl
  incbin "../opaque.bin", 5418778, 98
  vmt_slots 0x76b6f0, 0, 2 ; TXProgressControl
  incbin "../opaque.bin", 5418880, 946
  vmt_slots 0x771698, 0, 44 ; TXMiniMap
  incbin "../opaque.bin", 5419914, 482
  vmt_slots 0x7765a0, 0, 44 ; TXWorldViewer
  incbin "../opaque.bin", 5420484, 114
  vmt_slots 0x7776d8, 0, 44 ; TXHorizonRender
  incbin "../opaque.bin", 5420686, 98
  vmt_slots 0x778304, 0, 44 ; TXTerrainBorders
  incbin "../opaque.bin", 5420872, 1178
  vmt_slots 0x78991c, 0, 13 ; TXPlayers
  incbin "../opaque.bin", 5422076, 112
  vmt_slots 0x789b38, 0, 2 ; TXProgressPlayers
  incbin "../opaque.bin", 5422192, 534
  vmt_slots 0x791294, 0, 20 ; TXStretchGroupInfoList
  incbin "../opaque.bin", 5422766, 34
  vmt_slots 0x7913a8, 0, 6 ; TXStretchGroupCollection
  incbin "../opaque.bin", 5422812, 30
  vmt_slots 0x791470, 0, 3 ; TXStretchLogicBase
  incbin "../opaque.bin", 5422848, 32
  vmt_slots 0x791510, 0, 44 ; TXStretchBrush
  incbin "../opaque.bin", 5422968, 36
  vmt_slots 0x791678, 0, 3 ; TXStretchLogicLine
  incbin "../opaque.bin", 5423010, 22
  vmt_slots 0x7916e4, 0, 3 ; TXStretchLogicLinesCollection
  incbin "../opaque.bin", 5423038, 22
  vmt_slots 0x79175c, 0, 4 ; TXFormationLogicBase
  incbin "../opaque.bin", 5423068, 28
  vmt_slots 0x791804, 0, 4 ; TXFormationLogicPoint
  incbin "../opaque.bin", 5423104, 22
  vmt_slots 0x791878, 0, 4 ; TXFormationLogicPointDot
  incbin "../opaque.bin", 5423134, 22
  vmt_slots 0x7918f0, 0, 4 ; TXFormationLogicRotate
  incbin "../opaque.bin", 5423164, 22
  vmt_slots 0x791964, 0, 4 ; TXFormationLogicClassicDefence
  incbin "../opaque.bin", 5423194, 22
  vmt_slots 0x7919e0, 0, 4 ; TXFormationLogicClassicAttack
  incbin "../opaque.bin", 5423224, 22
  vmt_slots 0x791a5c, 0, 4 ; TXFormationLogicDeepDefence
  incbin "../opaque.bin", 5423254, 22
  vmt_slots 0x791ad4, 0, 4 ; TXFormationLogicDeepAttack
  incbin "../opaque.bin", 5423284, 22
  vmt_slots 0x791b4c, 0, 4 ; TXFormationLogicRightFlankDefence
  incbin "../opaque.bin", 5423314, 22
  vmt_slots 0x791bcc, 0, 4 ; TXFormationLogicRightFlankAttack
  incbin "../opaque.bin", 5423344, 22
  vmt_slots 0x791c4c, 0, 4 ; TXFormationLogicLeftFlankDefence
  incbin "../opaque.bin", 5423374, 22
  vmt_slots 0x791ccc, 0, 4 ; TXFormationLogicLeftFlankAttack
  incbin "../opaque.bin", 5423404, 22
  vmt_slots 0x791d48, 0, 4 ; TXFormationLogicLine
  incbin "../opaque.bin", 5423434, 22
  vmt_slots 0x791dbc, 0, 4 ; TXFormationLogicAntiCover
  incbin "../opaque.bin", 5423464, 1152
  vmt_slots 0x7a2418, 0, 7 ; TXAction
  incbin "../opaque.bin", 5424630, 26
  vmt_slots 0x7a249c, 0, 7 ; TXActionCamera
  incbin "../opaque.bin", 5424670, 26
  vmt_slots 0x7a2528, 0, 7 ; TXActionCameraTrack
  incbin "../opaque.bin", 5424710, 26
  vmt_slots 0x7a25b8, 0, 7 ; TXActionGroup
  incbin "../opaque.bin", 5424750, 376
  vmt_slots 0x7a4fa4, 0, 23 ; TXCamera
  incbin "../opaque.bin", 5425172, 8
  vmt_slots 0x7a4fa4, 23, 21 ; TXCamera
  incbin "../opaque.bin", 5425222, 34
  vmt_slots 0x7a50e8, 0, 4 ; TXCameraList
  incbin "../opaque.bin", 5425264, 808
  vmt_slots 0x7af634, 0, 8 ; TXGroup
  incbin "../opaque.bin", 5426088, 238
  vmt_slots 0x7b02d4, 0, 10 ; TXGroups
  incbin "../opaque.bin", 5426346, 1170
  vmt_slots 0x7c31ac, 0, 44 ; TXGameObject
  incbin "../opaque.bin", 5427604, 1028
  vmt_slots 0x7d083c, 0, 1 ; TXTrackPoint
  incbin "../opaque.bin", 5428634, 388
  vmt_slots 0x7d6f48, 0, 20 ; TXCell
  incbin "../opaque.bin", 5429062, 1010
  vmt_slots 0x7e4184, 0, 2 ; TXTrackNode
  incbin "../opaque.bin", 5430076, 28
  vmt_slots 0x7e4200, 0, 20 ; TXTrackNodeList
  incbin "../opaque.bin", 5430144, 36
  vmt_slots 0x7e4344, 0, 20 ; TXTrackNodeSet
  incbin "../opaque.bin", 5430220, 30
  vmt_slots 0x7e4448, 0, 2 ; TXDecalTrackNode
  incbin "../opaque.bin", 5430254, 24
  vmt_slots 0x7e44b0, 0, 20 ; TXDecalTrackNodeList
  incbin "../opaque.bin", 5430318, 30
  vmt_slots 0x7e4598, 0, 20 ; TXRiverKeyPointsList
  incbin "../opaque.bin", 5430388, 228
  vmt_slots 0x7e63f0, 0, 8 ; TXLightPattern
  incbin "../opaque.bin", 5430632, 92
  vmt_slots 0x7e6928, 0, 10 ; TXLightPatterns
  incbin "../opaque.bin", 5430744, 514
  vmt_slots 0x7eb7b8, 0, 13 ; TSpriteAnimFrame
  incbin "../opaque.bin", 5431284, 46
  vmt_slots 0x7eb908, 0, 7 ; TSpriteAnimFrameList
  incbin "../opaque.bin", 5431344, 34
  vmt_slots 0x7eba10, 0, 3 ; TSpriteAnimMargins
  incbin "../opaque.bin", 5431384, 48
  vmt_slots 0x7ebb30, 0, 14 ; TSpriteAnimation
  incbin "../opaque.bin", 5431460, 76
  vmt_slots 0x7ebe10, 0, 7 ; TSpriteAnimationList
  incbin "../opaque.bin", 5431550, 34
  vmt_slots 0x7ebf50, 0, 44 ; TOSWAnimatedSprite
  incbin "../opaque.bin", 5431672, 190
  vmt_slots 0x7ec910, 0, 13 ; TOSWAnimatedSpriteFXManager
  incbin "../opaque.bin", 5431888, 64
  vmt_slots 0x7ecbb4, 0, 41 ; TOSWBAnimatedSpriteFX
  incbin "../opaque.bin", 5432034, 40
  vmt_slots 0x7ecd28, 0, 44 ; TOSWAnimatedSpriteFXRenderer
  incbin "../opaque.bin", 5432162, 1480
  vmt_slots 0x7f88a4, 0, 13 ; TOSWSpriteFXManager
  incbin "../opaque.bin", 5433668, 52
  vmt_slots 0x7f8a60, 0, 41 ; TOSWBSpriteFX
  incbin "../opaque.bin", 5433802, 34
  vmt_slots 0x7f8ba4, 0, 44 ; TOSWSpriteFXRenderer
  incbin "../opaque.bin", 5433924, 832
  vmt_slots 0x7fe5bc, 0, 44 ; TOSWCustomAtmosphere
  incbin "../opaque.bin", 5434844, 34
  vmt_slots 0x7fe71c, 0, 44 ; TOSWAtmosphere
  incbin "../opaque.bin", 5434966, 102
  vmt_slots 0x7fea98, 0, 13 ; TOSWAtmosphereFXManager
  incbin "../opaque.bin", 5435094, 42
  vmt_slots 0x7febe8, 0, 41 ; TOSWBAtmosphereFX
  incbin "../opaque.bin", 5435218, 30
  vmt_slots 0x7fed20, 0, 44 ; TOSWAtmosphereFXRenderer
  incbin "../opaque.bin", 5435336, 382
  vmt_slots 0x8019b4, 0, 44 ; TOSWTrail
  incbin "../opaque.bin", 5435806, 98
  vmt_slots 0x801e08, 0, 13 ; TOSWTrailFXManager
  incbin "../opaque.bin", 5435930, 48
  vmt_slots 0x801fa0, 0, 24 ; TOSWBTrailFX
  incbin "../opaque.bin", 5436026, 10
  vmt_slots 0x801fa0, 24, 17 ; TOSWBTrailFX
  incbin "../opaque.bin", 5436070, 30
  vmt_slots 0x8020c8, 0, 44 ; TOSWTrailFXRenderer
  incbin "../opaque.bin", 5436188, 416
  vmt_slots 0x8055a8, 0, 4 ; TXDecalInfo
  incbin "../opaque.bin", 5436612, 62
  vmt_slots 0x805870, 0, 20 ; TXDecalInfoList
  incbin "../opaque.bin", 5436714, 56
  vmt_slots 0x8059b4, 0, 20 ; TXDecalSetList
  incbin "../opaque.bin", 5436810, 36
  vmt_slots 0x805b1c, 0, 4 ; TXRiverDecalInfo
  incbin "../opaque.bin", 5436854, 24
  vmt_slots 0x805b8c, 0, 20 ; TXRiverDecalInfoList
  incbin "../opaque.bin", 5436918, 58
  vmt_slots 0x805ce4, 0, 20 ; TXRiverDecalSet
  incbin "../opaque.bin", 5437016, 36
  vmt_slots 0x805e1c, 0, 20 ; TXRiverDecalSetList
  incbin "../opaque.bin", 5437092, 30
  vmt_slots 0x805f20, 0, 4 ; TXTransitionDecalInfo
  incbin "../opaque.bin", 5437130, 24
  vmt_slots 0x805f94, 0, 20 ; TXTransitionDecalSet
  incbin "../opaque.bin", 5437194, 450
  vmt_slots 0x809788, 0, 44 ; TXDecal
  incbin "../opaque.bin", 5437732, 90
  vmt_slots 0x809bc0, 0, 8 ; TXDecalItem
  incbin "../opaque.bin", 5437838, 38
  vmt_slots 0x809cb0, 0, 10 ; TXDecalCollection
  incbin "../opaque.bin", 5437896, 352
  vmt_slots 0x80cb8c, 0, 44 ; TXTerrain
  incbin "../opaque.bin", 5438336, 434
  vmt_slots 0x8126ac, 0, 44 ; TXHeightField
  incbin "../opaque.bin", 5438858, 628
  vmt_slots 0x81b028, 0, 44 ; TXShadowMap
  incbin "../opaque.bin", 5439574, 374
  vmt_slots 0x81ed00, 0, 20 ; TXSpaceSector
  incbin "../opaque.bin", 5439988, 42
  vmt_slots 0x81ee2c, 0, 44 ; TXSpacePartition
  incbin "../opaque.bin", 5440118, 420
  vmt_slots 0x8287e0, 0, 27 ; TXVector3fList
  incbin "../opaque.bin", 5440592, 350
  vmt_slots 0x82d684, 0, 20 ; TXTerrainSetLibrary
  incbin "../opaque.bin", 5440982, 412
  vmt_slots 0x832c38, 0, 44 ; TXSoundVolume
  incbin "../opaque.bin", 5441482, 160
  vmt_slots 0x83308c, 0, 44 ; TXSoundVolumes
  incbin "../opaque.bin", 5441730, 56
  vmt_slots 0x833248, 0, 8 ; TXSoundItem
  incbin "../opaque.bin", 5441802, 50
  vmt_slots 0x8333a4, 0, 10 ; TXSoundCollection
  incbin "../opaque.bin", 5441872, 30
  vmt_slots 0x833458, 0, 1 ; TXAmbientThreadItem
  incbin "../opaque.bin", 5441904, 24
  vmt_slots 0x8334d0, 0, 1 ; TXAmbientThreadCollection
  incbin "../opaque.bin", 5441930, 422
  vmt_slots 0x836bb8, 0, 8 ; TXBaseProperty
  incbin "../opaque.bin", 5442368, 30
  vmt_slots 0x836c60, 0, 8 ; TXMainProperty
  incbin "../opaque.bin", 5442414, 54
  vmt_slots 0x836e80, 0, 8 ; TXDebugProperty
  incbin "../opaque.bin", 5442484, 32
  vmt_slots 0x836f80, 0, 8 ; TXDesignProperty
  incbin "../opaque.bin", 5442532, 42
  vmt_slots 0x837084, 0, 8 ; TXStringProperty
  incbin "../opaque.bin", 5442590, 42
  vmt_slots 0x8371e4, 0, 8 ; TXCollisionMaskProperty
  incbin "../opaque.bin", 5442648, 76
  vmt_slots 0x837568, 0, 8 ; TXCollisionMeshProperty
  incbin "../opaque.bin", 5442740, 36
  vmt_slots 0x837644, 0, 8 ; TXActorProperty
  incbin "../opaque.bin", 5442792, 50
  vmt_slots 0x8377e8, 0, 8 ; TXMeshMaterialProperty
  incbin "../opaque.bin", 5442858, 24
  vmt_slots 0x837880, 0, 8 ; TXMaterialProperty
  incbin "../opaque.bin", 5442898, 36
  vmt_slots 0x83795c, 0, 8 ; TXStateMachineProperty
  incbin "../opaque.bin", 5442950, 86
  vmt_slots 0x837d04, 0, 8 ; TXMoveProperty
  incbin "../opaque.bin", 5443052, 28
  vmt_slots 0x837dac, 0, 8 ; TXRotateProperty
  incbin "../opaque.bin", 5443096, 30
  vmt_slots 0x837e58, 0, 8 ; TXSoundProperty
  incbin "../opaque.bin", 5443142, 42
  vmt_slots 0x837fbc, 0, 8 ; TXPFXProperty
  incbin "../opaque.bin", 5443200, 74
  vmt_slots 0x838288, 0, 8 ; TXFrameAnimationProperty
  incbin "../opaque.bin", 5443290, 50
  vmt_slots 0x83851c, 0, 8 ; TXScaleProperty
  incbin "../opaque.bin", 5443356, 28
  vmt_slots 0x8385c4, 0, 8 ; TXDirectionUpProperty
  incbin "../opaque.bin", 5443400, 28
  vmt_slots 0x83867c, 0, 8 ; TXDispersitionProperty
  incbin "../opaque.bin", 5443444, 34
  vmt_slots 0x8387b8, 0, 8 ; TXOffsetProperty
  incbin "../opaque.bin", 5443494, 30
  vmt_slots 0x838864, 0, 8 ; TXChildProperty
  incbin "../opaque.bin", 5443540, 32
  vmt_slots 0x838914, 0, 8 ; TXMeshChildrenProperty
  incbin "../opaque.bin", 5443588, 22
  vmt_slots 0x838998, 0, 8 ; TXAutoChildrenProperty
  incbin "../opaque.bin", 5443626, 34
  vmt_slots 0x838a94, 0, 8 ; TXSelectionProperty
  incbin "../opaque.bin", 5443676, 56
  vmt_slots 0x838d08, 0, 8 ; TXDecalProperty
  incbin "../opaque.bin", 5443748, 40
  vmt_slots 0x838e6c, 0, 8 ; TXCmdsProperty
  incbin "../opaque.bin", 5443804, 2166
  vmt_slots 0x8485d4, 0, 8 ; TXCmd
  incbin "../opaque.bin", 5445986, 98
  vmt_slots 0x848a90, 0, 12 ; TXCmds
  incbin "../opaque.bin", 5446108, 736
  vmt_slots 0x84e308, 0, 44 ; TXCliffBlock
  incbin "../opaque.bin", 5446932, 164
  vmt_slots 0x84e8d4, 0, 4 ; TXCliffBlockSetLibrary
  incbin "../opaque.bin", 5447104, 36
  vmt_slots 0x84e9e4, 0, 44 ; TXCliffProxy
  incbin "../opaque.bin", 5447228, 30
  vmt_slots 0x84eb18, 0, 44 ; TXWaterProxy
  incbin "../opaque.bin", 5447346, 728
  vmt_slots 0x853768, 0, 26 ; TXWaterShader
  incbin "../opaque.bin", 5448126, 656
  vmt_slots 0x858348, 0, 26 ; TXLightShader
  incbin "../opaque.bin", 5448834, 544
  vmt_slots 0x85bab8, 0, 20 ; TXAStarList
  incbin "../opaque.bin", 5449418, 218
  vmt_slots 0x85f9d0, 0, 10 ; TXTriggerEvents
  incbin "../opaque.bin", 5449656, 40
  vmt_slots 0x85fb10, 0, 8 ; TXTriggerEvent
  incbin "../opaque.bin", 5449712, 52
  vmt_slots 0x85fce8, 0, 14 ; TXTriggerManager
  incbin "../opaque.bin", 5449792, 236
  vmt_slots 0x86160c, 0, 12 ; TXSoundLibrary
  incbin "../opaque.bin", 5450052, 38
  vmt_slots 0x861734, 0, 8 ; TXSoundLibraryItem
  incbin "../opaque.bin", 5450106, 46
  vmt_slots 0x861860, 0, 10 ; TXSoundLibraryCollection
  incbin "../opaque.bin", 5450172, 138
  vmt_slots 0x862360, 0, 1 ; TXStateMachineStack
  incbin "../opaque.bin", 5450312, 108
  vmt_slots 0x862548, 0, 14 ; TXBaseState
  incbin "../opaque.bin", 5450448, 34
  vmt_slots 0x862630, 0, 14 ; TXDWSState
  incbin "../opaque.bin", 5450510, 600
  vmt_slots 0x8670a4, 0, 1 ; TOSWGuiHitMask
  incbin "../opaque.bin", 5451112, 30
  vmt_slots 0x867120, 0, 58 ; TOSWBaseGui
  incbin "../opaque.bin", 5451258, 34
  vmt_slots 0x867298, 0, 78 ; TOSWBaseGuiControl
  incbin "../opaque.bin", 5451448, 38
  vmt_slots 0x867480, 0, 85 ; TOSWBaseGuiTextControl
  incbin "../opaque.bin", 5451656, 36
  vmt_slots 0x86768c, 0, 78 ; TOSWDummyGuiControl
  incbin "../opaque.bin", 5451848, 30
  vmt_slots 0x867850, 0, 92 ; TOSWImageGuiControl
  incbin "../opaque.bin", 5452062, 846
  vmt_slots 0x86d94c, 0, 1 ; TXAnimationCycleItem
  incbin "../opaque.bin", 5452910, 74
  vmt_slots 0x86dc2c, 0, 2 ; TXAnimationCycles
  incbin "../opaque.bin", 5452988, 74
  vmt_slots 0x86dda8, 0, 1 ; TXAnimationsLibrary
  incbin "../opaque.bin", 5453064, 262
  vmt_slots 0x8702f0, 0, 12 ; TXMaterialLibraryInterface
  incbin "../opaque.bin", 5453350, 54
  vmt_slots 0x8704c4, 0, 8 ; TXMaterialLibraryInterfaceItem
  incbin "../opaque.bin", 5453420, 50
  vmt_slots 0x870694, 0, 10 ; TXMaterialLibraryInterfaceCollection
  incbin "../opaque.bin", 5453490, 162
  vmt_slots 0x8718f8, 0, 1 ; TXTrackPointMoveInfo
  incbin "../opaque.bin", 5453654, 382
  vmt_slots 0x8739a4, 0, 44 ; TOSWDummyCube
  incbin "../opaque.bin", 5454124, 52
  vmt_slots 0x873bd4, 0, 44 ; TOSWSprite
  incbin "../opaque.bin", 5454264, 164
  vmt_slots 0x87447c, 0, 8 ; TOSWLinesNode
  incbin "../opaque.bin", 5454444, 36
  vmt_slots 0x874544, 0, 11 ; TOSWLinesNodes
  incbin "../opaque.bin", 5454502, 30
  vmt_slots 0x8745f8, 0, 44 ; TOSWLineBase
  incbin "../opaque.bin", 5454620, 50
  vmt_slots 0x8747e4, 0, 44 ; TOSWNodedLines
  incbin "../opaque.bin", 5454758, 56
  vmt_slots 0x874a14, 0, 44 ; TOSWLines
  incbin "../opaque.bin", 5454902, 46
  vmt_slots 0x874bf4, 0, 44 ; TOSWQuadricObject
  incbin "../opaque.bin", 5455036, 46
  vmt_slots 0x874df8, 0, 44 ; TOSWSphere
  incbin "../opaque.bin", 5455170, 470
  vmt_slots 0x8794cc, 0, 13 ; TOSWFountainFXManager
  incbin "../opaque.bin", 5455666, 48
  vmt_slots 0x879640, 0, 41 ; TOSWBFountainFX
  incbin "../opaque.bin", 5455796, 32
  vmt_slots 0x879784, 0, 44 ; TOSWFountainFXRenderer
  incbin "../opaque.bin", 5455916, 594
  vmt_slots 0x87de24, 0, 13 ; TOSWThorFXManager
  incbin "../opaque.bin", 5456536, 48
  vmt_slots 0x87df88, 0, 30 ; TOSWBThorFX
  incbin "../opaque.bin", 5456644, 8
  vmt_slots 0x87df88, 30, 11 ; TOSWBThorFX
  incbin "../opaque.bin", 5456674, 88
  vmt_slots 0x87e36c, 0, 44 ; TOSWThorFXRenderer
  incbin "../opaque.bin", 5456850, 446
  vmt_slots 0x8814ac, 0, 41 ; TXTracerFX
  incbin "../opaque.bin", 5457378, 50
  vmt_slots 0x88162c, 0, 2 ; TXTracerParticle
  incbin "../opaque.bin", 5457432, 22
  vmt_slots 0x881694, 0, 1 ; TXTracerFXLifePreset
  incbin "../opaque.bin", 5457456, 26
  vmt_slots 0x8816fc, 0, 13 ; TXTracerFXManager
  incbin "../opaque.bin", 5457508, 32
  vmt_slots 0x8817d0, 0, 44 ; TXTracerFXRenderer
  incbin "../opaque.bin", 5457628, 394
  vmt_slots 0x884d98, 0, 13 ; TOSWFireFXManager
  incbin "../opaque.bin", 5458048, 96
  vmt_slots 0x885150, 0, 41 ; TOSWBFireFX
  incbin "../opaque.bin", 5458226, 40
  vmt_slots 0x885300, 0, 44 ; TOSWFireFXRenderer
  incbin "../opaque.bin", 5458354, 336
  vmt_slots 0x8873f4, 0, 16 ; TOSWParticle
  incbin "../opaque.bin", 5458722, 30
  vmt_slots 0x8874bc, 0, 16 ; TOSWParticleList
  incbin "../opaque.bin", 5458784, 40
  vmt_slots 0x8875dc, 0, 21 ; TOSWParticleFXManager
  incbin "../opaque.bin", 5458866, 54
  vmt_slots 0x8877e0, 0, 41 ; TOSWParticleFXEffect
  incbin "../opaque.bin", 5459002, 42
  vmt_slots 0x8879c4, 0, 44 ; TOSWParticleFXRenderer
  incbin "../opaque.bin", 5459132, 62
  vmt_slots 0x887d60, 0, 41 ; TOSWSourcePFXEffect
  incbin "../opaque.bin", 5459276, 84
  vmt_slots 0x888188, 0, 21 ; TOSWDynamicPFXManager
  incbin "../opaque.bin", 5459402, 38
  vmt_slots 0x8882c8, 0, 8 ; TPFXLifeColor
  incbin "../opaque.bin", 5459456, 50
  vmt_slots 0x888428, 0, 10 ; TPFXLifeColors
  incbin "../opaque.bin", 5459526, 32
  vmt_slots 0x8884dc, 0, 21 ; TOSWLifeColoredPFXManager
  incbin "../opaque.bin", 5459600, 50
  vmt_slots 0x8886a4, 0, 23 ; TOSWBaseSpritePFXManager
  incbin "../opaque.bin", 5459696, 764
  vmt_slots 0x88ed88, 0, 1 ; TOSWStateCache
  incbin "../opaque.bin", 5460462, 138
  vmt_slots 0x890110, 0, 5 ; TOSWUpdateAbleObject
  incbin "../opaque.bin", 5460610, 32
  vmt_slots 0x8901c0, 0, 13 ; TOSWCadenceAbleComponent
  incbin "../opaque.bin", 5460668, 30
  vmt_slots 0x890290, 0, 14 ; TOSWUpdateAbleComponent
  incbin "../opaque.bin", 5460726, 30
  vmt_slots 0x890360, 0, 5 ; TOSWCoordinates
  incbin "../opaque.bin", 5460766, 42
  vmt_slots 0x890450, 0, 5 ; TOSWCoordinates4
  incbin "../opaque.bin", 5460818, 34
  vmt_slots 0x89050c, 0, 8 ; TOSWNode
  incbin "../opaque.bin", 5460868, 48
  vmt_slots 0x8905fc, 0, 11 ; TOSWNodes
  incbin "../opaque.bin", 5460938, 986
  vmt_slots 0x894e08, 0, 1 ; TOSWParserStruct
  incbin "../opaque.bin", 5461926, 32
  vmt_slots 0x894eb4, 0, 1 ; TOSWParserEx
  incbin "../opaque.bin", 5461960, 1068
  vmt_slots 0x89b808, 0, 2 ; TOSWDataConvertor_Base
  incbin "../opaque.bin", 5463032, 22
  vmt_slots 0x89b874, 0, 2 ; TOSWDC_String
  incbin "../opaque.bin", 5463058, 22
  vmt_slots 0x89b8d8, 0, 2 ; TOSWDC_Integer
  incbin "../opaque.bin", 5463084, 22
  vmt_slots 0x89b93c, 0, 2 ; TOSWDC_Word
  incbin "../opaque.bin", 5463110, 22
  vmt_slots 0x89b99c, 0, 2 ; TOSWDC_LongWord
  incbin "../opaque.bin", 5463136, 22
  vmt_slots 0x89ba00, 0, 2 ; TOSWDC_Single
  incbin "../opaque.bin", 5463162, 22
  vmt_slots 0x89ba64, 0, 2 ; TOSWDC_Double
  incbin "../opaque.bin", 5463188, 22
  vmt_slots 0x89bac8, 0, 2 ; TOSWDC_Boolean
  incbin "../opaque.bin", 5463214, 22
  vmt_slots 0x89bb2c, 0, 2 ; TOSWDC_Byte
  incbin "../opaque.bin", 5463240, 86
  vmt_slots 0x89c098, 0, 1 ; TOSWPakCollection
  incbin "../opaque.bin", 5463328, 30
  vmt_slots 0x89c128, 0, 8 ; TOSWPakFileStream
  incbin "../opaque.bin", 5463374, 32
  vmt_slots 0x89c1d8, 0, 1 ; TOSWPak
  incbin "../opaque.bin", 5463408, 116
  vmt_slots 0x89cfe0, 0, 8 ; TVirtualReader
  incbin "../opaque.bin", 5463540, 8
  vmt_slots 0x89cfe0, 8, 2 ; TVirtualReader
  incbin "../opaque.bin", 5463552, 22
  vmt_slots 0x89d064, 0, 8 ; TVirtualWriter
  incbin "../opaque.bin", 5463590, 38
  vmt_slots 0x89d150, 0, 16 ; TPersistentObject
  incbin "../opaque.bin", 5463660, 30
  vmt_slots 0x89d228, 0, 20 ; TPersistentObjectList
  incbin "../opaque.bin", 5463730, 28
  vmt_slots 0x89d318, 0, 10 ; TBinaryReader
  incbin "../opaque.bin", 5463778, 22
  vmt_slots 0x89d39c, 0, 8 ; TBinaryWriter
  incbin "../opaque.bin", 5463816, 242
  vmt_slots 0x89eafc, 0, 61 ; TMemoEditor
  incbin "../opaque.bin", 5464180, 112
  vmt_slots 0x89f090, 0, 61 ; TAIXVarsEditor
  incbin "../opaque.bin", 5464414, 104
  vmt_slots 0x89f814, 0, 61 ; TFrmScriptFields
  incbin "../opaque.bin", 5464640, 162
  vmt_slots 0x8a069c, 0, 12 ; TheFontStock
  incbin "../opaque.bin", 5464826, 44
  vmt_slots 0x8a078c, 0, 17 ; TheTextDrawer
  incbin "../opaque.bin", 5464904, 96
  vmt_slots 0x8a13c8, 0, 5 ; TSynHighlighterAttributes
  incbin "../opaque.bin", 5465010, 52
  vmt_slots 0x8a14fc, 0, 39 ; TSynCustomHighlighter
  incbin "../opaque.bin", 5465140, 36
  vmt_slots 0x8a1690, 0, 4 ; TSynHighlighterList
  incbin "../opaque.bin", 5465184, 368
  vmt_slots 0x8a3688, 0, 3 ; TSynSelectedColor
  incbin "../opaque.bin", 5465558, 44
  vmt_slots 0x8a37f0, 0, 3 ; TSynGutter
  incbin "../opaque.bin", 5465608, 110
  vmt_slots 0x8a3b90, 0, 3 ; TSynBookMarkOpt
  incbin "../opaque.bin", 5465724, 54
  vmt_slots 0x8a3d3c, 0, 3 ; TSynGlyph
  incbin "../opaque.bin", 5465784, 64
  vmt_slots 0x8a3eb4, 0, 3 ; TSynMethodChain
  incbin "../opaque.bin", 5465854, 22
  vmt_slots 0x8a3f1c, 0, 3 ; TSynNotifyEventChain
  incbin "../opaque.bin", 5465882, 46
  vmt_slots 0x8a3fec, 0, 5 ; TSynEditSearchCustom
  incbin "../opaque.bin", 5465938, 10
  vmt_slots 0x8a3fec, 5, 15 ; TSynEditSearchCustom
  incbin "../opaque.bin", 5465978, 164
  vmt_slots 0x8a5380, 0, 32 ; TSynEditStringList
  incbin "../opaque.bin", 5466206, 54
  vmt_slots 0x8a54f8, 0, 3 ; TSynEditUndoItem
  incbin "../opaque.bin", 5466266, 32
  vmt_slots 0x8a55a8, 0, 3 ; TSynEditUndoList
  incbin "../opaque.bin", 5466304, 32
  vmt_slots 0x8a5658, 0, 1 ; TSynEditFiler
  incbin "../opaque.bin", 5466338, 22
  vmt_slots 0x8a5760, 0, 1 ; TSynEditFileWriter
  incbin "../opaque.bin", 5466362, 176
  vmt_slots 0x8a6e6c, 0, 8 ; TSynEditKeyStroke
  incbin "../opaque.bin", 5466554, 48
  vmt_slots 0x8a6f88, 0, 10 ; TSynEditKeyStrokes
  incbin "../opaque.bin", 5466622, 610
  vmt_slots 0x8aa190, 0, 4 ; TSynEditMark
  incbin "../opaque.bin", 5467240, 34
  vmt_slots 0x8aa268, 0, 4 ; TSynEditMarkList
  incbin "../opaque.bin", 5467282, 46
  vmt_slots 0x8aa3a4, 0, 88 ; TCustomSynEdit
  incbin "../opaque.bin", 5467504, 104
  vmt_slots 0x8aa68c, 0, 88 ; TSynEdit
  incbin "../opaque.bin", 5467784, 1556
  vmt_slots 0x8bd2cc, 0, 39 ; TSynPasSyn
  incbin "../opaque.bin", 5469418, 826
  vmt_slots 0x8c0598, 0, 20 ; TSynEditSearch
  incbin "../opaque.bin", 5470284, 50
  vmt_slots 0x8c0b7c, 0, 61 ; TAIXArgsEditor
  incbin "../opaque.bin", 5470456, 132
  vmt_slots 0x8c1394, 0, 61 ; TFormStateMachines
  incbin "../opaque.bin", 5470710, 242
  vmt_slots 0x8c2548, 0, 1 ; TAIXEditorState
  incbin "../opaque.bin", 5470954, 30
  vmt_slots 0x8c25a8, 0, 61 ; TAIXEditor
  incbin "../opaque.bin", 5471106, 886
  vmt_slots 0x8c9330, 0, 61 ; TFormScriptEvaluate
  incbin "../opaque.bin", 5472114, 212
  vmt_slots 0x8ca28c, 0, 61 ; TFormDWSDebugger
  incbin "../opaque.bin", 5472448, 330
  vmt_slots 0x8ccad4, 0, 61 ; TFormDbgCtrl
  incbin "../opaque.bin", 5472900, 284
  vmt_slots 0x8cda98, 0, 61 ; TfrmDebug
  incbin "../opaque.bin", 5473306, 760
  vmt_slots 0x8d02c0, 0, 12 ; TCustomApplicationEvents
  incbin "../opaque.bin", 5474090, 30
  vmt_slots 0x8d038c, 0, 12 ; TApplicationEvents
  incbin "../opaque.bin", 5474144, 58
  vmt_slots 0x8d0654, 0, 12 ; TMultiCaster
  incbin "../opaque.bin", 5474226, 248
  vmt_slots 0x8d17f4, 0, 22 ; TXBaseVideoPlayer
  incbin "../opaque.bin", 5474518, 56
  vmt_slots 0x8d19dc, 0, 22 ; TXVideoPlayer
  incbin "../opaque.bin", 5474618, 50
  vmt_slots 0x8d1b60, 0, 13 ; TXVideoPlayList
  incbin "../opaque.bin", 5474694, 368
  vmt_slots 0x8d3330, 0, 61 ; TFormHelloScreen
  incbin "../opaque.bin", 5475184, 230
  vmt_slots 0x8d427c, 0, 7 ; TTntFileStream
  incbin "../opaque.bin", 5475428, 24
  vmt_slots 0x8d42f4, 0, 34 ; TAnsiStrings
  incbin "../opaque.bin", 5475520, 32
  vmt_slots 0x8d4404, 0, 34 ; TAnsiStringsForWideStringsAdapter
  incbin "../opaque.bin", 5475620, 32
  vmt_slots 0x8d4544, 0, 35 ; TTntStrings
  incbin "../opaque.bin", 5475722, 34
  vmt_slots 0x8d4678, 0, 41 ; TTntStringList
  incbin "../opaque.bin", 5475838, 30
  vmt_slots 0x8d47a4, 0, 12 ; TWideComponentHelper
  incbin "../opaque.bin", 5475892, 364
  vmt_slots 0x8d6b8c, 0, 33 ; TWideStrings
  incbin "../opaque.bin", 5476322, 208
  vmt_slots 0x8d7f2c, 0, 21 ; TTntAction
  incbin "../opaque.bin", 5476572, 48
  vmt_slots 0x8d8044, 0, 31 ; TTntMenuActionLink
  incbin "../opaque.bin", 5476682, 22
  vmt_slots 0x8d8120, 0, 38 ; TTntListViewActionLink
  incbin "../opaque.bin", 5476780, 22
  vmt_slots 0x8d821c, 0, 38 ; TTntComboBoxExActionLink
  incbin "../opaque.bin", 5476878, 22
  vmt_slots 0x8d831c, 0, 31 ; TTntSpeedButtonActionLink
  incbin "../opaque.bin", 5476962, 22
  vmt_slots 0x8d8400, 0, 31 ; TTntToolButtonActionLink
  incbin "../opaque.bin", 5477046, 22
  vmt_slots 0x8d84e4, 0, 31 ; TTntButtonActionLink
  incbin "../opaque.bin", 5477130, 22
  vmt_slots 0x8d85c4, 0, 31 ; TTntWinControlActionLink
  incbin "../opaque.bin", 5477214, 22
  vmt_slots 0x8d86a8, 0, 31 ; TTntControlActionLink
  incbin "../opaque.bin", 5477298, 26
  vmt_slots 0x8d8788, 0, 12 ; TCustomActionHelper
  incbin "../opaque.bin", 5477348, 212
  vmt_slots 0x8d9860, 0, 63 ; TTntCustomEdit
  incbin "../opaque.bin", 5477686, 42
  vmt_slots 0x8d9a14, 0, 63 ; TTntEdit
  incbin "../opaque.bin", 5477854, 230
  vmt_slots 0x8da36c, 0, 35 ; TTntComboBoxStrings
  incbin "../opaque.bin", 5478154, 30
  vmt_slots 0x8da48c, 0, 32 ; TD7PatchedComboBoxStrings
  incbin "../opaque.bin", 5478248, 46
  vmt_slots 0x8da61c, 0, 74 ; TTntCustomComboBox
  incbin "../opaque.bin", 5478442, 54
  vmt_slots 0x8da834, 0, 74 ; TTntComboBox
  incbin "../opaque.bin", 5478644, 236
  vmt_slots 0x8db288, 0, 35 ; TTntListBoxStrings
  incbin "../opaque.bin", 5478950, 44
  vmt_slots 0x8db414, 0, 65 ; TTntCustomListBox
  incbin "../opaque.bin", 5479124, 46
  vmt_slots 0x8db5e0, 0, 65 ; TTntListBox
  incbin "../opaque.bin", 5479300, 250
  vmt_slots 0x8dc028, 0, 38 ; TTntCustomLabel
  incbin "../opaque.bin", 5479626, 48
  vmt_slots 0x8dc188, 0, 38 ; TTntLabel
  incbin "../opaque.bin", 5479750, 168
  vmt_slots 0x8dc82c, 0, 53 ; TTntButton
  incbin "../opaque.bin", 5480024, 474
  vmt_slots 0x8dfe58, 0, 21 ; TTntHintAction
  incbin "../opaque.bin", 5480540, 64
  vmt_slots 0x8e0108, 0, 12 ; TTntApplication
  incbin "../opaque.bin", 5480628, 112
  vmt_slots 0x8e0698, 0, 35 ; TTntAppIdleEventControl
  incbin "../opaque.bin", 5480810, 118
  vmt_slots 0x8e0bd8, 0, 18 ; TTntMenuItem
  incbin "../opaque.bin", 5480964, 52
  vmt_slots 0x8e0d0c, 0, 5 ; TTntPopupList
  incbin "../opaque.bin", 5481026, 224
  vmt_slots 0x8e2710, 0, 56 ; TTntCustomHintWindow
  incbin "../opaque.bin", 5481362, 34
  vmt_slots 0x8e2890, 0, 12 ; TWideControlHelper
  incbin "../opaque.bin", 5481420, 100
  vmt_slots 0x8e3008, 0, 12 ; TWinControlTrap
  incbin "../opaque.bin", 5481544, 606
  vmt_slots 0x8e5868, 0, 36 ; TTntSpeedButton
  incbin "../opaque.bin", 5482222, 218
  vmt_slots 0x8e6bdc, 0, 17 ; TOleServer
  incbin "../opaque.bin", 5482474, 100
  vmt_slots 0x8e7300, 0, 50 ; TTntTabSheet
  incbin "../opaque.bin", 5482674, 54
  vmt_slots 0x8e74a4, 0, 55 ; TTntPageControl
  incbin "../opaque.bin", 5482838, 124
  vmt_slots 0x8e7e54, 0, 1 ; TXConfig
  incbin "../opaque.bin", 5482964, 224
  vmt_slots 0x8e9208, 0, 61 ; TProgressForm
  incbin "../opaque.bin", 5483310, 60
  vmt_slots 0x8e9458, 0, 61 ; TFormConfig
  incbin "../opaque.bin", 5483492, 824
  vmt_slots 0x8ee0e0, 0, 61 ; TMainForm
  incbin "../opaque.bin", 5484438, 8810
