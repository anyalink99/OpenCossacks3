object FramePFXTraceParticlePreset: TFramePFXTraceParticlePreset
  Left = 0
  Top = 0
  Width = 574
  Height = 131
  TabOrder = 0
  object LabelMatTileLength: TLabel
    Left = 306
    Top = 31
    Width = 68
    Height = 13
    Caption = 'MatTileLength'
  end
  object LabelWaveLength: TLabel
    Left = 306
    Top = 84
    Width = 62
    Height = 13
    Caption = 'WaveLength'
  end
  object LabelTraceSize: TLabel
    Left = 306
    Top = 57
    Width = 48
    Height = 13
    Caption = 'TraceSize'
  end
  object LabelAmplitude: TLabel
    Left = 306
    Top = 111
    Width = 46
    Height = 13
    Caption = 'Amplitude'
  end
  object LabelLifeTime: TLabel
    Left = 306
    Top = 7
    Width = 40
    Height = 13
    Caption = 'LifeTime'
  end
  object LabelRotation: TLabel
    Left = 8
    Top = 109
    Width = 40
    Height = 13
    Caption = 'Rotation'
  end
  object LabelScaleRotation: TLabel
    Left = 136
    Top = 109
    Width = 47
    Height = 13
    Caption = 'Scale Rot'
  end
  object EditMatTileLength: TEdit
    Left = 412
    Top = 27
    Width = 158
    Height = 21
    TabOrder = 0
    Text = 'EditMatTileLength'
    OnChange = EditChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditWaveLength: TEdit
    Left = 412
    Top = 80
    Width = 158
    Height = 21
    TabOrder = 1
    Text = 'EditWaveLength'
    OnChange = EditChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditTraceSize: TEdit
    Left = 412
    Top = 53
    Width = 158
    Height = 21
    TabOrder = 2
    Text = 'EditTraceSize'
    OnChange = EditChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditAmplitude: TEdit
    Left = 412
    Top = 107
    Width = 158
    Height = 21
    TabOrder = 3
    Text = 'EditAmplitude'
    OnChange = EditChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditLifeTime: TEdit
    Left = 412
    Top = 3
    Width = 158
    Height = 21
    TabOrder = 4
    Text = 'EditLifeTime'
    OnChange = EditChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditRotation: TEdit
    Left = 56
    Top = 105
    Width = 73
    Height = 21
    TabOrder = 6
    Text = 'EditRotation'
    OnChange = EditChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditScaleRotation: TEdit
    Left = 192
    Top = 105
    Width = 73
    Height = 21
    TabOrder = 5
    Text = 'EditScaleRotation'
    OnChange = EditChange
    OnKeyPress = EditFloatKeyPress
  end
end
