object FormRestartProperties: TFormRestartProperties
  Left = 349
  Top = 179
  BorderStyle = bsToolWindow
  Caption = 'FormRestartProperties'
  ClientHeight = 569
  ClientWidth = 404
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 0
    Top = 35
    Width = 209
    Height = 9
    Shape = bsTopLine
  end
  object Bevel2: TBevel
    Left = 0
    Top = 149
    Width = 209
    Height = 9
    Shape = bsTopLine
  end
  object Bevel3: TBevel
    Left = 0
    Top = 196
    Width = 209
    Height = 9
    Shape = bsTopLine
  end
  object Bevel4: TBevel
    Left = 0
    Top = 308
    Width = 209
    Height = 9
    Shape = bsTopLine
  end
  object Bevel5: TBevel
    Left = 0
    Top = 364
    Width = 209
    Height = 9
    Shape = bsTopLine
  end
  object CheckBoxMainProperty: TCheckBox
    Left = 24
    Top = 14
    Width = 200
    Height = 17
    Caption = 'MainProperty'
    TabOrder = 1
  end
  object CheckBoxDebugProperty: TCheckBox
    Left = 24
    Top = 475
    Width = 200
    Height = 17
    Caption = 'DebugProperty'
    TabOrder = 2
  end
  object CheckBoxDesignProperty: TCheckBox
    Left = 24
    Top = 495
    Width = 200
    Height = 17
    Caption = 'DesignProperty'
    TabOrder = 3
  end
  object CheckBoxStringProperty: TCheckBox
    Left = 24
    Top = 455
    Width = 200
    Height = 17
    Caption = 'StringProperty'
    TabOrder = 4
  end
  object CheckBoxCollisionMaskProperty: TCheckBox
    Left = 24
    Top = 158
    Width = 200
    Height = 17
    Caption = 'CollisionMaskProperty'
    TabOrder = 5
  end
  object CheckBoxCollisionMeshProperty: TCheckBox
    Left = 24
    Top = 176
    Width = 200
    Height = 17
    Caption = 'CollisionMeshProperty'
    TabOrder = 6
  end
  object CheckBoxActorProperty: TCheckBox
    Left = 24
    Top = 66
    Width = 200
    Height = 17
    Caption = 'ActorProperty'
    TabOrder = 7
  end
  object CheckBoxMaterialProperty: TCheckBox
    Left = 24
    Top = 86
    Width = 200
    Height = 17
    Caption = 'MaterialProperty'
    TabOrder = 8
  end
  object CheckBoxStateMachineProperty: TCheckBox
    Left = 24
    Top = 46
    Width = 200
    Height = 17
    Caption = 'StateMachineProperty'
    TabOrder = 9
  end
  object CheckBoxMiniMapProperty: TCheckBox
    Left = 24
    Top = 536
    Width = 200
    Height = 17
    Caption = 'MiniMapProperty'
    TabOrder = 10
  end
  object CheckBoxInterfaceIconProperty: TCheckBox
    Left = 24
    Top = 515
    Width = 200
    Height = 17
    Caption = 'InterfaceIconProperty'
    TabOrder = 11
  end
  object CheckBoxMoveProperty: TCheckBox
    Left = 24
    Top = 204
    Width = 200
    Height = 17
    Caption = 'MoveProperty'
    TabOrder = 12
  end
  object CheckBoxRotateProperty: TCheckBox
    Left = 24
    Top = 224
    Width = 200
    Height = 17
    Caption = 'RotateProperty'
    TabOrder = 13
  end
  object CheckBoxSoundProperty: TCheckBox
    Left = 24
    Top = 394
    Width = 200
    Height = 17
    Caption = 'SoundProperty'
    TabOrder = 14
  end
  object CheckBoxPFXProperty: TCheckBox
    Left = 24
    Top = 414
    Width = 200
    Height = 17
    Caption = 'PFXProperty'
    TabOrder = 15
  end
  object CheckBoxFrameAnimationProperty: TCheckBox
    Left = 24
    Top = 106
    Width = 200
    Height = 17
    Caption = 'FrameAnimationProperty'
    TabOrder = 16
  end
  object CheckBoxScaleProperty: TCheckBox
    Left = 24
    Top = 244
    Width = 200
    Height = 17
    Caption = 'ScaleProperty'
    TabOrder = 17
  end
  object CheckBoxDirectionUpProperty: TCheckBox
    Left = 24
    Top = 264
    Width = 200
    Height = 17
    Caption = 'DirectionUpProperty'
    TabOrder = 18
  end
  object CheckBoxDispersitionProperty: TCheckBox
    Left = 24
    Top = 434
    Width = 200
    Height = 17
    Caption = 'DispersitionProperty'
    TabOrder = 19
  end
  object CheckBoxOffsetProperty: TCheckBox
    Left = 24
    Top = 284
    Width = 200
    Height = 17
    Caption = 'OffsetProperty'
    TabOrder = 20
  end
  object CheckBoxAutoChildrenProperty: TCheckBox
    Left = 24
    Top = 126
    Width = 200
    Height = 17
    Caption = 'AutoChildrenProperty'
    TabOrder = 21
  end
  object CheckBoxSelectionProperty: TCheckBox
    Left = 24
    Top = 339
    Width = 200
    Height = 17
    Caption = 'SelectionProperty'
    TabOrder = 22
  end
  object CheckBoxDecalProperty: TCheckBox
    Left = 24
    Top = 374
    Width = 200
    Height = 17
    Caption = 'DecalProperty'
    TabOrder = 23
  end
  object CheckBoxCmdsProperty: TCheckBox
    Left = 24
    Top = 319
    Width = 200
    Height = 17
    Caption = 'CmdsProperty'
    TabOrder = 0
  end
  object ButtonRestartSelected: TButton
    Left = 240
    Top = 536
    Width = 145
    Height = 25
    Caption = 'Restart Selected'
    TabOrder = 24
    OnClick = ButtonRestartSelectedClick
  end
  object ButtonSetRunProperties: TButton
    Left = 240
    Top = 504
    Width = 145
    Height = 25
    Caption = 'Set Run Properties'
    TabOrder = 25
    OnClick = ButtonSetRunPropertiesClick
  end
  object EditVariation: TEdit
    Left = 240
    Top = 8
    Width = 145
    Height = 21
    TabOrder = 26
  end
  object ButtonMaterialVariationIndex: TButton
    Left = 240
    Top = 32
    Width = 145
    Height = 25
    Caption = 'Set Material Variation Index'
    TabOrder = 27
    OnClick = ButtonMaterialVariationIndexClick
  end
  object ButtonActorVariationIndex: TButton
    Left = 240
    Top = 64
    Width = 145
    Height = 25
    Caption = 'Set Actor Variation Index'
    TabOrder = 28
    OnClick = ButtonActorVariationIndexClick
  end
end
