object CameraEditForm: TCameraEditForm
  Left = 438
  Top = 155
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsToolWindow
  Caption = 'Camera Edit'
  ClientHeight = 774
  ClientWidth = 483
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnMouseWheel = FormMouseWheel
  PixelsPerInch = 96
  TextHeight = 13
  object BevelCameraElastic: TBevel
    Left = 240
    Top = 0
    Width = 243
    Height = 742
    Align = alClient
  end
  object BevelButtonsPanel: TBevel
    Left = 0
    Top = 742
    Width = 483
    Height = 32
    Align = alBottom
  end
  object BevelCameraRestrict: TBevel
    Left = 0
    Top = 0
    Width = 240
    Height = 742
    Align = alLeft
  end
  object LabelRestrictLeftX: TLabel
    Left = 8
    Top = 56
    Width = 25
    Height = 13
    Caption = 'LeftX'
  end
  object LabelRestrictRightX: TLabel
    Left = 8
    Top = 79
    Width = 32
    Height = 13
    Caption = 'RightX'
  end
  object LabelRestrictTopY: TLabel
    Left = 8
    Top = 110
    Width = 26
    Height = 13
    Caption = 'TopY'
  end
  object LabelRestrictBottomY: TLabel
    Left = 8
    Top = 133
    Width = 40
    Height = 13
    Caption = 'BottomY'
  end
  object LabelRestrictTargetHeightMin: TLabel
    Left = 8
    Top = 187
    Width = 85
    Height = 13
    Caption = 'Target Height Min'
  end
  object LabelElasticMaxVelocity: TLabel
    Left = 250
    Top = 79
    Width = 67
    Height = 13
    Caption = 'Move Velocity'
  end
  object LabelElasticTargetOffset: TLabel
    Left = 250
    Top = 157
    Width = 92
    Height = 13
    Caption = 'Target Move Offset'
  end
  object LabelElasticCameraOffset: TLabel
    Left = 250
    Top = 180
    Width = 97
    Height = 13
    Caption = 'Camera Move Offset'
  end
  object LabelElasticAccelStep: TLabel
    Left = 250
    Top = 265
    Width = 84
    Height = 13
    Caption = 'Acceleration Step'
  end
  object LabelElasticDecelStep: TLabel
    Left = 250
    Top = 288
    Width = 85
    Height = 13
    Caption = 'Deceleration Step'
  end
  object LabelElasticInterpolationStep: TLabel
    Left = 250
    Top = 311
    Width = 83
    Height = 13
    Caption = 'Interpolation Step'
  end
  object LabelElasticTOffsStep: TLabel
    Left = 250
    Top = 342
    Width = 78
    Height = 13
    Caption = 'Target Offs Step'
  end
  object LabelElasticCOffsStep: TLabel
    Left = 250
    Top = 365
    Width = 83
    Height = 13
    Caption = 'Camera Offs Step'
  end
  object LabelElasticDistanceStep: TLabel
    Left = 250
    Top = 396
    Width = 67
    Height = 13
    Caption = 'Distance Step'
  end
  object LabelRestrictHint: TLabel
    Left = 36
    Top = 8
    Width = 171
    Height = 13
    Caption = '------ Restrict camera info ------'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelElasticHint: TLabel
    Left = 292
    Top = 8
    Width = 165
    Height = 13
    Caption = '------ Elastic camera info ------'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelRestrictSphereHeight: TLabel
    Left = 8
    Top = 220
    Width = 68
    Height = 13
    Caption = 'Sphere Height'
  end
  object LabelRestrictSphereHeightMin: TLabel
    Left = 8
    Top = 243
    Width = 88
    Height = 13
    Caption = 'Sphere Height Min'
  end
  object LabelRestrictSphereLengthMin: TLabel
    Left = 8
    Top = 299
    Width = 90
    Height = 13
    Caption = 'Sphere Length Min'
  end
  object LabelRestrictSphereLength: TLabel
    Left = 8
    Top = 276
    Width = 70
    Height = 13
    Caption = 'Sphere Length'
  end
  object LabelLabelRestrictTargetHeight: TLabel
    Left = 8
    Top = 164
    Width = 65
    Height = 13
    Caption = 'Target Height'
  end
  object LabelElasticInterval: TLabel
    Left = 250
    Top = 211
    Width = 57
    Height = 13
    Caption = 'Interval time'
  end
  object LabelElasticRotationStep: TLabel
    Left = 250
    Top = 419
    Width = 65
    Height = 13
    Caption = 'Rotation Step'
  end
  object LabelElasticMoveStep: TLabel
    Left = 250
    Top = 242
    Width = 52
    Height = 13
    Caption = 'Move Step'
  end
  object LabelElasticRotationVelocity: TLabel
    Left = 250
    Top = 125
    Width = 80
    Height = 13
    Caption = 'Rotation Velocity'
  end
  object LabelElasticHeightVelocityFactor: TLabel
    Left = 250
    Top = 102
    Width = 98
    Height = 13
    Caption = 'Height Velocity Factr'
  end
  object Bevel1: TBevel
    Left = 8
    Top = 328
    Width = 225
    Height = 90
    Shape = bsTopLine
  end
  object LabelRestrictDistance: TLabel
    Left = 8
    Top = 371
    Width = 95
    Height = 13
    Caption = 'Distance To Groups'
  end
  object LabelFreeRotation: TLabel
    Left = 308
    Top = 448
    Width = 154
    Height = 13
    Caption = '------ Free rotation info ------'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelMinHeightMinAngle: TLabel
    Left = 250
    Top = 508
    Width = 101
    Height = 13
    Caption = 'Min Height Min Angle'
  end
  object LabelMinHeightMaxAngle: TLabel
    Left = 250
    Top = 532
    Width = 104
    Height = 13
    Caption = 'Min Height Max Angle'
  end
  object LabelMaxHeightMinAngle: TLabel
    Left = 250
    Top = 556
    Width = 104
    Height = 13
    Caption = 'Max Height Min Angle'
  end
  object LabelMaxHeightMaxAngle: TLabel
    Left = 250
    Top = 580
    Width = 107
    Height = 13
    Caption = 'Max Height Max Angle'
  end
  object LabelMinDistToTargetObject: TLabel
    Left = 250
    Top = 628
    Width = 88
    Height = 13
    Caption = 'Min Dist To Target'
  end
  object LabelMaxDistToTargetObject: TLabel
    Left = 250
    Top = 652
    Width = 91
    Height = 13
    Caption = 'Max Dist To Target'
  end
  object LabelMinFocalLength: TLabel
    Left = 8
    Top = 395
    Width = 82
    Height = 13
    Caption = 'Min Focal Length'
  end
  object LabelMaxFocalLength: TLabel
    Left = 8
    Top = 419
    Width = 85
    Height = 13
    Caption = 'Max Focal Length'
  end
  object LabelFocalLengthPower: TLabel
    Left = 8
    Top = 443
    Width = 95
    Height = 13
    Caption = 'Focal Length Power'
  end
  object LabelAngleLerpPower: TLabel
    Left = 250
    Top = 604
    Width = 84
    Height = 13
    Caption = 'Angle Lerp Power'
  end
  object LabelMaxHeightLerpFactor: TLabel
    Left = 250
    Top = 676
    Width = 88
    Height = 13
    Caption = 'Height Lerp Factor'
  end
  object LabelPowerDOF: TLabel
    Left = 8
    Top = 481
    Width = 52
    Height = 13
    Caption = 'PowerDOF'
  end
  object LabelMinLengthDOF: TLabel
    Left = 8
    Top = 505
    Width = 72
    Height = 13
    Caption = 'MinLengthDOF'
  end
  object LabelMaxLengthDOF: TLabel
    Left = 8
    Top = 529
    Width = 75
    Height = 13
    Caption = 'MaxLengthDOF'
  end
  object LabelMinNearDOF: TLabel
    Left = 8
    Top = 553
    Width = 62
    Height = 13
    Caption = 'MinNearDOF'
  end
  object LabelMaxNearDOF: TLabel
    Left = 8
    Top = 577
    Width = 65
    Height = 13
    Caption = 'MaxNearDOF'
  end
  object LabelMinFarDOF: TLabel
    Left = 8
    Top = 601
    Width = 54
    Height = 13
    Caption = 'MinFarDOF'
  end
  object LabelMaxFarDOF: TLabel
    Left = 8
    Top = 625
    Width = 57
    Height = 13
    Caption = 'MaxFarDOF'
  end
  object ButtonOK: TButton
    Left = 391
    Top = 711
    Width = 75
    Height = 21
    Caption = 'Apply'
    TabOrder = 0
    OnClick = ButtonOKClick
  end
  object EditRestrictLeftX: TEdit
    Tag = 200
    Left = 109
    Top = 52
    Width = 121
    Height = 21
    TabOrder = 1
    Text = 'EditRestrictLeftX'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditRestrictRightX: TEdit
    Tag = 200
    Left = 109
    Top = 75
    Width = 121
    Height = 21
    TabOrder = 2
    Text = 'EditRestrictRightX'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditRestrictTopY: TEdit
    Tag = 200
    Left = 109
    Top = 106
    Width = 121
    Height = 21
    TabOrder = 3
    Text = 'EditRestrictTopY'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditRestrictBottomY: TEdit
    Tag = 200
    Left = 109
    Top = 129
    Width = 121
    Height = 21
    TabOrder = 4
    Text = 'EditRestrictBottomY'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditRestrictTargetHeightMin: TEdit
    Tag = 200
    Left = 109
    Top = 183
    Width = 121
    Height = 21
    TabOrder = 5
    Text = 'EditRestrictTargetHeightMin'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditElasticMoveVelocity: TEdit
    Tag = 200
    Left = 351
    Top = 75
    Width = 121
    Height = 21
    TabOrder = 6
    Text = 'EditElasticMoveVelocity'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditElasticTargetOffset: TEdit
    Tag = 200
    Left = 351
    Top = 153
    Width = 121
    Height = 21
    TabOrder = 7
    Text = 'EditElasticTargetOffset'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditElasticCameraOffset: TEdit
    Tag = 200
    Left = 351
    Top = 176
    Width = 121
    Height = 21
    TabOrder = 8
    Text = 'EditElasticCameraOffset'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditElasticAccelStep: TEdit
    Tag = 200
    Left = 351
    Top = 261
    Width = 121
    Height = 21
    TabOrder = 9
    Text = 'EditElasticAccelStep'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditElasticDecelStep: TEdit
    Tag = 200
    Left = 351
    Top = 284
    Width = 121
    Height = 21
    TabOrder = 10
    Text = 'EditElasticDecelStep'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditElasticInterpolationStep: TEdit
    Tag = 200
    Left = 351
    Top = 307
    Width = 121
    Height = 21
    TabOrder = 11
    Text = 'EditElasticInterpolationStep'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditElasticTOffsStep: TEdit
    Tag = 200
    Left = 351
    Top = 338
    Width = 121
    Height = 21
    TabOrder = 12
    Text = 'EditElasticTOffsStep'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditElasticCOffsStep: TEdit
    Tag = 200
    Left = 351
    Top = 361
    Width = 121
    Height = 21
    TabOrder = 13
    Text = 'EditElasticCOffsStep'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditElasticDistanceStep: TEdit
    Tag = 200
    Left = 351
    Top = 392
    Width = 121
    Height = 21
    TabOrder = 14
    Text = 'EditElasticDistanceStep'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object ButtonRefresh: TButton
    Left = 11
    Top = 711
    Width = 75
    Height = 21
    Caption = 'Refresh'
    TabOrder = 15
    OnClick = ButtonRefreshClick
  end
  object EditRestrictSphereHeight: TEdit
    Tag = 200
    Left = 109
    Top = 216
    Width = 121
    Height = 21
    TabOrder = 16
    Text = 'EditRestrictSphereHeight'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditRestrictSphereHeightMin: TEdit
    Tag = 200
    Left = 109
    Top = 239
    Width = 121
    Height = 21
    TabOrder = 17
    Text = 'EditRestrictSphereHeightMin'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditRestrictSphereLengthMin: TEdit
    Tag = 200
    Left = 109
    Top = 295
    Width = 121
    Height = 21
    TabOrder = 18
    Text = 'EditRestrictSphereLengthMin'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditRestrictSphereLength: TEdit
    Tag = 200
    Left = 109
    Top = 272
    Width = 121
    Height = 21
    TabOrder = 19
    Text = 'EditRestrictSphereLength'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object CheckBoxElasticEnableTargetRaycast: TCheckBox
    Left = 248
    Top = 54
    Width = 140
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Enable Target Raycast'
    TabOrder = 20
  end
  object CheckBoxElasticEnableCameraRaycast: TCheckBox
    Left = 248
    Top = 33
    Width = 140
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Enable Camera Raycast'
    TabOrder = 21
  end
  object CheckBoxElasticEnableCameraRestrict: TCheckBox
    Left = 6
    Top = 33
    Width = 116
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Restrict Enable '
    TabOrder = 22
  end
  object EditRestrictTargetHeight: TEdit
    Tag = 200
    Left = 109
    Top = 160
    Width = 121
    Height = 21
    TabOrder = 23
    Text = 'EditRestrictTargetHeight'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditElasticIntervalTime: TEdit
    Tag = 100
    Left = 351
    Top = 207
    Width = 121
    Height = 21
    TabOrder = 24
    Text = 'EditElasticIntervalTime'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditIntegerKeyPress
  end
  object EditElasticRotationStep: TEdit
    Tag = 200
    Left = 351
    Top = 415
    Width = 121
    Height = 21
    TabOrder = 25
    Text = 'EditElasticRotationStep'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditElasticMoveStep: TEdit
    Tag = 200
    Left = 351
    Top = 238
    Width = 121
    Height = 21
    TabOrder = 26
    Text = 'EditElasticMoveStep'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object ButtonSaveToFile: TButton
    Left = 163
    Top = 711
    Width = 75
    Height = 17
    Caption = 'SaveToFile'
    TabOrder = 27
    OnClick = ButtonSaveToFileClick
  end
  object ButtonLoadFromFile: TButton
    Left = 243
    Top = 712
    Width = 75
    Height = 16
    Caption = 'LoadFromFile'
    TabOrder = 28
    OnClick = ButtonLoadFromFileClick
  end
  object EditElasticRotationVelocity: TEdit
    Tag = 200
    Left = 351
    Top = 121
    Width = 121
    Height = 21
    TabOrder = 29
    Text = 'EditElasticMoveVelocity'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditElasticHeightVelocityFactor: TEdit
    Tag = 200
    Left = 351
    Top = 98
    Width = 121
    Height = 21
    TabOrder = 30
    Text = 'EditElasticHeightVelocityFactor'
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object CheckBoxBounded: TCheckBox
    Left = 8
    Top = 344
    Width = 116
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Bounded'
    TabOrder = 31
  end
  object EditDistToGroups: TEdit
    Left = 109
    Top = 368
    Width = 121
    Height = 21
    TabOrder = 32
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object CheckBoxElasticEnableFreeRotation: TCheckBox
    Left = 250
    Top = 472
    Width = 115
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Free Rotation'
    TabOrder = 33
  end
  object EditMinHeightMinAngle: TEdit
    Left = 360
    Top = 504
    Width = 113
    Height = 21
    TabOrder = 34
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMinHeightMaxAngle: TEdit
    Left = 360
    Top = 528
    Width = 113
    Height = 21
    TabOrder = 35
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMaxHeightMinAngle: TEdit
    Left = 360
    Top = 552
    Width = 113
    Height = 21
    TabOrder = 36
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMaxHeightMaxAngle: TEdit
    Left = 360
    Top = 576
    Width = 113
    Height = 21
    TabOrder = 37
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMinDistToTargetObject: TEdit
    Left = 360
    Top = 624
    Width = 113
    Height = 21
    TabOrder = 38
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMaxDistToTargetObject: TEdit
    Left = 360
    Top = 648
    Width = 113
    Height = 21
    TabOrder = 39
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMinFocalLength: TEdit
    Left = 109
    Top = 392
    Width = 121
    Height = 21
    TabOrder = 40
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMaxFocalLength: TEdit
    Left = 109
    Top = 416
    Width = 121
    Height = 21
    TabOrder = 41
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditFocalLengthPower: TEdit
    Left = 109
    Top = 440
    Width = 121
    Height = 21
    TabOrder = 42
  end
  object EditAngleLerpPower: TEdit
    Left = 360
    Top = 600
    Width = 113
    Height = 21
    TabOrder = 43
  end
  object EditMaxHeightLerpFactor: TEdit
    Left = 360
    Top = 672
    Width = 113
    Height = 21
    TabOrder = 44
  end
  object EditPowerDOF: TEdit
    Left = 109
    Top = 473
    Width = 121
    Height = 21
    TabOrder = 45
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMinLengthDOF: TEdit
    Left = 109
    Top = 497
    Width = 121
    Height = 21
    TabOrder = 46
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMaxLengthDOF: TEdit
    Left = 109
    Top = 521
    Width = 121
    Height = 21
    TabOrder = 47
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMinNearDOF: TEdit
    Left = 109
    Top = 545
    Width = 121
    Height = 21
    TabOrder = 48
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMaxNearDOF: TEdit
    Left = 109
    Top = 569
    Width = 121
    Height = 21
    TabOrder = 49
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMinFarDOF: TEdit
    Left = 109
    Top = 593
    Width = 121
    Height = 21
    TabOrder = 50
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMaxFarDOF: TEdit
    Left = 109
    Top = 617
    Width = 121
    Height = 21
    TabOrder = 51
    OnChange = EditRestrictLeftXChange
    OnKeyPress = EditFloatKeyPress
  end
  object OpenDialog: TOpenDialog
    DefaultExt = '*.cfg'
    Filter = 'All file|*.*|Configuration files|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 8
    Top = 696
  end
  object SaveDialog: TSaveDialog
    DefaultExt = '*.cfg'
    Filter = 'All file|*.*|Configuration files|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 40
    Top = 696
  end
end
