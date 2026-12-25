object FormEditActor: TFormEditActor
  Left = 249
  Top = 178
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'FormEditActor'
  ClientHeight = 522
  ClientWidth = 780
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenuFrmEditActor
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 13
  object LabelDirectionXYZ: TLabel
    Left = 3
    Top = 37
    Width = 42
    Height = 13
    Caption = 'Direction'
  end
  object LabelUp: TLabel
    Left = 3
    Top = 61
    Width = 14
    Height = 13
    Caption = 'Up'
  end
  object LabelPosition: TLabel
    Left = 3
    Top = 85
    Width = 37
    Height = 13
    Caption = 'Position'
  end
  object LabelScale: TLabel
    Left = 3
    Top = 109
    Width = 27
    Height = 13
    Caption = 'Scale'
  end
  object LabelRollAngle: TLabel
    Left = 3
    Top = 131
    Width = 48
    Height = 13
    Caption = 'Roll Angle'
  end
  object LabelPitchAngle: TLabel
    Left = 3
    Top = 155
    Width = 54
    Height = 13
    Caption = 'Pitch Angle'
  end
  object LabelTurnAngle: TLabel
    Left = 3
    Top = 180
    Width = 52
    Height = 13
    Caption = 'Turn Angle'
  end
  object LabelTag: TLabel
    Left = 3
    Top = 204
    Width = 19
    Height = 13
    Caption = 'Tag'
  end
  object Label2: TLabel
    Left = 3
    Top = 228
    Width = 45
    Height = 13
    Caption = 'Tag Float'
  end
  object LabelVisibilityCulling: TLabel
    Left = 204
    Top = 219
    Width = 70
    Height = 13
    Caption = 'Visibility Culling'
  end
  object LabelNormalsOrientation: TLabel
    Left = 204
    Top = 243
    Width = 92
    Height = 13
    Caption = 'Normals Orientation'
  end
  object LabelObjectsSorting: TLabel
    Left = 204
    Top = 267
    Width = 72
    Height = 13
    Caption = 'Objects Sorting'
  end
  object Label1: TLabel
    Left = 204
    Top = 290
    Width = 76
    Height = 13
    Caption = 'Animation Mode'
  end
  object SpeedButtonDirectionEdit: TSpeedButton
    Left = 81
    Top = 34
    Width = 15
    Height = 22
    Caption = '...'
    OnClick = SpeedButtonDirectionEditClick
  end
  object SpeedButtonUpEdit: TSpeedButton
    Left = 81
    Top = 57
    Width = 15
    Height = 22
    Caption = '...'
    OnClick = SpeedButtonUpEditClick
  end
  object SpeedButtonPositoinEdit: TSpeedButton
    Left = 81
    Top = 83
    Width = 15
    Height = 22
    Caption = '...'
    OnClick = SpeedButtonPositoinEditClick
  end
  object SpeedButtonScaleEdit: TSpeedButton
    Left = 81
    Top = 108
    Width = 15
    Height = 22
    Caption = '...'
    OnClick = SpeedButtonScaleEditClick
  end
  object Label3: TLabel
    Left = 204
    Top = 321
    Width = 123
    Height = 13
    Caption = 'Animations Load From File'
  end
  object LabelCurrentFrame: TLabel
    Left = 3
    Top = 255
    Width = 66
    Height = 13
    Caption = 'Current Frame'
  end
  object LabelCurrentFrameDelta: TLabel
    Left = 3
    Top = 276
    Width = 94
    Height = 13
    Caption = 'Current Frame Delta'
  end
  object LabelStartFrame: TLabel
    Left = 3
    Top = 302
    Width = 54
    Height = 13
    Caption = 'Start Frame'
  end
  object LabelEndFrame: TLabel
    Left = 3
    Top = 330
    Width = 51
    Height = 13
    Caption = 'End Frame'
  end
  object LabelFrameInterpolation: TLabel
    Left = 204
    Top = 170
    Width = 90
    Height = 13
    Caption = 'Frame Interpolation'
  end
  object LabelInterval: TLabel
    Left = 3
    Top = 354
    Width = 35
    Height = 13
    Caption = 'Interval'
  end
  object LabelReference: TLabel
    Left = 204
    Top = 195
    Width = 50
    Height = 13
    Caption = 'Reference'
  end
  object LabelMaterialName: TLabel
    Left = 3
    Top = 399
    Width = 68
    Height = 13
    Caption = 'Material Name'
  end
  object LabelMaterialIndex: TLabel
    Left = 3
    Top = 376
    Width = 66
    Height = 13
    Caption = 'Material Index'
  end
  object LabelLODIndex: TLabel
    Left = 204
    Top = 33
    Width = 51
    Height = 13
    Caption = 'LOD Index'
  end
  object LabelActorIndex: TLabel
    Left = 204
    Top = 6
    Width = 54
    Height = 13
    Caption = 'Actor Index'
  end
  object LabelActorList: TLabel
    Left = 3
    Top = 422
    Width = 44
    Height = 13
    Caption = 'Actor List'
  end
  object LabelLODList: TLabel
    Left = 268
    Top = 421
    Width = 38
    Height = 13
    Caption = 'LODList'
  end
  object LabelDistanceMin: TLabel
    Left = 483
    Top = 448
    Width = 62
    Height = 13
    Caption = 'Distance Min'
  end
  object LabelDistanceMax: TLabel
    Left = 483
    Top = 475
    Width = 65
    Height = 13
    Caption = 'Distance Max'
  end
  object LabelLODFrameInterpolation: TLabel
    Left = 483
    Top = 421
    Width = 115
    Height = 13
    Caption = 'LOD Frame Interpolation'
  end
  object LabelMaxDistance: TLabel
    Left = 3
    Top = 8
    Width = 65
    Height = 13
    Caption = 'Max Distance'
  end
  object LabelTransformationFrameList: TLabel
    Left = 203
    Top = 368
    Width = 114
    Height = 13
    Caption = 'Transformation frame list'
  end
  object LabelScaleFrames: TLabel
    Left = 483
    Top = 504
    Width = 61
    Height = 13
    Caption = 'ScaleFrames'
  end
  object CheckBoxAutoCenteringMacCenterX: TCheckBox
    Left = 481
    Top = 33
    Width = 169
    Height = 17
    Caption = 'Auto Centering.macCenterX'
    TabOrder = 0
    OnClick = CheckBoxAutoCenteringMacCenterXClick
  end
  object CheckBoxAutoCenteringMacCenterY: TCheckBox
    Left = 481
    Top = 49
    Width = 169
    Height = 17
    Caption = 'Auto Centering.macCenterY'
    TabOrder = 1
    OnClick = CheckBoxAutoCenteringMacCenterYClick
  end
  object CheckBoxAutoCenteringMacCenterZ: TCheckBox
    Left = 481
    Top = 65
    Width = 169
    Height = 17
    Caption = 'Auto Centering.macCenterZ'
    TabOrder = 2
    OnClick = CheckBoxAutoCenteringMacCenterZClick
  end
  object CheckBoxAutoCenteringMacUseBarycenter: TCheckBox
    Left = 481
    Top = 81
    Width = 185
    Height = 17
    Caption = 'Auto Centering.macUseBarycenter'
    TabOrder = 3
    OnClick = CheckBoxAutoCenteringMacUseBarycenterClick
  end
  object EditDirection: TEdit
    Left = 99
    Top = 33
    Width = 97
    Height = 21
    ReadOnly = True
    TabOrder = 4
  end
  object EditUp: TEdit
    Left = 99
    Top = 57
    Width = 97
    Height = 21
    ReadOnly = True
    TabOrder = 5
  end
  object EditPosition: TEdit
    Left = 99
    Top = 81
    Width = 97
    Height = 21
    ReadOnly = True
    TabOrder = 6
  end
  object EditScale: TEdit
    Left = 99
    Top = 105
    Width = 97
    Height = 21
    ReadOnly = True
    TabOrder = 7
  end
  object EditRollAngle: TEdit
    Left = 99
    Top = 129
    Width = 97
    Height = 21
    TabOrder = 8
    OnChange = EditRollAngleChange
  end
  object EditPitchAngle: TEdit
    Left = 99
    Top = 153
    Width = 97
    Height = 21
    TabOrder = 9
    OnChange = EditPitchAngleChange
  end
  object EditTurnAngle: TEdit
    Left = 99
    Top = 177
    Width = 97
    Height = 21
    TabOrder = 10
    OnChange = EditTurnAngleChange
  end
  object CheckBoxShowAxes: TCheckBox
    Left = 481
    Top = 17
    Width = 81
    Height = 17
    Caption = 'Show Axes'
    TabOrder = 11
    OnClick = CheckBoxShowAxesClick
  end
  object EditTag: TEdit
    Left = 99
    Top = 201
    Width = 97
    Height = 21
    TabOrder = 12
    OnChange = EditTagChange
  end
  object EditTagFloat: TEdit
    Left = 99
    Top = 225
    Width = 97
    Height = 21
    TabOrder = 13
    OnChange = EditTagFloatChange
  end
  object ComboBoxVisibilityCulling: TComboBox
    Left = 340
    Top = 213
    Width = 121
    Height = 19
    Style = csOwnerDrawFixed
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 14
    Text = 'vcInherited'
    OnChange = ComboBoxVisibilityCullingChange
    Items.Strings = (
      'vcInherited'
      'vcNone'
      'vcObjectBased'
      'vcHierarchical')
  end
  object CheckBoxVisible: TCheckBox
    Left = 481
    Top = 1
    Width = 65
    Height = 17
    Caption = 'Visible'
    TabOrder = 15
    OnClick = CheckBoxVisibleClick
  end
  object ComboBoxNormalsOrientation: TComboBox
    Left = 340
    Top = 238
    Width = 121
    Height = 19
    Style = csOwnerDrawFixed
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 16
    Text = 'mnoDefault '
    OnChange = ComboBoxNormalsOrientationChange
    Items.Strings = (
      'mnoDefault '
      'mnoInvert ')
  end
  object ComboBoxObjectsSorting: TComboBox
    Left = 340
    Top = 263
    Width = 121
    Height = 19
    Style = csOwnerDrawFixed
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 17
    Text = 'osInherited           '
    OnChange = ComboBoxObjectsSortingChange
    Items.Strings = (
      'osInherited           '
      'osNone                '
      'osRenderFarthestFirst '
      'osRenderBlendedLast   '
      'osRenderNearestFirst  ')
  end
  object CheckBoxOptionsAoRenderOptimize: TCheckBox
    Left = 481
    Top = 97
    Width = 153
    Height = 17
    Caption = 'Options.aoRender Optimize'
    TabOrder = 18
    OnClick = CheckBoxOptionsAoRenderOptimizeClick
  end
  object CheckBoxOptionsAoNone: TCheckBox
    Left = 481
    Top = 113
    Width = 97
    Height = 17
    Caption = 'Options.aoNone'
    TabOrder = 19
    OnClick = CheckBoxOptionsAoNoneClick
  end
  object CheckBoxObjectStyleOsDirectDraw: TCheckBox
    Left = 481
    Top = 209
    Width = 153
    Height = 17
    Caption = 'Object Style.osDirectDraw'
    TabOrder = 20
    OnClick = CheckBoxObjectStyleOsDirectDrawClick
  end
  object CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWinding: TCheckBox
    Left = 481
    Top = 257
    Width = 313
    Height = 17
    Caption = 'Object Style.osDoes Temper With Colors or Face Winding'
    TabOrder = 21
    OnClick = CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWindingClick
  end
  object CheckBoxObjectStyleOsIgnoreDepthBuffer: TCheckBox
    Left = 481
    Top = 225
    Width = 201
    Height = 17
    Caption = 'Object Style.osIgnoreDepth Buffer'
    TabOrder = 22
    OnClick = CheckBoxObjectStyleOsIgnoreDepthBufferClick
  end
  object CheckBoxObjectStyleOsNoVisibilityCulling: TCheckBox
    Left = 481
    Top = 241
    Width = 249
    Height = 17
    Caption = 'Object Style.osNo Visibility Culling'
    TabOrder = 23
    OnClick = CheckBoxObjectStyleOsNoVisibilityCullingClick
  end
  object ComboBoxAnimationMode: TComboBox
    Left = 340
    Top = 289
    Width = 121
    Height = 19
    Style = csOwnerDrawFixed
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 24
    Text = 'aamLoop '
    OnChange = ComboBoxAnimationModeChange
    Items.Strings = (
      'aamLoop '
      'aamPlayOnce'
      'aamNone'
      'aamBounceForward'
      'aamBounceBackward'
      'aamLoopBackward')
  end
  object ButtonAnimationsLoadFromFileEdit: TButton
    Left = 606
    Top = 317
    Width = 49
    Height = 17
    Caption = 'Edit'
    TabOrder = 25
    OnClick = ButtonAnimationsLoadFromFileEditClick
  end
  object EditCurrentFrame: TEdit
    Left = 99
    Top = 252
    Width = 97
    Height = 21
    TabOrder = 26
    OnChange = EditCurrentFrameChange
  end
  object EditCurrentFrameDelta: TEdit
    Left = 99
    Top = 276
    Width = 97
    Height = 21
    TabOrder = 27
    OnChange = EditCurrentFrameDeltaChange
  end
  object EditStartFrame: TEdit
    Left = 99
    Top = 300
    Width = 97
    Height = 21
    TabOrder = 28
    OnChange = EditStartFrameChange
  end
  object EditEndFrame: TEdit
    Left = 99
    Top = 324
    Width = 97
    Height = 21
    TabOrder = 29
    OnChange = EditEndFrameChange
  end
  object ComboBoxFrameInterpolation: TComboBox
    Left = 340
    Top = 166
    Width = 121
    Height = 19
    Style = csOwnerDrawFixed
    ItemHeight = 13
    TabOrder = 30
    OnChange = ComboBoxFrameInterpolationChange
    Items.Strings = (
      'afpNone '
      'afpLinear'
      'afpSkin'
      'afpLSkin')
  end
  object EditInterval: TEdit
    Left = 99
    Top = 348
    Width = 97
    Height = 21
    TabOrder = 31
    OnChange = EditIntervalChange
  end
  object ComboBoxReference: TComboBox
    Left = 340
    Top = 189
    Width = 121
    Height = 19
    Style = csOwnerDrawFixed
    ItemHeight = 13
    TabOrder = 32
    OnChange = ComboBoxReferenceChange
    Items.Strings = (
      'aarMorph'
      'aarNone'
      'aarTransform')
  end
  object EditMaterialName: TEdit
    Left = 99
    Top = 395
    Width = 97
    Height = 21
    TabOrder = 33
    OnChange = EditMaterialNameChange
  end
  object EditMaterialIndex: TEdit
    Left = 99
    Top = 372
    Width = 97
    Height = 21
    TabOrder = 34
    OnChange = EditMaterialIndexChange
  end
  object CheckBoxUseMeshMaterials: TCheckBox
    Left = 481
    Top = 129
    Width = 121
    Height = 17
    Caption = 'Use Mesh Materials'
    TabOrder = 35
    OnClick = CheckBoxUseMeshMaterialsClick
  end
  object CheckBoxIgnoreMissingTextures: TCheckBox
    Left = 481
    Top = 145
    Width = 137
    Height = 17
    Caption = 'Ignore Missing Textures'
    TabOrder = 36
    OnClick = CheckBoxIgnoreMissingTexturesClick
  end
  object EditLODIndex: TEdit
    Left = 340
    Top = 30
    Width = 121
    Height = 21
    TabOrder = 37
    OnChange = EditLODIndexChange
  end
  object EditActorIndex: TEdit
    Left = 340
    Top = 2
    Width = 121
    Height = 21
    TabOrder = 38
    OnChange = EditActorIndexChange
  end
  object ListBoxActorList: TListBox
    Left = 99
    Top = 420
    Width = 158
    Height = 78
    ItemHeight = 13
    TabOrder = 39
    OnClick = ListBoxActorListClick
  end
  object ButtonActorListAdd: TButton
    Left = 100
    Top = 504
    Width = 49
    Height = 17
    Caption = 'Add'
    TabOrder = 40
    OnClick = ButtonActorListAddClick
  end
  object ButtonActorListRemove: TButton
    Left = 209
    Top = 504
    Width = 49
    Height = 17
    Caption = 'Remove'
    TabOrder = 41
    OnClick = ButtonActorListRemoveClick
  end
  object ListBoxLODList: TListBox
    Left = 309
    Top = 420
    Width = 158
    Height = 78
    ItemHeight = 13
    TabOrder = 42
    OnClick = ListBoxLODListClick
  end
  object ButtonLODListAdd: TButton
    Left = 311
    Top = 504
    Width = 49
    Height = 17
    Caption = 'Add'
    TabOrder = 43
    OnClick = ButtonLODListAddClick
  end
  object ButtonLODListRemove: TButton
    Left = 418
    Top = 504
    Width = 49
    Height = 17
    Caption = 'Remove'
    TabOrder = 44
    OnClick = ButtonLODListRemoveClick
  end
  object ButtonEditActorName: TButton
    Left = 154
    Top = 504
    Width = 49
    Height = 17
    Caption = 'Edit'
    TabOrder = 45
    OnClick = ButtonEditActorNameClick
  end
  object EditAnimationsLoadFromFile: TEdit
    Left = 340
    Top = 315
    Width = 260
    Height = 21
    TabOrder = 46
    OnChange = EditAnimationsLoadFromFileChange
  end
  object EditDistanceMin: TEdit
    Left = 603
    Top = 444
    Width = 57
    Height = 21
    TabOrder = 47
    OnChange = EditDistanceMinChange
  end
  object EditDistanceMax: TEdit
    Left = 603
    Top = 471
    Width = 57
    Height = 21
    TabOrder = 48
    OnChange = EditDistanceMaxChange
  end
  object ComboBoxLODFrameInterpolation: TComboBox
    Left = 603
    Top = 416
    Width = 129
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    TabOrder = 49
    OnChange = ComboBoxLODFrameInterpolationChange
    Items.Strings = (
      'afpNone '
      'afpLinear'
      'afpSkin'
      'afpLSkin')
  end
  object CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequest: TCheckBox
    Left = 481
    Top = 273
    Width = 313
    Height = 17
    Caption = 'Render Optimize Options.baroCompile Frame On Request'
    TabOrder = 50
    OnClick = CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequestClick
  end
  object EditMaxDistance: TEdit
    Left = 99
    Top = 2
    Width = 97
    Height = 21
    TabOrder = 51
    OnChange = EditMaxDistanceChange
  end
  object EditTransformationFrameList: TEdit
    Left = 340
    Top = 368
    Width = 260
    Height = 21
    ReadOnly = True
    TabOrder = 52
    OnChange = EditTransformationFrameListChange
  end
  object ButtonTransformationFrameList: TButton
    Left = 607
    Top = 369
    Width = 49
    Height = 17
    Caption = 'Edit'
    TabOrder = 53
    OnClick = ButtonTransformationFrameListClick
  end
  object EditScaleFrames: TEdit
    Left = 603
    Top = 496
    Width = 57
    Height = 21
    TabOrder = 54
    OnChange = EditScaleFramesChange
  end
  object MainMenuFrmEditActor: TMainMenu
    Left = 585
    Top = 9
    object MainMenuFrmEditActorFile: TMenuItem
      Caption = 'File'
      object MainMenuFrmEditActorOpen: TMenuItem
        Caption = 'Open'
        OnClick = MainMenuFrmEditActorOpenClick
      end
      object MainMenuFrmEditActorSaveAs: TMenuItem
        Caption = 'Save as...'
        OnClick = MainMenuFrmEditActorSaveAsClick
      end
    end
  end
  object OpenDialogFrmEditActor: TOpenDialog
    DefaultExt = 'actor'
    Filter = 'Plain text files (*.actor)|*.actor'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 617
    Top = 9
  end
  object SaveDialogFrmEditActor: TSaveDialog
    DefaultExt = 'actor'
    Filter = 'Plain text files (*.actor)|*.actor'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 674
    Top = 44
  end
  object OpenDialogTransformationFrameList: TOpenDialog
    DefaultExt = 'tlf'
    Filter = 'Transformation list files (*.tlf)|*.tlf'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 664
    Top = 360
  end
end
