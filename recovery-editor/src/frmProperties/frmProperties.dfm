object FormProperties: TFormProperties
  Left = 494
  Top = 135
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsToolWindow
  Caption = 'FormObjectProperties'
  ClientHeight = 663
  ClientWidth = 743
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = ObjectPropertyMainMenu
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 0
    Top = 120
    Width = 32
    Height = 13
    Caption = 'Label1'
  end
  object Properites: TPageControl
    Left = 0
    Top = 0
    Width = 743
    Height = 663
    ActivePage = MainProperty
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    MultiLine = True
    ParentFont = False
    RaggedRight = True
    Style = tsFlatButtons
    TabHeight = 16
    TabOrder = 0
    TabWidth = 140
    OnChange = ProperitesChange
    object MainProperty: TTabSheet
      Caption = 'Main Property'
      object LabelMainPropertyCustomName: TLabel
        Left = 0
        Top = 48
        Width = 66
        Height = 13
        Caption = 'Custom Name'
      end
      object LabelMainPropertyRaceName: TLabel
        Left = 0
        Top = 96
        Width = 57
        Height = 13
        Caption = 'Race Name'
      end
      object LabelMainPropertyPlayerID: TLabel
        Left = 0
        Top = 144
        Width = 43
        Height = 13
        Caption = 'Player ID'
      end
      object LabelMainPropertyPriority: TLabel
        Left = 0
        Top = 120
        Width = 31
        Height = 13
        Caption = 'Priority'
      end
      object LabelMainPropertyBaseName: TLabel
        Left = 0
        Top = 72
        Width = 55
        Height = 13
        Caption = 'Base Name'
      end
      object LabelMainPropertyPlayerName: TLabel
        Left = 0
        Top = 165
        Width = 60
        Height = 13
        Caption = 'Player Name'
      end
      object CheckBoxMainPropertyEnabled: TCheckBox
        Left = 0
        Top = 8
        Width = 108
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxMainPropertyEnabledClick
      end
      object CheckBoxMainPropertyStatic: TCheckBox
        Left = 1
        Top = 24
        Width = 107
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxMainPropertyStaticClick
      end
      object EditMainPropertyCustomName: TEdit
        Left = 96
        Top = 40
        Width = 185
        Height = 21
        TabOrder = 2
        OnChange = EditMainPropertyCustomNameChange
      end
      object EditMainPropertyRaceName: TEdit
        Left = 96
        Top = 88
        Width = 121
        Height = 21
        TabOrder = 3
        OnChange = EditMainPropertyRaceNameChange
      end
      object EditMainPropertyPlayerID: TEdit
        Left = 96
        Top = 136
        Width = 121
        Height = 21
        TabOrder = 4
        OnChange = EditMainPropertyPlayerIDChange
      end
      object EditMainPropertyPriority: TEdit
        Left = 96
        Top = 112
        Width = 121
        Height = 21
        TabOrder = 5
        OnChange = EditMainPropertyPriorityChange
      end
      object EditMainPropertyBaseName: TEdit
        Left = 96
        Top = 64
        Width = 185
        Height = 21
        TabOrder = 6
        OnChange = EditMainPropertyBaseNameChange
      end
      object EditMainPropertyPlayerName: TEdit
        Left = 96
        Top = 160
        Width = 121
        Height = 21
        TabOrder = 7
        OnChange = EditMainPropertyPlayerNameChange
      end
      object CheckBoxMainPropertyPlayableObject: TCheckBox
        Left = -2
        Top = 183
        Width = 111
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Playable Object'
        TabOrder = 8
        OnClick = CheckBoxMainPropertyPlayableObjectClick
      end
      object CheckBoxMainPropertyTargetObject: TCheckBox
        Left = -2
        Top = 199
        Width = 111
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Target Object'
        TabOrder = 9
        OnClick = CheckBoxMainPropertyTargetObjectClick
      end
    end
    object DebugProperty: TTabSheet
      Caption = 'Debug Property'
      ImageIndex = 1
      object CheckBoxDebugPropertyEnabled: TCheckBox
        Left = 0
        Top = 8
        Width = 161
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxDebugPropertyEnabledClick
      end
      object CheckBoxDebugPropertyStatic: TCheckBox
        Left = 0
        Top = 24
        Width = 161
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxDebugPropertyStaticClick
      end
      object CheckBoxDebugPropertyDebugShowAxes: TCheckBox
        Left = 0
        Top = 40
        Width = 161
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Debug Show Axes'
        TabOrder = 2
        OnClick = CheckBoxDebugPropertyDebugShowAxesClick
      end
      object CheckBoxDebugPropertyDebugShowBoundingBox: TCheckBox
        Left = 0
        Top = 56
        Width = 161
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Debug Show Bounding Box'
        TabOrder = 3
        OnClick = CheckBoxDebugPropertyDebugShowBoundingBoxClick
      end
    end
    object DesignProperty: TTabSheet
      Caption = 'Design Property'
      ImageIndex = 2
      object LabelDesignPropertyDesignPriority: TLabel
        Left = 0
        Top = 56
        Width = 67
        Height = 13
        Caption = 'Design Priority'
      end
      object CheckBoxDesignPropertyEnabled: TCheckBox
        Left = 0
        Top = 0
        Width = 137
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxDesignPropertyEnabledClick
      end
      object CheckBoxDesignPropertyStatic: TCheckBox
        Left = 0
        Top = 16
        Width = 137
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxDesignPropertyStaticClick
      end
      object CheckBoxDesignPropertyVisibleAtDesignTime: TCheckBox
        Left = 0
        Top = 32
        Width = 137
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Visible At Design Time'
        TabOrder = 2
        OnClick = CheckBoxDesignPropertyVisibleAtDesignTimeClick
      end
      object EditDesignPropertyDesignPriority: TEdit
        Left = 120
        Top = 48
        Width = 121
        Height = 21
        TabOrder = 3
        OnChange = EditDesignPropertyDesignPriorityChange
      end
    end
    object StringProperty: TTabSheet
      Caption = 'String Property'
      ImageIndex = 3
      object LabelStringPropertyDescription: TLabel
        Left = 0
        Top = 80
        Width = 53
        Height = 13
        Caption = 'Description'
      end
      object LabelStringPropertyClassification: TLabel
        Left = 0
        Top = 167
        Width = 61
        Height = 13
        Caption = 'Classification'
      end
      object LabelStringPropertyCategorieName: TLabel
        Left = 0
        Top = 46
        Width = 76
        Height = 13
        Caption = 'Categorie Name'
      end
      object LabelStringPropertyStringTag: TLabel
        Left = 490
        Top = 46
        Width = 49
        Height = 13
        Caption = 'String Tag'
      end
      object CheckBoxStringPropertyEnabled: TCheckBox
        Left = 0
        Top = 0
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxStringPropertyEnabledClick
      end
      object CheckBoxStringPropertyStatic: TCheckBox
        Left = 0
        Top = 16
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxStringPropertyStaticClick
      end
      object MemoStringPropertyDescription: TMemo
        Left = 83
        Top = 80
        Width = 640
        Height = 73
        TabOrder = 2
        OnChange = MemoStringPropertyDescriptionChange
      end
      object ListBoxStringPropertyClassification: TListBox
        Left = 83
        Top = 167
        Width = 640
        Height = 354
        ItemHeight = 13
        TabOrder = 3
      end
      object ButtonStringPropertyClassificationAdd: TButton
        Left = 3
        Top = 191
        Width = 65
        Height = 17
        Caption = 'Add'
        TabOrder = 4
        OnClick = ButtonStringPropertyClassificationAddClick
      end
      object ButtonStringPropertyClassificationRemove: TButton
        Left = 3
        Top = 215
        Width = 65
        Height = 17
        Caption = 'Remove'
        TabOrder = 5
        OnClick = ButtonStringPropertyClassificationRemoveClick
      end
      object EditStringPropertyCategorieName: TEdit
        Left = 83
        Top = 42
        Width = 398
        Height = 21
        TabOrder = 6
        OnChange = EditStringPropertyCategorieNameChange
      end
      object ButtonStringPropertyClassificationEdit: TButton
        Left = 3
        Top = 239
        Width = 65
        Height = 17
        Caption = 'Edit'
        TabOrder = 7
        OnClick = ButtonStringPropertyClassificationEditClick
      end
      object EditStringPropertyStringTag: TEdit
        Left = 549
        Top = 42
        Width = 174
        Height = 21
        TabOrder = 8
        OnChange = EditStringPropertyStringTagChange
      end
    end
    object CollisionMaskProperty: TTabSheet
      Caption = 'CollisionMask Property'
      ImageIndex = 4
      object LabelCollisionMaskPropertyCollisionPriority: TLabel
        Left = 3
        Top = 39
        Width = 31
        Height = 13
        Caption = 'Priority'
      end
      object LabelCollisionMaskScaleFactor: TLabel
        Left = 2
        Top = 87
        Width = 60
        Height = 13
        Caption = 'Scale Factor'
      end
      object LabelCollisionMaskMask: TLabel
        Left = 2
        Top = 138
        Width = 26
        Height = 13
        Caption = 'Mask'
      end
      object LabelCollisionMaskTestTypeOption: TLabel
        Left = 0
        Top = 330
        Width = 82
        Height = 13
        Caption = 'Test Type Option'
      end
      object LabelCollisionMaskTestPriorityOption: TLabel
        Left = 0
        Top = 354
        Width = 89
        Height = 13
        Caption = 'Test Priority Option'
      end
      object LabelCollisionMaskTestClassificationUnitOption: TLabel
        Left = 0
        Top = 378
        Width = 141
        Height = 13
        Caption = 'Test Classification Unit Option'
      end
      object LabelCollisionMaskTestClassificationUnitList: TLabel
        Left = 0
        Top = 410
        Width = 126
        Height = 13
        Caption = 'Test Classification Unit List'
      end
      object LabelCollisionMaskTestBaseNameUnitOption: TLabel
        Left = 0
        Top = 466
        Width = 135
        Height = 13
        Caption = 'Test Base Name Unit Option'
      end
      object LabelCollisionMaskTestBaseNameUnitList: TLabel
        Left = 0
        Top = 498
        Width = 120
        Height = 13
        Caption = 'Test Base Name Unit List'
      end
      object LabelCollisionMaskRotate: TLabel
        Left = 2
        Top = 61
        Width = 32
        Height = 13
        Caption = 'Rotate'
      end
      object CheckBoxCollisionMaskPropertyEnabled: TCheckBox
        Left = 0
        Top = 0
        Width = 113
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxCollisionMaskPropertyEnabledClick
      end
      object CheckBoxCollisionMaskPropertyStatic: TCheckBox
        Left = 0
        Top = 16
        Width = 113
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxCollisionMaskPropertyStaticClick
      end
      object EditCollisionMaskPriority: TEdit
        Left = 96
        Top = 32
        Width = 97
        Height = 21
        TabOrder = 2
        OnChange = EditCollisionMaskPriorityChange
      end
      object EditCollisionMaskScaleFactor: TEdit
        Left = 96
        Top = 82
        Width = 97
        Height = 21
        TabOrder = 3
        OnChange = EditCollisionMaskScaleFactorChange
      end
      object ButtonCollisionMaskMask: TButton
        Left = 96
        Top = 130
        Width = 97
        Height = 25
        Caption = 'Edit Mask'
        TabOrder = 4
        OnClick = ButtonCollisionMaskMaskClick
      end
      object CheckBoxCollisionMaskTransformMaskOptionsTmoScale: TCheckBox
        Left = 0
        Top = 154
        Width = 233
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Transform Mask Options tmoScale'
        TabOrder = 5
        OnClick = CheckBoxCollisionMaskTransformMaskOptionsTmoScaleClick
      end
      object CheckBoxCollisionMaskTransformMaskOptionstmoRotate: TCheckBox
        Left = 0
        Top = 170
        Width = 233
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Transform Mask Options tmoRotate'
        TabOrder = 6
        OnClick = CheckBoxCollisionMaskTransformMaskOptionstmoRotateClick
      end
      object CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScale: TCheckBox
        Left = 0
        Top = 186
        Width = 233
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Transform ChildrenMaskOptions tmoScale'
        TabOrder = 7
        OnClick = CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScaleClick
      end
      object CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotate: TCheckBox
        Left = 0
        Top = 202
        Width = 233
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Transform Children Mask Options tmoRotate'
        TabOrder = 8
        OnClick = CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotateClick
      end
      object CheckBoxCollisionMaskLayerOptionsCloTerrain: TCheckBox
        Left = 0
        Top = 218
        Width = 233
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Layer Options cloTerrain'
        TabOrder = 9
        OnClick = CheckBoxCollisionMaskLayerOptionsCloTerrainClick
      end
      object CheckBoxCollisionMaskLayerOptionsCloWater: TCheckBox
        Left = 0
        Top = 234
        Width = 233
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Layer Options cloWater'
        TabOrder = 10
        OnClick = CheckBoxCollisionMaskLayerOptionsCloWaterClick
      end
      object CheckBoxCollisionMaskLayerOptionsCloSky: TCheckBox
        Left = 0
        Top = 250
        Width = 233
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Layer Options cloSky'
        TabOrder = 11
        OnClick = CheckBoxCollisionMaskLayerOptionsCloSkyClick
      end
      object CheckBoxCollisionMaskOptionsCoTest: TCheckBox
        Left = 0
        Top = 266
        Width = 233
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Options coTest'
        TabOrder = 12
        OnClick = CheckBoxCollisionMaskOptionsCoTestClick
      end
      object CheckBoxCollisionMaskOptionsCoWrite: TCheckBox
        Left = 0
        Top = 282
        Width = 233
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Options coWrite'
        TabOrder = 13
        OnClick = CheckBoxCollisionMaskOptionsCoWriteClick
      end
      object CheckBoxCollisionMaskChildrenOptionsCoTest: TCheckBox
        Left = 0
        Top = 298
        Width = 233
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Children Options coTest'
        TabOrder = 14
        OnClick = CheckBoxCollisionMaskChildrenOptionsCoTestClick
      end
      object CheckBoxCollisionMaskChildrenOptionsCoWrite: TCheckBox
        Left = 0
        Top = 314
        Width = 233
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Children Options coWrite'
        TabOrder = 15
        OnClick = CheckBoxCollisionMaskChildrenOptionsCoWriteClick
      end
      object ComboBoxCollisionMaskTestTypeOption: TComboBox
        Left = 208
        Top = 330
        Width = 145
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 0
        TabOrder = 16
        Text = 'cttoNone'
        OnChange = ComboBoxCollisionMaskTestTypeOptionChange
        Items.Strings = (
          'cttoNone'
          'cttoPriority'
          'cttoClassificationUnit'
          'cttoBaseNameUnit')
      end
      object ComboBoxCollisionMaskTestPriorityOption: TComboBox
        Left = 208
        Top = 354
        Width = 145
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 0
        TabOrder = 17
        Text = 'ctpoNever'
        OnChange = ComboBoxCollisionMaskTestPriorityOptionChange
        Items.Strings = (
          'ctpoNever'
          'ctpoAlways'
          'ctpoLess'
          'ctpoLequal'
          'ctpoEqual'
          'ctpoGequal'
          'ctpoGreater'
          'ctpoNotEqual')
      end
      object ComboBoxCollisionMaskTestClassificationUnitOption: TComboBox
        Left = 208
        Top = 378
        Width = 145
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 0
        TabOrder = 18
        Text = 'ctuoAlways'
        OnChange = ComboBoxCollisionMaskTestClassificationUnitOptionChange
        Items.Strings = (
          'ctuoAlways'
          'ctuoNever'
          'ctuoAlwaysWithList'
          'ctuoNeverWithList')
      end
      object ListBoxCollisionMaskTestClassificationUnitList: TListBox
        Left = 208
        Top = 402
        Width = 225
        Height = 57
        ItemHeight = 13
        TabOrder = 19
        OnClick = ListBoxCollisionMaskTestClassificationUnitListClick
      end
      object ButtonCollisionMaskTestClassificationUnitListAdd: TButton
        Left = 440
        Top = 410
        Width = 57
        Height = 17
        Caption = 'Add'
        TabOrder = 20
        OnClick = ButtonCollisionMaskTestClassificationUnitListAddClick
      end
      object ButtonCollisionMaskTestClassificationUnitListRemove: TButton
        Left = 440
        Top = 434
        Width = 57
        Height = 17
        Caption = 'Remove'
        TabOrder = 21
        OnClick = ButtonCollisionMaskTestClassificationUnitListRemoveClick
      end
      object ComboBoxCollisionMaskTestBaseNameUnitOption: TComboBox
        Left = 208
        Top = 466
        Width = 145
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 0
        TabOrder = 22
        Text = 'ctuoAlways'
        OnChange = ComboBoxCollisionMaskTestBaseNameUnitOptionChange
        Items.Strings = (
          'ctuoAlways'
          'ctuoNever'
          'ctuoAlwaysWithList'
          'ctuoNeverWithList')
      end
      object ListBoxCollisionMaskTestBaseNameUnitList: TListBox
        Left = 208
        Top = 490
        Width = 225
        Height = 65
        ItemHeight = 13
        TabOrder = 23
        OnClick = ListBoxCollisionMaskTestBaseNameUnitListClick
      end
      object ButtonCollisionMaskTestBaseNameUnitListAdd: TButton
        Left = 440
        Top = 498
        Width = 59
        Height = 17
        Caption = 'Add'
        TabOrder = 24
        OnClick = ButtonCollisionMaskTestBaseNameUnitListAddClick
      end
      object ButtonCollisionMaskTestBaseNameUnitListRemove: TButton
        Left = 440
        Top = 522
        Width = 59
        Height = 17
        Caption = 'Remove'
        TabOrder = 25
        OnClick = ButtonCollisionMaskTestBaseNameUnitListRemoveClick
      end
      object EditCollisionMaskRotate: TEdit
        Left = 96
        Top = 56
        Width = 97
        Height = 21
        TabOrder = 26
        OnChange = EditCollisionMaskRotateChange
      end
      object CheckBoxCollisionMaskReflect: TCheckBox
        Left = 0
        Top = 105
        Width = 113
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Reflect Mask'
        TabOrder = 27
        OnClick = CheckBoxCollisionMaskReflectClick
      end
    end
    object ActorProperty: TTabSheet
      Caption = 'Actor Property'
      ImageIndex = 5
      object LabelDefaultMeshName: TLabel
        Left = 0
        Top = 104
        Width = 94
        Height = 13
        Caption = 'Default Mesh Name'
      end
      object LabelUseableMeshes: TLabel
        Left = 0
        Top = 152
        Width = 79
        Height = 13
        Caption = 'Useable Meshes'
      end
      object LabelLODActorName: TLabel
        Left = 0
        Top = 56
        Width = 75
        Height = 13
        Caption = 'LODActorName'
      end
      object CheckBoxActorPropertyEnabled: TCheckBox
        Left = 0
        Top = 8
        Width = 153
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxActorPropertyEnabledClick
      end
      object CheckBoxActorPropertyStatic: TCheckBox
        Left = 0
        Top = 24
        Width = 153
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxActorPropertyStaticClick
      end
      object CheckBoxActorPropertyRandomMeshName: TCheckBox
        Left = 0
        Top = 80
        Width = 153
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Random Mesh Name'
        TabOrder = 2
        OnClick = CheckBoxActorPropertyRandomMeshNameClick
      end
      object EditDefaultMeshName: TEdit
        Left = 144
        Top = 104
        Width = 185
        Height = 21
        TabOrder = 3
        OnChange = EditDefaultMeshNameChange
      end
      object CheckListBoxActorPropertyUseableMeshes: TCheckListBox
        Left = 144
        Top = 136
        Width = 121
        Height = 73
        ItemHeight = 13
        TabOrder = 4
        OnClick = CheckListBoxActorPropertyUseableMeshesClick
      end
      object ButtonActorPropertyAddMesh: TButton
        Left = 271
        Top = 138
        Width = 57
        Height = 17
        Caption = 'Add'
        TabOrder = 5
        OnClick = ButtonActorPropertyAddMeshClick
      end
      object ButtonActorPropertyRemoveMesh: TButton
        Left = 271
        Top = 162
        Width = 57
        Height = 17
        Caption = 'Remove'
        TabOrder = 6
        OnClick = ButtonActorPropertyRemoveMeshClick
      end
      object EditLODActorName: TEdit
        Left = 144
        Top = 48
        Width = 185
        Height = 21
        TabOrder = 7
        OnChange = EditLODActorNameChange
      end
      object CheckBoxActorPropertyUseParentTLFToPosition: TCheckBox
        Left = 0
        Top = 224
        Width = 153
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Apply Parent TLF to position'
        TabOrder = 8
        OnClick = CheckBoxActorPropertyUseParentTLFToPositionClick
      end
    end
    object MaterialProperty: TTabSheet
      Caption = 'Material Property'
      ImageIndex = 6
      object LabelMeshMaterials: TLabel
        Left = 2
        Top = 48
        Width = 37
        Height = 13
        Caption = 'Meshes'
      end
      object LabelUseableMaterials: TLabel
        Left = 201
        Top = 60
        Width = 84
        Height = 13
        Caption = 'Useable Materials'
      end
      object LabelDefaultMaterialName: TLabel
        Left = 202
        Top = 13
        Width = 105
        Height = 13
        Caption = 'Default Material Name'
      end
      object LabelUseableSummerMaterials: TLabel
        Left = 202
        Top = 191
        Width = 125
        Height = 13
        Caption = 'Useable Summer Materials'
      end
      object LabelUseableWinterMaterials: TLabel
        Left = 202
        Top = 287
        Width = 118
        Height = 13
        Caption = 'Useable Winter Materials'
      end
      object LabelUseableAutumnMaterials: TLabel
        Left = 434
        Top = 191
        Width = 123
        Height = 13
        Caption = 'Useable Autumn Materials'
      end
      object LabelUseableSpringMaterials: TLabel
        Left = 434
        Top = 287
        Width = 117
        Height = 13
        Caption = 'Useable Spring Materials'
      end
      object CheckBoxMaterialPropertyEnabled: TCheckBox
        Left = 0
        Top = 8
        Width = 177
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxMaterialPropertyEnabledClick
      end
      object CheckBoxMaterialPropertyStatic: TCheckBox
        Left = 0
        Top = 24
        Width = 177
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxMaterialPropertyStaticClick
      end
      object ListBoxMeshMaterials: TListBox
        Left = 58
        Top = 46
        Width = 121
        Height = 67
        ItemHeight = 13
        TabOrder = 2
        OnClick = ListBoxMeshMaterialsClick
      end
      object CheckBoxRandomMaterialName: TCheckBox
        Left = 200
        Top = 40
        Width = 174
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Random Material Name'
        TabOrder = 3
        OnClick = CheckBoxRandomMaterialNameClick
      end
      object EditDefaultMaterialName: TEdit
        Left = 360
        Top = 8
        Width = 183
        Height = 21
        TabOrder = 4
        OnChange = EditDefaultMaterialNameChange
      end
      object ButtonMaterialUseableMaterialsAdd: TButton
        Left = 368
        Top = 80
        Width = 49
        Height = 17
        Caption = 'Add'
        TabOrder = 5
        OnClick = ButtonMaterialUseableMaterialsAddClick
      end
      object ButtonMaterialUseableMaterialsRemove: TButton
        Left = 368
        Top = 104
        Width = 49
        Height = 17
        Caption = 'Remove'
        TabOrder = 6
        OnClick = ButtonMaterialUseableMaterialsRemoveClick
      end
      object ListBoxUseableMaterials: TListBox
        Left = 201
        Top = 80
        Width = 160
        Height = 73
        ItemHeight = 13
        TabOrder = 7
      end
      object ButtonMaterialPropertyMeshMaterialsAdd: TButton
        Left = 0
        Top = 70
        Width = 57
        Height = 17
        Caption = 'Add'
        TabOrder = 8
        OnClick = ButtonMaterialPropertyMeshMaterialsAddClick
      end
      object ButtonMaterialPropertyMeshMaterialsRemove: TButton
        Left = 0
        Top = 91
        Width = 57
        Height = 17
        Caption = 'Remove'
        TabOrder = 9
        OnClick = ButtonMaterialPropertyMeshMaterialsRemoveClick
      end
      object CheckBoxUseSeasonMaterial: TCheckBox
        Left = 201
        Top = 170
        Width = 168
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Use Season Material'
        TabOrder = 10
        OnClick = CheckBoxUseSeasonMaterialClick
      end
      object ListBoxUseableSummerMaterials: TListBox
        Left = 202
        Top = 207
        Width = 159
        Height = 74
        ItemHeight = 13
        TabOrder = 11
      end
      object ButtonUseableSummerMaterialsAdd: TButton
        Left = 368
        Top = 208
        Width = 49
        Height = 17
        Caption = 'Add'
        TabOrder = 12
        OnClick = ButtonUseableSummerMaterialsAddClick
      end
      object ButtonUseableSummerMaterialsRemove: TButton
        Left = 368
        Top = 232
        Width = 49
        Height = 17
        Caption = 'Remove'
        TabOrder = 13
        OnClick = ButtonUseableSummerMaterialsRemoveClick
      end
      object ListBoxUseableWinterMaterials: TListBox
        Left = 202
        Top = 303
        Width = 159
        Height = 74
        ItemHeight = 13
        TabOrder = 14
      end
      object ButtonUseableWinterMaterialsAdd: TButton
        Left = 368
        Top = 304
        Width = 49
        Height = 17
        Caption = 'Add'
        TabOrder = 15
        OnClick = ButtonUseableWinterMaterialsAddClick
      end
      object ButtonUseableWinterMaterialsRemove: TButton
        Left = 368
        Top = 328
        Width = 49
        Height = 17
        Caption = 'Remove'
        TabOrder = 16
        OnClick = ButtonUseableWinterMaterialsRemoveClick
      end
      object ListBoxUseableAutumnMaterials: TListBox
        Left = 434
        Top = 207
        Width = 159
        Height = 74
        ItemHeight = 13
        TabOrder = 17
      end
      object ButtonUseableAutumnMaterialsAdd: TButton
        Left = 600
        Top = 208
        Width = 49
        Height = 17
        Caption = 'Add'
        TabOrder = 18
        OnClick = ButtonUseableAutumnMaterialsAddClick
      end
      object ButtonUseableAutumnMaterialsRemove: TButton
        Left = 600
        Top = 232
        Width = 49
        Height = 17
        Caption = 'Remove'
        TabOrder = 19
        OnClick = ButtonUseableAutumnMaterialsRemoveClick
      end
      object ListBoxUseableSpringMaterials: TListBox
        Left = 434
        Top = 303
        Width = 159
        Height = 74
        ItemHeight = 13
        TabOrder = 20
      end
      object ButtonUseableSpringMaterialsAdd: TButton
        Left = 600
        Top = 304
        Width = 49
        Height = 17
        Caption = 'Add'
        TabOrder = 21
        OnClick = ButtonUseableSpringMaterialsAddClick
      end
      object ButtonUseableSpringMaterialsRemove: TButton
        Left = 600
        Top = 328
        Width = 49
        Height = 17
        Caption = 'Remove'
        TabOrder = 22
        OnClick = ButtonUseableSpringMaterialsRemoveClick
      end
    end
    object StateMachineProperty: TTabSheet
      Caption = 'StateMachine Property'
      ImageIndex = 7
      object LabelStateMachineLoadFromFile: TLabel
        Left = 8
        Top = 68
        Width = 141
        Height = 13
        Caption = 'State Machine Load From File'
      end
      object LabelInitStateName: TLabel
        Left = 8
        Top = 97
        Width = 110
        Height = 13
        Caption = 'Default Init State Name'
      end
      object LabelProgressOption: TLabel
        Left = 8
        Top = 314
        Width = 147
        Height = 13
        Caption = 'State Machine Progress Option'
      end
      object LabelProgressChildOption: TLabel
        Left = 8
        Top = 338
        Width = 188
        Height = 13
        Caption = 'State Machine Progress Children Option'
      end
      object LabelStateMachineInterval: TLabel
        Left = 8
        Top = 395
        Width = 107
        Height = 13
        Caption = 'State Machine Interval'
      end
      object LabelPropertyDesignInitStateName: TLabel
        Left = 8
        Top = 143
        Width = 135
        Height = 13
        Caption = 'Design Time Init State Name'
      end
      object LabelStateMachineAfterLoadName: TLabel
        Left = 8
        Top = 200
        Width = 108
        Height = 13
        Caption = 'After Load State Name'
      end
      object LabelStateMachineBeforeSaveName: TLabel
        Left = 8
        Top = 225
        Width = 118
        Height = 13
        Caption = 'Before Save State Name'
      end
      object LabelStateMachineInLoadName: TLabel
        Left = 8
        Top = 249
        Width = 95
        Height = 13
        Caption = 'In Load State Name'
      end
      object LabelStateMachineTagChangedStateName: TLabel
        Left = 8
        Top = 279
        Width = 121
        Height = 13
        Caption = 'Tag Changed StateName'
      end
      object CheckBoxStateMachinePropertyEnabled: TCheckBox
        Left = 8
        Top = 8
        Width = 113
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxStateMachinePropertyEnabledClick
      end
      object CheckBoxStateMachinePropertyStatic: TCheckBox
        Left = 8
        Top = 24
        Width = 113
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxStateMachinePropertyStaticClick
      end
      object ButtonStateMachineEdit: TButton
        Left = 454
        Top = 63
        Width = 75
        Height = 23
        Caption = 'Edit'
        TabOrder = 2
        OnClick = ButtonStateMachineEditClick
      end
      object EditInitStateName: TEdit
        Left = 202
        Top = 93
        Width = 121
        Height = 21
        TabOrder = 3
        OnChange = EditInitStateNameChange
      end
      object ComboBoxProgressOption: TComboBox
        Left = 202
        Top = 311
        Width = 145
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 1
        TabOrder = 4
        Text = 'smpoAlways'
        OnChange = ComboBoxProgressOptionChange
        Items.Strings = (
          'smpoVisible'
          'smpoAlways'
          'smpoActive'
          'smpoNever')
      end
      object ComboBoxProgressChildOption: TComboBox
        Left = 202
        Top = 335
        Width = 145
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 3
        TabOrder = 5
        Text = 'smpcoNever'
        OnChange = ComboBoxProgressChildOptionChange
        Items.Strings = (
          'smpcoHigherPriority'
          'smpcoLowerPriority'
          'smpcoAnyPriority'
          'smpcoNever')
      end
      object EditStateMachineInterval: TEdit
        Left = 202
        Top = 391
        Width = 121
        Height = 21
        TabOrder = 6
        OnChange = EditStateMachineIntervalChange
      end
      object EditStateMachineLoadFromFile: TEdit
        Left = 202
        Top = 64
        Width = 241
        Height = 21
        TabOrder = 7
        OnChange = EditStateMachineLoadFromFileChange
      end
      object CheckBoxStateMachinePropertyActive: TCheckBox
        Left = 8
        Top = 41
        Width = 113
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Active'
        TabOrder = 8
        OnClick = CheckBoxStateMachinePropertyActiveClick
      end
      object EditPropertyDesignInitStateName: TEdit
        Left = 202
        Top = 139
        Width = 121
        Height = 21
        TabOrder = 9
        OnChange = EditPropertyDesignInitStateNameChange
      end
      object EditStateMachineAfterLoadName: TEdit
        Left = 202
        Top = 196
        Width = 121
        Height = 21
        TabOrder = 13
        OnChange = EditStateMachineAfterLoadNameChange
      end
      object EditStateMachineInLoadName: TEdit
        Left = 202
        Top = 242
        Width = 121
        Height = 21
        TabOrder = 10
        OnChange = EditStateMachineInLoadNameChange
      end
      object EditStateMachineBeforeSaveName: TEdit
        Left = 202
        Top = 219
        Width = 121
        Height = 21
        TabOrder = 11
        OnChange = EditStateMachineBeforeSaveNameChange
      end
      object EditStateMachineTagChangedStateName: TEdit
        Left = 202
        Top = 275
        Width = 121
        Height = 21
        TabOrder = 12
        OnChange = EditStateMachineTagChangedStateNameChange
      end
    end
    object MiniMapProperty: TTabSheet
      Caption = 'Mini Map Property'
      ImageIndex = 8
      object LabelMiniMapOption: TLabel
        Left = 8
        Top = 56
        Width = 77
        Height = 13
        Caption = 'Mini Map Option'
      end
      object LabelMiniMapColorAlpha: TLabel
        Left = 8
        Top = 96
        Width = 100
        Height = 13
        Caption = 'Mini Map Color.Alpha'
      end
      object LabelMiniMapColorRed: TLabel
        Left = 8
        Top = 128
        Width = 93
        Height = 13
        Caption = 'Mini Map Color.Red'
      end
      object LabelMiniMapColorGreen: TLabel
        Left = 8
        Top = 152
        Width = 102
        Height = 13
        Caption = 'Mini Map Color.Green'
      end
      object LabelMiniMapColorBlue: TLabel
        Left = 8
        Top = 176
        Width = 94
        Height = 13
        Caption = 'Mini Map Color.Blue'
      end
      object LabelMiniMapSize: TLabel
        Left = 8
        Top = 200
        Width = 66
        Height = 13
        Caption = 'Mini Map Size'
      end
      object LabelMiniMapWidth: TLabel
        Left = 8
        Top = 224
        Width = 74
        Height = 13
        Caption = 'Mini Map Width'
      end
      object LabelMiniMapIconLibraryName: TLabel
        Left = 8
        Top = 245
        Width = 132
        Height = 13
        Caption = 'Mini Map Icon Library Name'
      end
      object CheckBoxMiniMapPropertyStatic: TCheckBox
        Left = 8
        Top = 32
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 0
        OnClick = CheckBoxMiniMapPropertyStaticClick
      end
      object CheckBoxMiniMapPropertyEnabled: TCheckBox
        Left = 8
        Top = 16
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 1
        OnClick = CheckBoxMiniMapPropertyEnabledClick
      end
      object ComboBoxMiniMapOption: TComboBox
        Left = 96
        Top = 56
        Width = 145
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 2
        OnChange = ComboBoxMiniMapOptionChange
        Items.Strings = (
          'mmvoNone'
          'mmvoPoint'
          'mmvoBox'
          'mmvoCircle'
          'mmvoFillBox'
          'mmvoFillCircle'
          'mmvoMiniMapIcon')
      end
      object EditMiniMapColorAlpha: TEdit
        Left = 152
        Top = 96
        Width = 121
        Height = 21
        TabOrder = 3
        OnChange = EditMiniMapColorAlphaChange
      end
      object EditMiniMapColorRed: TEdit
        Left = 152
        Top = 120
        Width = 121
        Height = 21
        TabOrder = 4
        OnChange = EditMiniMapColorRedChange
      end
      object EditMiniMapColorGreen: TEdit
        Left = 152
        Top = 144
        Width = 121
        Height = 21
        TabOrder = 5
        OnChange = EditMiniMapColorGreenChange
      end
      object EditMiniMapColorBlue: TEdit
        Left = 152
        Top = 168
        Width = 121
        Height = 21
        TabOrder = 6
        OnChange = EditMiniMapColorBlueChange
      end
      object EditMiniMapSize: TEdit
        Left = 152
        Top = 192
        Width = 121
        Height = 21
        TabOrder = 7
        OnChange = EditMiniMapSizeChange
      end
      object EditMiniMapWidth: TEdit
        Left = 152
        Top = 216
        Width = 121
        Height = 21
        TabOrder = 8
        OnChange = EditMiniMapWidthChange
      end
      object EditMiniMapIconLibraryName: TEdit
        Left = 152
        Top = 240
        Width = 121
        Height = 21
        TabOrder = 9
        OnChange = EditMiniMapIconLibraryNameChange
      end
    end
    object InterfaceIconProperty: TTabSheet
      Caption = 'Interface Icon Property'
      ImageIndex = 9
      object LabelInterfaceIconLibraryName: TLabel
        Left = 1
        Top = 36
        Width = 131
        Height = 13
        Caption = 'Interface Icon Library Name'
      end
      object LabelInterfaceIconHint: TLabel
        Left = 4
        Top = 96
        Width = 88
        Height = 13
        Caption = 'Interface Icon Hint'
      end
      object CheckBoxInterfaceIconPropertyEnabled: TCheckBox
        Left = 0
        Top = 0
        Width = 105
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxInterfaceIconPropertyEnabledClick
      end
      object CheckBoxInterfaceIconPropertyStatic: TCheckBox
        Left = 0
        Top = 16
        Width = 105
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxInterfaceIconPropertyStaticClick
      end
      object EditInterfaceIconLibraryName: TEdit
        Left = 144
        Top = 32
        Width = 121
        Height = 21
        TabOrder = 2
        OnChange = EditInterfaceIconLibraryNameChange
      end
      object MemoInterfaceIconHint: TMemo
        Left = 144
        Top = 72
        Width = 129
        Height = 89
        Lines.Strings = (
          '')
        TabOrder = 3
        OnChange = MemoInterfaceIconHintChange
      end
    end
    object MoveProperty: TTabSheet
      Caption = 'Move Property'
      ImageIndex = 10
      object LabelMoveStepInterval: TLabel
        Left = 8
        Top = 59
        Width = 90
        Height = 13
        Caption = 'Move Step Interval'
      end
      object LabelMoveStep: TLabel
        Left = 8
        Top = 88
        Width = 52
        Height = 13
        Caption = 'Move Step'
      end
      object LabelEpsilonDistance: TLabel
        Left = 8
        Top = 124
        Width = 79
        Height = 13
        Caption = 'Epsilon Distance'
      end
      object LabelVirtualDirectionX: TLabel
        Left = 8
        Top = 156
        Width = 84
        Height = 13
        Caption = 'Virtual Direction X'
      end
      object LabelVirtualDirectionY: TLabel
        Left = 9
        Top = 186
        Width = 84
        Height = 13
        Caption = 'Virtual Direction Y'
      end
      object LabelVirtualDirectionZ: TLabel
        Left = 8
        Top = 213
        Width = 84
        Height = 13
        Caption = 'Virtual Direction Z'
      end
      object CheckBoxMovePropertyEnabled: TCheckBox
        Left = 8
        Top = 8
        Width = 121
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxMovePropertyEnabledClick
      end
      object CheckBoxMovePropertyStatic: TCheckBox
        Left = 8
        Top = 32
        Width = 121
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxMovePropertyStaticClick
      end
      object EditMoveStepInterval: TEdit
        Left = 112
        Top = 56
        Width = 121
        Height = 21
        TabOrder = 2
        OnChange = EditMoveStepIntervalChange
      end
      object EditMoveStep: TEdit
        Left = 112
        Top = 88
        Width = 121
        Height = 21
        TabOrder = 3
        OnChange = EditMoveStepChange
      end
      object EditEpsilonDistance: TEdit
        Left = 112
        Top = 120
        Width = 121
        Height = 21
        TabOrder = 4
        OnChange = EditEpsilonDistanceChange
      end
      object EditVirtualDirectionX: TEdit
        Left = 112
        Top = 149
        Width = 121
        Height = 21
        TabOrder = 5
        OnChange = EditVirtualDirectionXChange
      end
      object EditVirtualDirectionY: TEdit
        Left = 112
        Top = 178
        Width = 121
        Height = 21
        TabOrder = 6
        OnChange = EditVirtualDirectionYChange
      end
      object EditVirtualDirectionZ: TEdit
        Left = 112
        Top = 208
        Width = 121
        Height = 21
        TabOrder = 7
        OnChange = EditVirtualDirectionZChange
      end
    end
    object RotateProperty: TTabSheet
      Caption = 'Rotate Property'
      ImageIndex = 11
      object LabelTurnStepInterval: TLabel
        Left = 8
        Top = 64
        Width = 85
        Height = 13
        Caption = 'Turn Step Interval'
      end
      object LabelTurnStep: TLabel
        Left = 10
        Top = 93
        Width = 47
        Height = 13
        Caption = 'Turn Step'
      end
      object LabelEpsilonAngle: TLabel
        Left = 10
        Top = 121
        Width = 64
        Height = 13
        Caption = 'Epsilon Angle'
      end
      object LabelVirtualUpX: TLabel
        Left = 12
        Top = 155
        Width = 53
        Height = 13
        Caption = 'VirtualUp.X'
      end
      object LabelVirtualUpY: TLabel
        Left = 13
        Top = 187
        Width = 53
        Height = 13
        Caption = 'VirtualUp.Y'
      end
      object LabelVirtualUpZ: TLabel
        Left = 14
        Top = 221
        Width = 53
        Height = 13
        Caption = 'VirtualUp.Z'
      end
      object CheckBoxRotatePropertyEnabled: TCheckBox
        Left = 8
        Top = 16
        Width = 121
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxRotatePropertyEnabledClick
      end
      object CheckBoxRotatePropertyStatic: TCheckBox
        Left = 8
        Top = 40
        Width = 121
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxRotatePropertyStaticClick
      end
      object EditTurnStepInterval: TEdit
        Left = 114
        Top = 60
        Width = 121
        Height = 21
        TabOrder = 2
        OnChange = EditTurnStepIntervalChange
      end
      object EditTurnStep: TEdit
        Left = 115
        Top = 88
        Width = 121
        Height = 21
        TabOrder = 3
        OnChange = EditTurnStepChange
      end
      object EditEpsilonAngle: TEdit
        Left = 115
        Top = 118
        Width = 122
        Height = 21
        TabOrder = 4
        OnChange = EditEpsilonAngleChange
      end
      object EditVirtualUpX: TEdit
        Left = 114
        Top = 149
        Width = 121
        Height = 21
        TabOrder = 5
        OnChange = EditVirtualUpXChange
      end
      object EditVirtualUpY: TEdit
        Left = 114
        Top = 184
        Width = 121
        Height = 21
        TabOrder = 6
        OnChange = EditVirtualUpYChange
      end
      object EditVirtualUpZ: TEdit
        Left = 114
        Top = 216
        Width = 121
        Height = 21
        TabOrder = 7
        OnChange = EditVirtualUpZChange
      end
    end
    object FrameAnimationProperty: TTabSheet
      Caption = 'Frame Animation Property'
      ImageIndex = 12
      object LabelDefaultFrameAnimationName: TLabel
        Left = 8
        Top = 154
        Width = 146
        Height = 13
        Caption = 'Default Frame Animation Name'
      end
      object LabelDefaultFrameAnimationMode: TLabel
        Left = 8
        Top = 179
        Width = 145
        Height = 13
        Caption = 'Default Frame Animation Mode'
      end
      object LabelFrameAnimationSynchronizeOption: TLabel
        Left = 8
        Top = 217
        Width = 173
        Height = 13
        Caption = 'Frame Animation Synchronize Option'
      end
      object LabelDefaultFrameAnimationCycles: TLabel
        Left = 8
        Top = 251
        Width = 149
        Height = 13
        Caption = 'Default Frame Animation Cycles'
      end
      object LabelFrameAnimationCyclesLibName: TLabel
        Left = 8
        Top = 282
        Width = 157
        Height = 13
        Caption = 'Frame Animation Cycles LibName'
      end
      object LabelRandomOffsetFrameAnimationCycles: TLabel
        Left = 8
        Top = 95
        Width = 186
        Height = 13
        Caption = 'Random Offset Frame Animation Cycles'
      end
      object LabelRandomOffsetFrameAnimation: TLabel
        Left = 8
        Top = 71
        Width = 152
        Height = 13
        Caption = 'Random Offset Frame Animation'
      end
      object CheckBoxFrameAnimationPropertyEnabled: TCheckBox
        Left = 8
        Top = 7
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxFrameAnimationPropertyEnabledClick
      end
      object CheckBoxFrameAnimationPropertyStatic: TCheckBox
        Left = 8
        Top = 23
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxFrameAnimationPropertyStaticClick
      end
      object EditDefaultFrameAnimationName: TEdit
        Left = 248
        Top = 150
        Width = 121
        Height = 21
        TabOrder = 2
        OnChange = EditDefaultFrameAnimationNameChange
      end
      object ComboBoxFrameAnimationSynchronizeOption: TComboBox
        Left = 248
        Top = 214
        Width = 121
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 3
        TabOrder = 3
        Text = 'fasoNone'
        OnChange = ComboBoxFrameAnimationSynchronizeOptionChange
        Items.Strings = (
          'fasoInherited'
          'fasoFrame'
          'fasoAnimation'
          'fasoNone')
      end
      object ComboBoxDefaultFrameAnimationMode: TComboBox
        Left = 248
        Top = 174
        Width = 121
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 2
        TabOrder = 4
        Text = 'aamLoop'
        OnChange = ComboBoxDefaultFrameAnimationModeChange
        Items.Strings = (
          'aamNone'
          'aamPlayOnce'
          'aamLoop'
          'aamBounceForward'
          'aamBounceBackward'
          'aamLoopBackward')
      end
      object CheckBoxFrameAnimationSwitchChildren: TCheckBox
        Left = 8
        Top = 42
        Width = 185
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Frame Animation Switch Children'
        TabOrder = 5
        OnClick = CheckBoxFrameAnimationSwitchChildrenClick
      end
      object EditDefaultFrameAnimationCycles: TEdit
        Left = 248
        Top = 251
        Width = 121
        Height = 21
        TabOrder = 6
        OnChange = EditDefaultFrameAnimationCyclesChange
      end
      object ButtonEditFrameAnimationCyclesList: TButton
        Left = 8
        Top = 384
        Width = 185
        Height = 25
        Caption = 'Edit Frame Animation Cycles List'
        TabOrder = 7
        OnClick = ButtonEditFrameAnimationCyclesListClick
      end
      object EditFrameAnimationCyclesLibName: TEdit
        Left = 248
        Top = 278
        Width = 121
        Height = 21
        TabOrder = 8
        OnChange = EditFrameAnimationCyclesLibNameChange
      end
      object ComboBoxRandomOffsetFrameAnimationCycles: TComboBox
        Left = 248
        Top = 91
        Width = 121
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 0
        TabOrder = 9
        Text = 'acsaDefault'
        OnChange = ComboBoxRandomOffsetFrameAnimationCyclesChange
        Items.Strings = (
          'acsaDefault'
          'acsaFirst'
          'acsaRandom')
      end
      object ComboBoxRandomOffsetFrameAnimation: TComboBox
        Left = 248
        Top = 67
        Width = 121
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 0
        TabOrder = 10
        Text = 'acsaDefault'
        OnChange = ComboBoxRandomOffsetFrameAnimationCyclesChange
        Items.Strings = (
          'acsaDefault'
          'acsaFirst'
          'acsaRandom')
      end
    end
    object ScaleProperty: TTabSheet
      Caption = 'Scale Property'
      ImageIndex = 14
      object LabelDefaultScaleX: TLabel
        Left = 8
        Top = 66
        Width = 74
        Height = 13
        Caption = 'Default Scale.X'
      end
      object LabelDefaultScaleY: TLabel
        Left = 8
        Top = 98
        Width = 71
        Height = 13
        Caption = 'DefaultScale.Y'
      end
      object LabelDefaultScaleZ: TLabel
        Left = 8
        Top = 130
        Width = 71
        Height = 13
        Caption = 'DefaultScale.Z'
      end
      object LabelMinScaleFactor: TLabel
        Left = 8
        Top = 188
        Width = 80
        Height = 13
        Caption = 'Min Scale Factor'
      end
      object LabelMaxScaleFactor: TLabel
        Left = 8
        Top = 219
        Width = 83
        Height = 13
        Caption = 'Max Scale Factor'
      end
      object LabelDefaultScaleFactor: TLabel
        Left = 8
        Top = 251
        Width = 97
        Height = 13
        Caption = 'Default Scale Factor'
      end
      object CheckBoxScalePropertyEnabled: TCheckBox
        Left = 8
        Top = 16
        Width = 117
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxScalePropertyEnabledClick
      end
      object CheckBoxScalePropertyStatic: TCheckBox
        Left = 8
        Top = 40
        Width = 117
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxScalePropertyStaticClick
      end
      object EditDefaultScaleX: TEdit
        Left = 112
        Top = 64
        Width = 121
        Height = 21
        TabOrder = 2
        OnChange = EditDefaultScaleXChange
      end
      object EditDefaultScaleY: TEdit
        Left = 112
        Top = 96
        Width = 121
        Height = 21
        TabOrder = 3
        OnChange = EditDefaultScaleYChange
      end
      object EditDefaultScaleZ: TEdit
        Left = 112
        Top = 128
        Width = 121
        Height = 21
        TabOrder = 4
        OnChange = EditDefaultScaleZChange
      end
      object CheckBoxRandomScale: TCheckBox
        Left = 8
        Top = 160
        Width = 116
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Random Scale'
        TabOrder = 5
        OnClick = CheckBoxRandomScaleClick
      end
      object EditMinScaleFactor: TEdit
        Left = 112
        Top = 184
        Width = 121
        Height = 21
        TabOrder = 6
        Text = '1'
        OnChange = EditMinScaleFactorChange
      end
      object EditMaxScaleFactor: TEdit
        Left = 112
        Top = 216
        Width = 121
        Height = 21
        TabOrder = 7
        Text = '1'
        OnChange = EditMaxScaleFactorChange
      end
      object EditDefaultScaleFactor: TEdit
        Left = 112
        Top = 248
        Width = 121
        Height = 21
        TabOrder = 8
        Text = '1'
        OnChange = EditDefaultScaleFactorChange
      end
    end
    object DirectionUpProperty: TTabSheet
      Caption = 'Direction Up Property'
      ImageIndex = 15
      object LabelDefaultDirectionX: TLabel
        Left = 0
        Top = 36
        Width = 89
        Height = 13
        Caption = 'Default Direction.X'
      end
      object LabelDefaultDirectionY: TLabel
        Left = 0
        Top = 59
        Width = 89
        Height = 13
        Caption = 'Default Direction.Y'
      end
      object LabelEditDefaultDirectionZ: TLabel
        Left = 0
        Top = 83
        Width = 89
        Height = 13
        Caption = 'Default Direction.Z'
      end
      object LabelDefaultUpX: TLabel
        Left = 0
        Top = 106
        Width = 61
        Height = 13
        Caption = 'Default Up.X'
      end
      object LabelDefaultUpY: TLabel
        Left = 0
        Top = 130
        Width = 58
        Height = 13
        Caption = 'DefaultUp.Y'
      end
      object LabelDefaultUpZ: TLabel
        Left = 0
        Top = 152
        Width = 61
        Height = 13
        Caption = 'Default Up.Z'
      end
      object LabelDirectionUpPropertyDefaultPitchAngle: TLabel
        Left = 0
        Top = 200
        Width = 91
        Height = 13
        Caption = 'Default Pitch Angle'
      end
      object LabelDirectionUpPropertyDeltaPitchAngle: TLabel
        Left = 0
        Top = 224
        Width = 82
        Height = 13
        Caption = 'Delta Pitch Angle'
      end
      object LabelDirectionUpPropertyDefaultRollAngle: TLabel
        Left = 0
        Top = 264
        Width = 85
        Height = 13
        Caption = 'Default Roll Angle'
      end
      object LabelDirectionUpPropertyDeltaRollAngle: TLabel
        Left = 0
        Top = 289
        Width = 76
        Height = 13
        Caption = 'Delta Roll Angle'
      end
      object LabelDirectionUpPropertyDefaultTurnAngle: TLabel
        Left = 0
        Top = 332
        Width = 89
        Height = 13
        Caption = 'Default Turn Angle'
      end
      object LabelDirectionUpPropertyDeltaTurnAngle: TLabel
        Left = 0
        Top = 356
        Width = 80
        Height = 13
        Caption = 'Delta Turn Angle'
      end
      object CheckBoxDirectionUpPropertyEnabled: TCheckBox
        Left = 0
        Top = 0
        Width = 113
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxDirectionUpPropertyEnabledClick
      end
      object CheckBoxDirectionUpPropertyStatic: TCheckBox
        Left = 0
        Top = 16
        Width = 113
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxDirectionUpPropertyStaticClick
      end
      object EditDefaultDirectionX: TEdit
        Left = 100
        Top = 31
        Width = 121
        Height = 21
        TabOrder = 2
        Text = '0'
        OnChange = EditDefaultDirectionXChange
      end
      object EditDefaultDirectionY: TEdit
        Left = 100
        Top = 56
        Width = 121
        Height = 21
        TabOrder = 3
        Text = '0'
        OnChange = EditDefaultDirectionYChange
      end
      object EditDefaultDirectionZ: TEdit
        Left = 99
        Top = 80
        Width = 121
        Height = 21
        TabOrder = 4
        Text = '0'
        OnChange = EditDefaultDirectionZChange
      end
      object EditDefaultUpX: TEdit
        Left = 99
        Top = 102
        Width = 121
        Height = 21
        TabOrder = 5
        Text = '0'
        OnChange = EditDefaultUpXChange
      end
      object EditDefaultUpY: TEdit
        Left = 99
        Top = 126
        Width = 121
        Height = 21
        TabOrder = 6
        Text = '0'
        OnChange = EditDefaultUpYChange
      end
      object EditDefaultUpZ: TEdit
        Left = 100
        Top = 150
        Width = 121
        Height = 21
        TabOrder = 7
        Text = '0'
        OnChange = EditDefaultUpZChange
      end
      object CheckBoxRandomPitchAngle: TCheckBox
        Left = -2
        Top = 176
        Width = 115
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Random Pitch Angle'
        TabOrder = 8
        OnClick = CheckBoxRandomPitchAngleClick
      end
      object EditDirectionUpPropertyDefaultPitchAngle: TEdit
        Left = 99
        Top = 195
        Width = 121
        Height = 21
        TabOrder = 9
        OnChange = EditDirectionUpPropertyDefaultPitchAngleChange
      end
      object EditDefaultDirectionPropertyDeltaPitchAngle: TEdit
        Left = 99
        Top = 219
        Width = 121
        Height = 21
        TabOrder = 10
        OnChange = EditDefaultDirectionPropertyDeltaPitchAngleChange
      end
      object CheckBoxDirectionUpPropertyRandomRollAngle: TCheckBox
        Left = -2
        Top = 244
        Width = 114
        Height = 19
        Alignment = taLeftJustify
        Caption = 'Random Roll Angle'
        TabOrder = 11
        OnClick = CheckBoxDirectionUpPropertyRandomRollAngleClick
      end
      object EditDirectionUpPropertyDefaultRollAngle: TEdit
        Left = 99
        Top = 262
        Width = 121
        Height = 21
        TabOrder = 12
        OnChange = EditDirectionUpPropertyDefaultRollAngleChange
      end
      object EditDirectionUpPropertyDeltaRollAngle: TEdit
        Left = 99
        Top = 286
        Width = 121
        Height = 21
        TabOrder = 13
        OnChange = EditDirectionUpPropertyDeltaRollAngleChange
      end
      object CheckBoxDirectionUpPropertyRandomTurnAngle: TCheckBox
        Left = 0
        Top = 312
        Width = 112
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Random Turn Angle'
        TabOrder = 14
        OnClick = CheckBoxDirectionUpPropertyRandomTurnAngleClick
      end
      object EditDirectionUpPropertyDefaultTurnAngle: TEdit
        Left = 99
        Top = 329
        Width = 121
        Height = 21
        TabOrder = 15
        OnChange = EditDirectionUpPropertyDefaultTurnAngleChange
      end
      object EditDirectionUpPropertyDeltaTurnAngle: TEdit
        Left = 99
        Top = 352
        Width = 121
        Height = 21
        TabOrder = 16
        OnChange = EditDirectionUpPropertyDeltaTurnAngleChange
      end
    end
    object DispersitionProperty: TTabSheet
      Caption = 'Dispersition Property'
      ImageIndex = 16
      object LabelDefaultDispersition: TLabel
        Left = 10
        Top = 83
        Width = 91
        Height = 13
        Caption = 'Default Dispersition'
      end
      object LabelMaxDispersition: TLabel
        Left = 8
        Top = 112
        Width = 77
        Height = 13
        Caption = 'Max Dispersition'
      end
      object CheckBoxDispersitionPropertyEnabled: TCheckBox
        Left = 8
        Top = 8
        Width = 121
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxDispersitionPropertyEnabledClick
      end
      object CheckBoxDispersitionPropertyStatic: TCheckBox
        Left = 8
        Top = 32
        Width = 121
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxDispersitionPropertyStaticClick
      end
      object CheckBoxRandomDispersition: TCheckBox
        Left = 8
        Top = 56
        Width = 121
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Random Dispersition'
        TabOrder = 2
        OnClick = CheckBoxRandomDispersitionClick
      end
      object EditDefaultDispersition: TEdit
        Left = 117
        Top = 80
        Width = 121
        Height = 21
        TabOrder = 3
        Text = '0'
        OnChange = EditDefaultDispersitionChange
      end
      object EditMaxDispersition: TEdit
        Left = 117
        Top = 110
        Width = 121
        Height = 21
        TabOrder = 4
        Text = '0'
        OnChange = EditMaxDispersitionChange
      end
    end
    object OffsetProperty: TTabSheet
      Caption = 'Offset Property'
      ImageIndex = 17
      object LabelOffsetX: TLabel
        Left = 8
        Top = 63
        Width = 38
        Height = 13
        Caption = 'Offset.X'
      end
      object LabelOffsetY: TLabel
        Left = 8
        Top = 95
        Width = 38
        Height = 13
        Caption = 'Offset.Y'
      end
      object LabelOffsetZ: TLabel
        Left = 8
        Top = 127
        Width = 38
        Height = 13
        Caption = 'Offset.Z'
      end
      object LabelAutoPlateauTerrainRadius: TLabel
        Left = 4
        Top = 232
        Width = 133
        Height = 13
        Caption = 'Auto Plateau Terrain Radius'
      end
      object LabelOffsetCollideOption: TLabel
        Left = 5
        Top = 188
        Width = 90
        Height = 13
        Caption = 'OffsetCollideOption'
      end
      object CheckBoxOffsetPropertyEnabled: TCheckBox
        Left = 8
        Top = 23
        Width = 97
        Height = 11
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxOffsetPropertyEnabledClick
      end
      object CheckBoxOffsetPropertyStatic: TCheckBox
        Left = 8
        Top = 39
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxOffsetPropertyStaticClick
      end
      object EditOffsetX: TEdit
        Left = 88
        Top = 63
        Width = 121
        Height = 21
        TabOrder = 2
        Text = '0'
        OnChange = EditOffsetXChange
      end
      object EditOffsetY: TEdit
        Left = 88
        Top = 95
        Width = 121
        Height = 21
        TabOrder = 3
        Text = '0'
        OnChange = EditOffsetYChange
      end
      object EditOffsetZ: TEdit
        Left = 88
        Top = 127
        Width = 121
        Height = 21
        TabOrder = 4
        Text = '0'
        OnChange = EditOffsetZChange
      end
      object CheckBoxAutoOffset: TCheckBox
        Left = 3
        Top = 159
        Width = 126
        Height = 17
        Alignment = taLeftJustify
        Caption = 'AutoOffset'
        TabOrder = 5
        OnClick = CheckBoxAutoOffsetClick
      end
      object CheckBoxAutoPlateauTerrain: TCheckBox
        Left = 3
        Top = 208
        Width = 126
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Auto Plateau Terrain'
        TabOrder = 6
        OnClick = CheckBoxAutoPlateauTerrainClick
      end
      object EditAutoPlateauTerrainRadius: TEdit
        Left = 147
        Top = 229
        Width = 121
        Height = 21
        TabOrder = 7
        OnChange = EditAutoPlateauTerrainRadiusChange
      end
      object ComboBoxOffsetCollideOption: TComboBox
        Left = 116
        Top = 184
        Width = 145
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 8
        OnChange = ComboBoxOffsetCollideOptionChange
        Items.Strings = (
          'ocoTerrain'
          'ocoWater'
          'ocoTerrainWater'
          'ocoNone')
      end
      object CheckBoxAutoNormalizeTerrain: TCheckBox
        Left = 0
        Top = 256
        Width = 129
        Height = 17
        Alignment = taLeftJustify
        Caption = 'AutoNormalizeTerrain'
        TabOrder = 9
        OnClick = CheckBoxAutoNormalizeTerrainClick
      end
      object CheckBoxAutoDirectToCenter: TCheckBox
        Left = 0
        Top = 280
        Width = 129
        Height = 17
        Alignment = taLeftJustify
        Caption = 'AutoDirectToCenter'
        TabOrder = 10
        OnClick = CheckBoxAutoDirectToCenterClick
      end
      object CheckBoxAutoExt: TCheckBox
        Left = 0
        Top = 304
        Width = 129
        Height = 17
        Alignment = taLeftJustify
        Caption = 'AutoExt'
        TabOrder = 11
        OnClick = CheckBoxAutoExtClick
      end
    end
    object AutoChildrenProperty: TTabSheet
      Caption = 'Auto Children Property'
      ImageIndex = 18
      object LabelMesh: TLabel
        Left = 8
        Top = 72
        Width = 26
        Height = 13
        Caption = 'Mesh'
      end
      object LabelChildrenBaseName: TLabel
        Left = 356
        Top = 119
        Width = 55
        Height = 13
        Caption = 'Base Name'
      end
      object LabelChildrenDefaultMeshName: TLabel
        Left = 285
        Top = 222
        Width = 94
        Height = 13
        Caption = 'Default Mesh Name'
      end
      object LabelChildren: TLabel
        Left = 163
        Top = 70
        Width = 38
        Height = 13
        Caption = 'Children'
      end
      object LabelChildrenMesh: TLabel
        Left = 285
        Top = 305
        Width = 26
        Height = 13
        Caption = 'Mesh'
      end
      object LabelChildrenStartStateName: TLabel
        Left = 494
        Top = 73
        Width = 122
        Height = 13
        Caption = 'Children Start State Name'
      end
      object LabelOption: TLabel
        Left = 496
        Top = 123
        Width = 31
        Height = 13
        Caption = 'Option'
      end
      object LabelChildrenRaceName: TLabel
        Left = 359
        Top = 71
        Width = 57
        Height = 13
        Caption = 'Race Name'
      end
      object LabelChildrenDefaultMaterialName: TLabel
        Left = 501
        Top = 222
        Width = 105
        Height = 13
        Caption = 'Default Material Name'
      end
      object LabelChildrenMaterial: TLabel
        Left = 501
        Top = 305
        Width = 37
        Height = 13
        Caption = 'Material'
      end
      object CheckBoxAutoChildrenPropertyEnabled: TCheckBox
        Left = 8
        Top = 16
        Width = 81
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxAutoChildrenPropertyEnabledClick
      end
      object CheckBoxAutoChildrenPropertyStatic: TCheckBox
        Left = 8
        Top = 40
        Width = 81
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxAutoChildrenPropertyStaticClick
      end
      object ListBoxMeshChildrenMesh: TListBox
        Left = 283
        Top = 321
        Width = 190
        Height = 104
        ItemHeight = 13
        TabOrder = 2
      end
      object ButtonMeshChildrenMeshAdd: TButton
        Left = 283
        Top = 433
        Width = 57
        Height = 17
        Caption = 'Add'
        TabOrder = 3
        OnClick = ButtonMeshChildrenMeshAddClick
      end
      object ButtonMeshChildrenMeshRemove: TButton
        Left = 347
        Top = 433
        Width = 57
        Height = 17
        Caption = 'Remove'
        TabOrder = 4
        OnClick = ButtonMeshChildrenMeshRemoveClick
      end
      object ComboBoxChildrenOption: TComboBox
        Left = 496
        Top = 139
        Width = 121
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 5
        OnChange = ComboBoxChildrenOptionChange
        Items.Strings = (
          'achildRequered'
          'achildAdditional'
          'achildDisabled')
      end
      object ListBoxMesh: TListBox
        Left = 72
        Top = 72
        Width = 81
        Height = 137
        ItemHeight = 13
        TabOrder = 6
        OnClick = ListBoxMeshClick
      end
      object ListBoxMeshChildren: TListBox
        Left = 220
        Top = 73
        Width = 54
        Height = 136
        ItemHeight = 13
        TabOrder = 7
        OnClick = ListBoxMeshChildrenClick
      end
      object CheckBoxChildrenRandomMeshName: TCheckBox
        Left = 286
        Top = 272
        Width = 139
        Height = 17
        Caption = 'Random Mesh Name'
        TabOrder = 8
        OnClick = CheckBoxChildrenRandomMeshNameClick
      end
      object CheckBoxChildrenUseable: TCheckBox
        Left = 358
        Top = 167
        Width = 123
        Height = 17
        Caption = 'Children Useable'
        ParentShowHint = False
        ShowHint = False
        TabOrder = 9
        OnClick = CheckBoxChildrenUseableClick
      end
      object ButtonMeshChildrenAdd: TButton
        Left = 280
        Top = 78
        Width = 57
        Height = 17
        Caption = 'Add'
        TabOrder = 10
        OnClick = ButtonMeshChildrenAddClick
      end
      object ButtonMeshChildrenRemove: TButton
        Left = 280
        Top = 101
        Width = 57
        Height = 17
        Caption = 'Remove'
        TabOrder = 11
        OnClick = ButtonMeshChildrenRemoveClick
      end
      object EditChildrenBaseName: TEdit
        Left = 355
        Top = 137
        Width = 126
        Height = 21
        TabOrder = 12
        OnChange = EditChildrenBaseNameChange
      end
      object EditChildrenDefaultMeshName: TEdit
        Left = 280
        Top = 241
        Width = 193
        Height = 21
        TabOrder = 13
        OnChange = EditChildrenDefaultMeshNameChange
      end
      object EditChildrenStartStateName: TEdit
        Left = 493
        Top = 87
        Width = 121
        Height = 21
        TabOrder = 14
        OnChange = EditChildrenStartStateNameChange
      end
      object EditChildrenRaceName: TEdit
        Left = 356
        Top = 88
        Width = 125
        Height = 21
        TabOrder = 15
        OnChange = EditChildrenRaceNameChange
      end
      object ButtonAutoChildrenPropertyAddMesh: TButton
        Left = 8
        Top = 96
        Width = 57
        Height = 17
        Caption = 'Add'
        TabOrder = 16
        OnClick = ButtonAutoChildrenPropertyAddMeshClick
      end
      object ButtonAutoChildrenPropertyRemoveMesh: TButton
        Left = 8
        Top = 118
        Width = 57
        Height = 17
        Caption = 'Remove'
        TabOrder = 17
        OnClick = ButtonAutoChildrenPropertyRemoveMeshClick
      end
      object EditChildrenDefaultMaterialName: TEdit
        Left = 496
        Top = 241
        Width = 193
        Height = 21
        TabOrder = 18
        OnChange = EditChildrenDefaultMaterialNameChange
      end
      object CheckBoxChildrenRandomMaterialName: TCheckBox
        Left = 502
        Top = 272
        Width = 139
        Height = 17
        Caption = 'Random Material Name'
        TabOrder = 19
        OnClick = CheckBoxChildrenRandomMaterialNameClick
      end
      object ListBoxMeshChildrenMaterial: TListBox
        Left = 499
        Top = 321
        Width = 190
        Height = 104
        ItemHeight = 13
        TabOrder = 20
      end
      object ButtonMeshChildrenMaterialAdd: TButton
        Left = 499
        Top = 433
        Width = 57
        Height = 17
        Caption = 'Add'
        TabOrder = 21
        OnClick = ButtonMeshChildrenMaterialAddClick
      end
      object ButtonMeshChildrenMaterialRemove: TButton
        Left = 563
        Top = 433
        Width = 57
        Height = 17
        Caption = 'Remove'
        TabOrder = 22
        OnClick = ButtonMeshChildrenMaterialRemoveClick
      end
      object CheckBoxAutoChildrenPropertyCustom: TCheckBox
        Left = 104
        Top = 40
        Width = 57
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Custom'
        TabOrder = 23
        OnClick = CheckBoxAutoChildrenPropertyCustomClick
      end
    end
    object SelectionProperty: TTabSheet
      Caption = 'Selection Property'
      ImageIndex = 19
      object LabelSelectionOption: TLabel
        Left = 6
        Top = 64
        Width = 78
        Height = 13
        Caption = 'Selection Option'
      end
      object LabelSelectionSize: TLabel
        Left = 6
        Top = 96
        Width = 67
        Height = 13
        Caption = 'Selection Size'
      end
      object LabelSelectionOffsetY: TLabel
        Left = 6
        Top = 120
        Width = 82
        Height = 13
        Caption = 'Selection OffsetY'
      end
      object LabelSelectionWidth: TLabel
        Left = 8
        Top = 192
        Width = 75
        Height = 13
        Caption = 'Selection Width'
      end
      object LabelSelectionColorAlpha: TLabel
        Left = 8
        Top = 224
        Width = 101
        Height = 13
        Caption = 'Selection Color.Alpha'
      end
      object LabelSelectionColorBlue: TLabel
        Left = 8
        Top = 320
        Width = 95
        Height = 13
        Caption = 'Selection Color.Blue'
      end
      object LabelSelectionColorRed: TLabel
        Left = 8
        Top = 256
        Width = 94
        Height = 13
        Caption = 'Selection Color.Red'
      end
      object LabelSelectionColorGreen: TLabel
        Left = 8
        Top = 288
        Width = 103
        Height = 13
        Caption = 'Selection Color.Green'
      end
      object CheckBoxSelectionPropertyEnabled: TCheckBox
        Left = 3
        Top = 16
        Width = 121
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxSelectionPropertyEnabledClick
      end
      object CheckBoxSelectionPropertyStatic: TCheckBox
        Left = 3
        Top = 40
        Width = 121
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxSelectionPropertyStaticClick
      end
      object ComboBoxSelectionOption: TComboBox
        Left = 126
        Top = 64
        Width = 129
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        ItemIndex = 0
        TabOrder = 2
        Text = 'stoCircle'
        OnChange = ComboBoxSelectionOptionChange
        Items.Strings = (
          'stoCircle'
          'stoTexture'
          'stoBox')
      end
      object EditSelectionSize: TEdit
        Left = 126
        Top = 96
        Width = 121
        Height = 21
        TabOrder = 3
        Text = '0'
        OnChange = EditSelectionSizeChange
      end
      object EditSelectionOffsetY: TEdit
        Left = 126
        Top = 120
        Width = 121
        Height = 21
        TabOrder = 4
        Text = '0'
        OnChange = EditSelectionOffsetYChange
      end
      object CheckBoxSelectionAutoScale: TCheckBox
        Left = 4
        Top = 144
        Width = 135
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Selection Auto Scale'
        TabOrder = 5
        OnClick = CheckBoxSelectionAutoScaleClick
      end
      object CheckBoxSelectionTerrainCollide: TCheckBox
        Left = 5
        Top = 168
        Width = 134
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Selection Terrain Collide'
        TabOrder = 6
        OnClick = CheckBoxSelectionTerrainCollideClick
      end
      object EditSelectionWidth: TEdit
        Left = 128
        Top = 192
        Width = 121
        Height = 21
        TabOrder = 7
        Text = '1'
        OnChange = EditSelectionWidthChange
      end
      object EditSelectionColorAlpha: TEdit
        Left = 128
        Top = 224
        Width = 121
        Height = 21
        TabOrder = 8
        Text = '1'
        OnChange = EditSelectionColorAlphaChange
      end
      object EditSelectionColorBlue: TEdit
        Left = 128
        Top = 320
        Width = 121
        Height = 21
        TabOrder = 9
        Text = '1'
        OnChange = EditSelectionColorBlueChange
      end
      object EditSelectionColorRed: TEdit
        Left = 128
        Top = 256
        Width = 121
        Height = 21
        TabOrder = 10
        Text = '1'
        OnChange = EditSelectionColorRedChange
      end
      object EditSelectionColorGreen: TEdit
        Left = 128
        Top = 288
        Width = 121
        Height = 21
        TabOrder = 11
        Text = '1'
        OnChange = EditSelectionColorGreenChange
      end
    end
    object DecalProperty: TTabSheet
      Caption = 'Decal Property'
      ImageIndex = 20
      object LabelDefaultDecalName: TLabel
        Left = 8
        Top = 90
        Width = 96
        Height = 13
        Caption = 'Default Decal Name'
      end
      object LabelDecalLibraryNames: TLabel
        Left = 8
        Top = 144
        Width = 98
        Height = 13
        Caption = 'Decal Library Names'
      end
      object CheckBoxDecalPropertyEnabled: TCheckBox
        Left = 8
        Top = 16
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxDecalPropertyEnabledClick
      end
      object CheckBoxDecalPropertyStatic: TCheckBox
        Left = 8
        Top = 40
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxDecalPropertyStaticClick
      end
      object CheckBoxRandomDecal: TCheckBox
        Left = 8
        Top = 64
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Random Decal'
        TabOrder = 2
        OnClick = CheckBoxRandomDecalClick
      end
      object EditDefaultDecalName: TEdit
        Left = 112
        Top = 88
        Width = 121
        Height = 21
        TabOrder = 3
        OnChange = EditDefaultDecalNameChange
      end
      object ListBoxDecalLibraryNames: TListBox
        Left = 112
        Top = 132
        Width = 121
        Height = 57
        ItemHeight = 13
        TabOrder = 4
        OnClick = ListBoxDecalLibraryNamesClick
      end
      object ButtonDecalLibraryNamesAdd: TButton
        Left = 240
        Top = 140
        Width = 57
        Height = 17
        Caption = 'Add'
        TabOrder = 5
        OnClick = ButtonDecalLibraryNamesAddClick
      end
      object ButtonDecalLibraryNamesRemove: TButton
        Left = 240
        Top = 164
        Width = 57
        Height = 17
        Caption = 'Remove'
        TabOrder = 6
        OnClick = ButtonDecalLibraryNamesRemoveClick
      end
      object CheckBoxDecalPropertyAutoDestroyDecal: TCheckBox
        Left = 8
        Top = 112
        Width = 118
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Auto Destroy Decal'
        TabOrder = 7
        OnClick = CheckBoxDecalPropertyAutoDestroyDecalClick
      end
    end
    object CmdsProperty: TTabSheet
      Caption = 'Cmds Property'
      ImageIndex = 22
      object LabelDefaultCmd: TLabel
        Left = 4
        Top = 37
        Width = 58
        Height = 13
        Caption = 'Default Cmd'
      end
      object LabelCmd: TLabel
        Left = 5
        Top = 58
        Width = 21
        Height = 13
        Caption = 'Cmd'
      end
      object LabelCmdName: TLabel
        Left = 168
        Top = 61
        Width = 28
        Height = 13
        Caption = 'Name'
      end
      object LabelCmdID: TLabel
        Left = 168
        Top = 83
        Width = 35
        Height = 13
        Caption = 'Cmd ID'
      end
      object LabelButtonName: TLabel
        Left = 168
        Top = 107
        Width = 62
        Height = 13
        Caption = 'Button Name'
      end
      object LabelCmdNeedTargetClassificationUnits: TLabel
        Left = 170
        Top = 225
        Width = 151
        Height = 13
        Caption = 'Need Target Classification Units'
      end
      object LabelCmdNeedTargetBaseNameUnits: TLabel
        Left = 168
        Top = 271
        Width = 145
        Height = 13
        Caption = 'Need Target Base Name Units'
      end
      object LabelCmdNeedChildrenBaseNameUnits: TLabel
        Left = 168
        Top = 324
        Width = 152
        Height = 13
        Caption = 'Need Children Base Name Units'
      end
      object LabelCmdParentIndex: TLabel
        Left = 168
        Top = 356
        Width = 84
        Height = 13
        Caption = 'Cmd Parent Index'
      end
      object LabelCmdPriority: TLabel
        Left = 168
        Top = 380
        Width = 55
        Height = 13
        Caption = 'Cmd Priority'
      end
      object LabelCmdHint: TLabel
        Left = 168
        Top = 412
        Width = 43
        Height = 13
        Caption = 'Cmd Hint'
      end
      object LabelCmdDescription: TLabel
        Left = 168
        Top = 439
        Width = 53
        Height = 13
        Caption = 'Description'
      end
      object LabelCmdHotKey: TLabel
        Left = 168
        Top = 467
        Width = 62
        Height = 13
        Caption = 'Cmd Hot Key'
      end
      object LabelCmdStateName: TLabel
        Left = 168
        Top = 491
        Width = 80
        Height = 13
        Caption = 'Cmd State Name'
      end
      object CheckBoxCmdsPropertyEnabled: TCheckBox
        Left = 0
        Top = 0
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxCmdsPropertyEnabledClick
      end
      object CheckBoxCmdsPropertyStatic: TCheckBox
        Left = 0
        Top = 16
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxCmdsPropertyStaticClick
      end
      object EditDefaultCmd: TEdit
        Left = 72
        Top = 32
        Width = 89
        Height = 21
        TabOrder = 2
        OnChange = EditDefaultCmdChange
      end
      object EditCmdName: TEdit
        Left = 280
        Top = 56
        Width = 121
        Height = 21
        ParentShowHint = False
        ShowHint = False
        TabOrder = 3
        OnChange = EditCmdNameChange
      end
      object EditCmdID: TEdit
        Left = 280
        Top = 80
        Width = 121
        Height = 21
        TabOrder = 4
        OnChange = EditCmdIDChange
      end
      object EditButtonName: TEdit
        Left = 280
        Top = 104
        Width = 121
        Height = 21
        TabOrder = 5
        OnChange = EditButtonNameChange
      end
      object CheckBoxCmdEnable: TCheckBox
        Left = 64
        Top = 128
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Cmd Enable'
        TabOrder = 6
        OnClick = CheckBoxCmdEnableClick
      end
      object CheckBoxCmdVisible: TCheckBox
        Left = 64
        Top = 144
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Cmd Visible'
        TabOrder = 7
        OnClick = CheckBoxCmdVisibleClick
      end
      object CheckBoxCmdNeedTargetFriendUnit: TCheckBox
        Left = 168
        Top = 163
        Width = 144
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Need Target Friend Unit'
        TabOrder = 8
        OnClick = CheckBoxCmdNeedTargetFriendUnitClick
      end
      object CheckBoxCmdNeedTargetEnemyUnit: TCheckBox
        Left = 168
        Top = 179
        Width = 144
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Need Target Enemy Unit'
        TabOrder = 9
        OnClick = CheckBoxCmdNeedTargetEnemyUnitClick
      end
      object CheckBoxCmdNeedTargetTerrain: TCheckBox
        Left = 320
        Top = 128
        Width = 144
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Need Target Terrain'
        TabOrder = 10
        OnClick = CheckBoxCmdNeedTargetTerrainClick
      end
      object CheckBoxCmdNeedTargetWater: TCheckBox
        Left = 320
        Top = 144
        Width = 144
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Need Target Water'
        TabOrder = 11
        OnClick = CheckBoxCmdNeedTargetWaterClick
      end
      object CheckBoxCmdNeedTargetSky: TCheckBox
        Left = 320
        Top = 160
        Width = 144
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Need Target Sky'
        TabOrder = 12
        OnClick = CheckBoxCmdNeedTargetSkyClick
      end
      object ListBoxCmdNeedTargetClassificationUnits: TListBox
        Left = 324
        Top = 212
        Width = 121
        Height = 41
        ItemHeight = 13
        TabOrder = 13
      end
      object ButtonCmdNeedTargetClassificationUnitsAdd: TButton
        Left = 452
        Top = 212
        Width = 49
        Height = 17
        Caption = 'Add'
        TabOrder = 14
        OnClick = ButtonCmdNeedTargetClassificationUnitsAddClick
      end
      object ButtonCmdNeedTargetClassificationUnitsRemove: TButton
        Left = 452
        Top = 236
        Width = 49
        Height = 17
        Caption = 'Remove'
        TabOrder = 15
        OnClick = ButtonCmdNeedTargetClassificationUnitsRemoveClick
      end
      object ListBoxCmdNeedTargetBaseNameUnits: TListBox
        Left = 324
        Top = 260
        Width = 121
        Height = 41
        ItemHeight = 13
        TabOrder = 16
      end
      object ButtonCmdNeedTargetBaseNameUnitsAdd: TButton
        Left = 452
        Top = 260
        Width = 49
        Height = 17
        Caption = 'Add'
        TabOrder = 17
        OnClick = ButtonCmdNeedTargetBaseNameUnitsAddClick
      end
      object ButtonCmdNeedTargetBaseNameUnitsRemove: TButton
        Left = 452
        Top = 284
        Width = 49
        Height = 17
        Caption = 'Remove'
        TabOrder = 18
        OnClick = ButtonCmdNeedTargetBaseNameUnitsRemoveClick
      end
      object ListBoxCmdNeedChildrenBaseNameUnits: TListBox
        Left = 324
        Top = 308
        Width = 121
        Height = 41
        ItemHeight = 13
        TabOrder = 19
      end
      object ButtonCmdNeedChildrenBaseNameUnitsAdd: TButton
        Left = 452
        Top = 308
        Width = 49
        Height = 17
        Caption = 'Add'
        TabOrder = 20
        OnClick = ButtonCmdNeedChildrenBaseNameUnitsAddClick
      end
      object ButtonCmdNeedChildrenBaseNameUnitsRemove: TButton
        Left = 452
        Top = 332
        Width = 49
        Height = 17
        Caption = 'Remove'
        TabOrder = 21
        OnClick = ButtonCmdNeedChildrenBaseNameUnitsRemoveClick
      end
      object EditCmdParentIndex: TEdit
        Left = 324
        Top = 356
        Width = 121
        Height = 21
        TabOrder = 22
        OnChange = EditCmdParentIndexChange
      end
      object EditCmdPriority: TEdit
        Left = 324
        Top = 380
        Width = 121
        Height = 21
        TabOrder = 23
        OnChange = EditCmdPriorityChange
      end
      object CheckBoxCmdHasChildren: TCheckBox
        Left = 320
        Top = 176
        Width = 144
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Cmd Has Children'
        TabOrder = 24
        OnClick = CheckBoxCmdHasChildrenClick
      end
      object MemoCmdHint: TMemo
        Left = 324
        Top = 404
        Width = 121
        Height = 25
        Lines.Strings = (
          '')
        TabOrder = 25
        OnChange = MemoCmdHintChange
      end
      object MemoCmdDescription: TMemo
        Left = 324
        Top = 432
        Width = 121
        Height = 25
        Lines.Strings = (
          '')
        TabOrder = 26
        OnChange = MemoCmdDescriptionChange
      end
      object EditCmdHotKey: TEdit
        Left = 324
        Top = 459
        Width = 121
        Height = 21
        TabOrder = 27
        OnChange = EditCmdHotKeyChange
      end
      object EditCmdStateName: TEdit
        Left = 324
        Top = 483
        Width = 121
        Height = 21
        TabOrder = 28
        OnChange = EditCmdStateNameChange
      end
      object ListBoxCmd: TListBox
        Left = 72
        Top = 64
        Width = 89
        Height = 57
        ItemHeight = 13
        TabOrder = 29
        OnClick = ListBoxCmdClick
      end
      object ButtonCmdAdd: TButton
        Left = 14
        Top = 80
        Width = 49
        Height = 16
        Caption = 'Add'
        TabOrder = 30
        OnClick = ButtonCmdAddClick
      end
      object ButtonCmdRemove: TButton
        Left = 15
        Top = 104
        Width = 49
        Height = 17
        Caption = 'Remove'
        TabOrder = 31
        OnClick = ButtonCmdRemoveClick
      end
      object CheckBoxCmdNeedTargetUnit: TCheckBox
        Left = 168
        Top = 129
        Width = 144
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Need Target Unit'
        TabOrder = 32
        OnClick = CheckBoxCmdNeedTargetUnitClick
      end
      object CheckBoxCmdNeedTargetPlayableUnit: TCheckBox
        Left = 168
        Top = 145
        Width = 144
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Need Target Playable Unit'
        TabOrder = 33
        OnClick = CheckBoxCmdNeedTargetPlayableUnitClick
      end
      object CheckBoxCmdsPropertyStateRun: TCheckBox
        Left = 320
        Top = 192
        Width = 144
        Height = 17
        Alignment = taLeftJustify
        Caption = 'State Run'
        TabOrder = 34
        OnClick = CheckBoxCmdsPropertyStateRunClick
      end
      object CheckBoxCmdNeedTargetArrowLine: TCheckBox
        Left = 472
        Top = 128
        Width = 137
        Height = 17
        Alignment = taLeftJustify
        BiDiMode = bdRightToLeftReadingOnly
        Caption = 'Need Target Arrow Line'
        ParentBiDiMode = False
        TabOrder = 35
        OnClick = CheckBoxCmdNeedTargetArrowLineClick
      end
      object CheckBoxCmdNeedTargetStretchLine: TCheckBox
        Left = 472
        Top = 144
        Width = 137
        Height = 17
        Alignment = taLeftJustify
        BiDiMode = bdRightToLeftReadingOnly
        Caption = 'Need Target Stretch Line'
        ParentBiDiMode = False
        TabOrder = 36
        OnClick = CheckBoxCmdNeedTargetStretchLineClick
      end
    end
    object SoundProperty: TTabSheet
      Caption = 'Sound Property'
      ImageIndex = 23
      object LabelSoundLibraryName: TLabel
        Left = 8
        Top = 72
        Width = 96
        Height = 13
        Caption = 'Sound Library Name'
      end
      object LabelSoundSourceName: TLabel
        Left = 8
        Top = 96
        Width = 93
        Height = 13
        Caption = 'SoundSourceName'
      end
      object LabelSoundRadius: TLabel
        Left = 8
        Top = 120
        Width = 64
        Height = 13
        Caption = 'SoundRadius'
      end
      object LabelSoundVolume: TLabel
        Left = 8
        Top = 144
        Width = 66
        Height = 13
        Caption = 'SoundVolume'
      end
      object EditSoundLibraryName: TEdit
        Left = 120
        Top = 72
        Width = 121
        Height = 21
        TabOrder = 0
        OnChange = EditSoundLibraryNameChange
      end
      object CheckBoxSoundPropertyEnabled: TCheckBox
        Left = 8
        Top = 16
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 2
        OnClick = CheckBoxSoundPropertyEnabledClick
      end
      object CheckBoxSoundPropertyStatic: TCheckBox
        Left = 8
        Top = 40
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxSoundPropertyStaticClick
      end
      object EditSoundSourceName: TEdit
        Left = 120
        Top = 96
        Width = 121
        Height = 21
        TabOrder = 3
        OnChange = EditSoundSourceNameChange
      end
      object EditSoundRadius: TEdit
        Left = 120
        Top = 120
        Width = 121
        Height = 21
        TabOrder = 4
        OnChange = EditSoundRadiusChange
      end
      object EditSoundVolume: TEdit
        Left = 120
        Top = 144
        Width = 121
        Height = 21
        TabOrder = 5
        OnChange = EditSoundVolumeChange
      end
    end
    object CollisionMeshProperty: TTabSheet
      Caption = 'CollisionMeshProperty'
      ImageIndex = 23
      object LabelPriority: TLabel
        Left = 291
        Top = 65
        Width = 31
        Height = 13
        Caption = 'Priority'
      end
      object LabelBoundingMode: TLabel
        Left = 11
        Top = 96
        Width = 72
        Height = 13
        Caption = 'BoundingMode'
      end
      object LabelBoundingData: TLabel
        Left = 11
        Top = 128
        Width = 68
        Height = 13
        Caption = 'BoundingData'
      end
      object LabelBoundingSpace: TLabel
        Left = 11
        Top = 160
        Width = 76
        Height = 13
        Caption = 'BoundingSpace'
      end
      object LabelCustomBoundingAABBMinX: TLabel
        Left = 12
        Top = 192
        Width = 132
        Height = 13
        Caption = 'CustomBoundingAABBMinX'
      end
      object LabelCustomBoundingAABBMinY: TLabel
        Left = 12
        Top = 216
        Width = 132
        Height = 13
        Caption = 'CustomBoundingAABBMinY'
      end
      object LabelCustomBoundingAABBMinZ: TLabel
        Left = 12
        Top = 240
        Width = 132
        Height = 13
        Caption = 'CustomBoundingAABBMinZ'
      end
      object LabelCustomBoundingAABBMaxX: TLabel
        Left = 292
        Top = 192
        Width = 135
        Height = 13
        Caption = 'CustomBoundingAABBMaxX'
      end
      object LabelCustomBoundingAABBMaxY: TLabel
        Left = 292
        Top = 216
        Width = 135
        Height = 13
        Caption = 'CustomBoundingAABBMaxY'
      end
      object LabelCustomBoundingAABBMaxZ: TLabel
        Left = 292
        Top = 240
        Width = 135
        Height = 13
        Caption = 'CustomBoundingAABBMaxZ'
      end
      object LabelCustomBoundingSphere: TLabel
        Left = 13
        Top = 264
        Width = 114
        Height = 13
        Caption = 'CustomBoundingSphere'
      end
      object LabelCollidedStateName: TLabel
        Left = 13
        Top = 304
        Width = 90
        Height = 13
        Caption = 'CollidedStateName'
      end
      object LabelUncollidedStateName: TLabel
        Left = 293
        Top = 304
        Width = 103
        Height = 13
        Caption = 'UncollidedStateName'
      end
      object LabelUncollideDeltaRadius: TLabel
        Left = 292
        Top = 264
        Width = 103
        Height = 13
        Caption = 'Uncollide Delta radius'
      end
      object LabelCIMass: TLabel
        Left = 16
        Top = 392
        Width = 35
        Height = 13
        Caption = 'CIMass'
      end
      object LabelCIIntersectRadius: TLabel
        Left = 16
        Top = 432
        Width = 84
        Height = 13
        Caption = 'CIIntersectRadius'
      end
      object LabelCIMaxDistKoef: TLabel
        Left = 16
        Top = 472
        Width = 70
        Height = 13
        Caption = 'CIMaxDistKoef'
      end
      object LabelCIDeltaStep: TLabel
        Left = 144
        Top = 352
        Width = 57
        Height = 13
        Caption = 'CIDeltaStep'
      end
      object LabelCIRotationSpeed: TLabel
        Left = 144
        Top = 392
        Width = 81
        Height = 13
        Caption = 'CIRotationSpeed'
      end
      object LabelCIStuckAngle: TLabel
        Left = 144
        Top = 432
        Width = 65
        Height = 13
        Caption = 'CIStuckAngle'
      end
      object LabelCIEpsilonAngle: TLabel
        Left = 144
        Top = 472
        Width = 71
        Height = 13
        Caption = 'CIEpsilonAngle'
      end
      object LabelCIEpsilonShift: TLabel
        Left = 272
        Top = 352
        Width = 65
        Height = 13
        Caption = 'CIEpsilonShift'
      end
      object LabelCIEpsilonMove: TLabel
        Left = 272
        Top = 392
        Width = 71
        Height = 13
        Caption = 'CIEpsilonMove'
      end
      object LabelCIDistExtPointEpsilon: TLabel
        Left = 272
        Top = 432
        Width = 101
        Height = 13
        Caption = 'CIDistExtPointEpsilon'
      end
      object LabelCIMaxCollideCounter: TLabel
        Left = 400
        Top = 352
        Width = 98
        Height = 13
        Caption = 'CIMaxCollideCounter'
      end
      object LabelCIAvoidPointMaxAngle: TLabel
        Left = 272
        Top = 472
        Width = 108
        Height = 13
        Caption = 'CIAvoidPointMaxAngle'
      end
      object CheckBoxCollisionMeshPropertyEnabled: TCheckBox
        Left = 8
        Top = 16
        Width = 105
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxCollisionMeshPropertyEnabledClick
      end
      object CheckBoxCollisionMeshPropertyStatic: TCheckBox
        Left = 8
        Top = 40
        Width = 105
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxCollisionMeshPropertyStaticClick
      end
      object CheckBoxDetection: TCheckBox
        Left = 8
        Top = 64
        Width = 105
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Detection'
        TabOrder = 2
        OnClick = CheckBoxDetectionClick
      end
      object CheckBoxRayCastIntersect: TCheckBox
        Left = 168
        Top = 64
        Width = 105
        Height = 17
        Alignment = taLeftJustify
        Caption = 'RayCastIntersect'
        TabOrder = 3
        OnClick = CheckBoxRayCastIntersectClick
      end
      object EditPriority: TEdit
        Left = 328
        Top = 57
        Width = 89
        Height = 21
        TabOrder = 4
        OnChange = EditPriorityChange
      end
      object ComboBoxBoundingMode: TComboBox
        Left = 96
        Top = 88
        Width = 177
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 5
        OnChange = ComboBoxBoundingModeChange
        Items.Strings = (
          'cbmAABB'
          'cbmSphere')
      end
      object ComboBoxBoundingData: TComboBox
        Left = 96
        Top = 120
        Width = 177
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 6
        OnChange = ComboBoxBoundingDataChange
        Items.Strings = (
          'cbdGeometry'
          'cbdCustom')
      end
      object ComboBoxBoundingSpace: TComboBox
        Left = 96
        Top = 152
        Width = 177
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 7
        OnChange = ComboBoxBoundingSpaceChange
        Items.Strings = (
          'cbsProj'
          'cbsAbs')
      end
      object EditCustomBoundingAABBMinX: TEdit
        Left = 152
        Top = 184
        Width = 121
        Height = 21
        TabOrder = 8
        OnChange = EditCustomBoundingAABBMinXChange
      end
      object EditCustomBoundingAABBMinY: TEdit
        Left = 152
        Top = 208
        Width = 121
        Height = 21
        TabOrder = 9
        OnChange = EditCustomBoundingAABBMinYChange
      end
      object EditCustomBoundingAABBMinZ: TEdit
        Left = 152
        Top = 232
        Width = 121
        Height = 21
        TabOrder = 10
        OnChange = EditCustomBoundingAABBMinZChange
      end
      object EditCustomBoundingAABBMaxX: TEdit
        Left = 432
        Top = 184
        Width = 121
        Height = 21
        TabOrder = 11
        OnChange = EditCustomBoundingAABBMaxXChange
      end
      object EditCustomBoundingAABBMaxY: TEdit
        Left = 432
        Top = 208
        Width = 121
        Height = 21
        TabOrder = 12
        OnChange = EditCustomBoundingAABBMaxYChange
      end
      object EditCustomBoundingAABBMaxZ: TEdit
        Left = 432
        Top = 232
        Width = 121
        Height = 21
        TabOrder = 13
        OnChange = EditCustomBoundingAABBMaxZChange
      end
      object EditCustomBoundingSphere: TEdit
        Left = 152
        Top = 260
        Width = 121
        Height = 21
        TabOrder = 14
        OnChange = EditCustomBoundingSphereChange
      end
      object EditCollidedStateName: TEdit
        Left = 152
        Top = 296
        Width = 121
        Height = 21
        TabOrder = 15
        OnChange = EditCollidedStateNameChange
      end
      object EditUncollidedStateName: TEdit
        Left = 432
        Top = 296
        Width = 121
        Height = 21
        TabOrder = 16
        OnChange = EditUncollidedStateNameChange
      end
      object CheckBoxUseCustAABBinSP: TCheckBox
        Left = 432
        Top = 54
        Width = 136
        Height = 16
        Alignment = taLeftJustify
        Caption = 'UseCustAABBinSP'
        TabOrder = 17
        OnClick = CheckBoxUseCustAABBinSPClick
      end
      object CheckBoxCollisionMeshUseCameraColl: TCheckBox
        Left = 432
        Top = 70
        Width = 136
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Use Camera Collision'
        TabOrder = 18
        OnClick = CheckBoxCollisionMeshUseCameraCollClick
      end
      object EditUncollideDeltaRadius: TEdit
        Left = 432
        Top = 260
        Width = 121
        Height = 21
        TabOrder = 19
        OnChange = EditUncollideDeltaRadiusChange
      end
      object CheckBoxCIEnabled: TCheckBox
        Left = 16
        Top = 352
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'CIEnabled'
        TabOrder = 20
        OnClick = CheckBoxCIEnabledClick
      end
      object CheckBoxCIMovable: TCheckBox
        Left = 16
        Top = 376
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'CIMovable'
        TabOrder = 21
        OnClick = CheckBoxCIMovableClick
      end
      object EditCIMass: TEdit
        Left = 16
        Top = 408
        Width = 121
        Height = 21
        TabOrder = 22
        OnChange = EditCIMassChange
      end
      object EditCIIntersectRadius: TEdit
        Left = 16
        Top = 448
        Width = 121
        Height = 21
        TabOrder = 23
        OnChange = EditCIIntersectRadiusChange
      end
      object EditCIMaxDistKoef: TEdit
        Left = 16
        Top = 488
        Width = 121
        Height = 21
        TabOrder = 24
        OnChange = EditCIMaxDistKoefChange
      end
      object EditCIDeltaStep: TEdit
        Left = 144
        Top = 368
        Width = 121
        Height = 21
        TabOrder = 25
        OnChange = EditCIDeltaStepChange
      end
      object EditCIRotationSpeed: TEdit
        Left = 144
        Top = 408
        Width = 121
        Height = 21
        TabOrder = 26
        OnChange = EditCIRotationSpeedChange
      end
      object EditCIStuckAngle: TEdit
        Left = 144
        Top = 448
        Width = 121
        Height = 21
        TabOrder = 27
        OnChange = EditCIStuckAngleChange
      end
      object EditCIEpsilonAngle: TEdit
        Left = 144
        Top = 488
        Width = 121
        Height = 21
        TabOrder = 28
        OnChange = EditCIEpsilonAngleChange
      end
      object EditCIEpsilonShift: TEdit
        Left = 272
        Top = 368
        Width = 121
        Height = 21
        TabOrder = 29
        OnChange = EditCIEpsilonShiftChange
      end
      object EditCIEpsilonMove: TEdit
        Left = 272
        Top = 408
        Width = 121
        Height = 21
        TabOrder = 30
        OnChange = EditCIEpsilonMoveChange
      end
      object EditCIDistExtPointEpsilon: TEdit
        Left = 272
        Top = 448
        Width = 121
        Height = 21
        TabOrder = 31
        OnChange = EditCIDistExtPointEpsilonChange
      end
      object EditCIMaxCollideCounter: TEdit
        Left = 400
        Top = 368
        Width = 121
        Height = 21
        TabOrder = 32
        OnChange = EditCIMaxCollideCounterChange
      end
      object EditCIAvoidPointMaxAngle: TEdit
        Left = 272
        Top = 488
        Width = 121
        Height = 21
        TabOrder = 33
        OnChange = EditCIAvoidPointMaxAngleChange
      end
      object CheckBoxCollisionMeshUseNoSPCull: TCheckBox
        Left = 432
        Top = 86
        Width = 136
        Height = 17
        Alignment = taLeftJustify
        Caption = 'UseNoSPCull'
        TabOrder = 34
        OnClick = CheckBoxCollisionMeshUseNoSPCullClick
      end
      object CheckBoxUseCustTransformed: TCheckBox
        Left = 432
        Top = 102
        Width = 136
        Height = 16
        Alignment = taLeftJustify
        Caption = 'UseCustTransformed'
        TabOrder = 35
        OnClick = CheckBoxUseCustTransformedClick
      end
    end
    object PFXProperty: TTabSheet
      Caption = 'PFX Property'
      ImageIndex = 24
      object LabelLibSourceID: TLabel
        Left = 8
        Top = 72
        Width = 59
        Height = 13
        Caption = 'LibSourceID'
      end
      object LabelLibSourceName: TLabel
        Left = 8
        Top = 96
        Width = 76
        Height = 13
        Caption = 'LibSourceName'
      end
      object LabelLibManagerName: TLabel
        Left = 8
        Top = 120
        Width = 84
        Height = 13
        Caption = 'LibManagerName'
      end
      object CheckBoxPFXPropertyEnabled: TCheckBox
        Left = 8
        Top = 16
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Enabled'
        TabOrder = 0
        OnClick = CheckBoxPFXPropertyEnabledClick
      end
      object CheckBoxPFXPropertyStatic: TCheckBox
        Left = 8
        Top = 40
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Static'
        TabOrder = 1
        OnClick = CheckBoxPFXPropertyStaticClick
      end
      object EditLibSourceID: TEdit
        Left = 120
        Top = 72
        Width = 121
        Height = 21
        TabOrder = 2
        OnChange = EditLibSourceIDChange
      end
      object EditLibSourceName: TEdit
        Left = 120
        Top = 96
        Width = 121
        Height = 21
        TabOrder = 3
        OnChange = EditLibSourceNameChange
      end
      object EditLibManagerName: TEdit
        Left = 120
        Top = 120
        Width = 121
        Height = 21
        TabOrder = 4
        OnChange = EditLibManagerNameChange
      end
      object CheckBoxPFXPropertyBehavioursStored: TCheckBox
        Left = 8
        Top = 152
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Behaviours'
        TabOrder = 5
        OnClick = CheckBoxPFXPropertyBehavioursStoredClick
      end
      object CheckBoxPFXPropertyEffectsStored: TCheckBox
        Left = 8
        Top = 176
        Width = 97
        Height = 17
        Alignment = taLeftJustify
        Caption = 'Effects'
        TabOrder = 6
        OnClick = CheckBoxPFXPropertyEffectsStoredClick
      end
    end
  end
  object OpenDialogObjectPropertyStateMachineLoadFromFile: TOpenDialog
    Filter = 'Plain text files (*.aix)|*.aix'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 708
    Top = 104
  end
  object ObjectPropertyMainMenu: TMainMenu
    Left = 612
    Top = 104
    object ObjectItemProperty: TMenuItem
      Caption = 'File'
      object ObjectItemPropertyOpenFile: TMenuItem
        Caption = 'Open'
        OnClick = ObjectItemPropertyOpenFileClick
      end
      object ObjectItemPropertySaveAs: TMenuItem
        Caption = 'Save as...'
        OnClick = ObjectItemPropertySaveAsClick
      end
    end
  end
  object OpenDialogProperty: TOpenDialog
    DefaultExt = 'prop'
    Filter = 'Plain text files (*.prop)|*.prop'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 644
    Top = 104
  end
  object SaveDialogProperty: TSaveDialog
    DefaultExt = 'prop'
    Filter = 'Plain text files (*.prop)|*.prop'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 676
    Top = 104
  end
end
