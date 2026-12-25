object FormObjectCollection: TFormObjectCollection
  Left = 269
  Top = 21
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'FormObjectCollection'
  ClientHeight = 677
  ClientWidth = 506
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenuObjectCollcetion
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 13
  object StringGridObjectCollection: TStringGrid
    Left = 0
    Top = 23
    Width = 506
    Height = 654
    Align = alClient
    ColCount = 3
    DefaultColWidth = 140
    DefaultRowHeight = 20
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSizing, goRowSelect]
    ScrollBars = ssVertical
    TabOrder = 0
    OnClick = StringGridObjectCollectionClick
    ColWidths = (
      140
      220
      140)
  end
  object PanelTop: TPanel
    Left = 0
    Top = 0
    Width = 506
    Height = 23
    Align = alTop
    TabOrder = 1
    object SpeedButtonObjectCollectionItemAdd: TSpeedButton
      Left = 2
      Top = 2
      Width = 58
      Height = 19
      Caption = 'Add'
      OnClick = SpeedButtonObjectCollectionItemAddClick
    end
    object SpeedButtonObjectCollectionItemRemove: TSpeedButton
      Left = 63
      Top = 2
      Width = 58
      Height = 19
      Caption = 'Remove'
      OnClick = SpeedButtonObjectCollectionItemRemoveClick
    end
    object SpeedButtonObjectCollectionItemEditProperties: TSpeedButton
      Left = 124
      Top = 2
      Width = 58
      Height = 19
      Caption = 'Properties'
      OnClick = SpeedButtonObjectCollectionItemEditPropertiesClick
    end
    object SpeedButtonObjectCollectionItemEditLodActor: TSpeedButton
      Left = 185
      Top = 2
      Width = 58
      Height = 19
      Caption = 'LodActor'
      OnClick = SpeedButtonObjectCollectionItemEditLodActorClick
    end
  end
  object MainMenuObjectCollcetion: TMainMenu
    Left = 8
    Top = 96
    object ObjectCollcetionFile: TMenuItem
      Caption = 'File'
      object ObjectCollcetionOpen: TMenuItem
        Caption = 'Open'
        OnClick = ObjectCollcetionOpenClick
      end
      object ObjectCollcetionSaveAs: TMenuItem
        Caption = 'Save as...'
        OnClick = ObjectCollcetionSaveAsClick
      end
    end
    object ObjectCollcetionSearch: TMenuItem
      Caption = 'Search'
      object ObjectCollcetionSearchRaceName: TMenuItem
        Caption = 'Race Name'
        OnClick = ObjectCollcetionSearchRaceNameClick
      end
      object ObjectCollcetionSearchBaseName: TMenuItem
        Caption = 'Base Name'
        OnClick = ObjectCollcetionSearchBaseNameClick
      end
    end
  end
  object OpenDialogObjectCollection: TOpenDialog
    DefaultExt = 'objectcollection'
    Filter = 'Plain text files (*.objectcollection)|*.objectcollection'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 40
    Top = 96
  end
  object SaveDialogObjectCollection: TSaveDialog
    DefaultExt = 'objectcollection'
    Filter = 'Plain text files (*.objectcollection)|*.objectcollection'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 72
    Top = 96
  end
end
