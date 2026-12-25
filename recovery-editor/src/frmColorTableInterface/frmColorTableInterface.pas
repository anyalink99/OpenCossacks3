unit frmColorTableInterface;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, Buttons,
  XColorTable, XDateTimeManager, XEnvironment;

type
  TColorTableInterfaceForm = class(TForm)
    R: TLabel;
    G: TLabel;
    B: TLabel;
    LabelA: TLabel;
    ButtonGlobalTime: TButton;
    EditR: TEdit;
    EditG: TEdit;
    EditB: TEdit;
    EditA: TEdit;
    UpDownR: TUpDown;
    UpDownG: TUpDown;
    UpDownB: TUpDown;
    UpDownA: TUpDown;
    ButtonSaveCurrent: TButton;
    ButtonSaveAll: TButton;
    ButtonColorCustom: TButton;
    ListBoxMonth: TListBox;
    ListBoxHour: TListBox;
    ListBoxType: TListBox;
    ColorDialogAll: TColorDialog;
    ButtonApply: TButton;
    LabelFogStart: TLabel;
    EditFogStart: TEdit;
    UpDownFogStart: TUpDown;
    EditFogEnd: TEdit;
    UpDownFogEnd: TUpDown;
    LabelFogEnd: TLabel;
    CheckBoxAutoUpdate: TCheckBox;
    SpeedButtonStayOnTop: TSpeedButton;
    LabelFogMode: TLabel;
    ComboBoxFogMode: TComboBox;
    LabelHFogStart: TLabel;
    EditHFogStart: TEdit;
    UpDownHFogStart: TUpDown;
    LabelHFogMode: TLabel;
    ComboBoxHFogMode: TComboBox;
    ButtonViewTable: TButton;
    ComboBoxCopyFromMonth: TComboBox;
    ButtonCopyFromMonth: TButton;
    ComboBoxTables: TComboBox;
    LabelFogDepthFactor: TLabel;
    EditFogDepthFactor: TEdit;
    LabelCurrentTable: TLabel;
    ButtonAddTable: TButton;
    ButtonDeleteTable: TButton;
    ButtonEditTable: TButton;
    ButtonSaveFull: TButton;
    ButtonSaveCurrentTable: TButton;
    ButtonCurrentLightToTable: TButton;
    ButtonGetSkyAmbToFog: TButton;
    EditFogExpDepthFactor: TEdit;
    LabelFogExpDepthFactor: TLabel;
    procedure ButtonColorCustomClick(Sender: TObject);
    procedure ButtonApplyClick(Sender: TObject);
    procedure ButtonGlobalTimeClick(Sender: TObject);
    procedure ButtonSaveCurrentClick(Sender: TObject);
    procedure ButtonSaveAllClick(Sender: TObject);
    procedure ListBoxTypeClick(Sender: TObject);
    procedure ListBoxHourClick(Sender: TObject);
    procedure ListBoxMonthClick(Sender: TObject);
    procedure EditRChange(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure ButtonViewTableClick(Sender: TObject);
    procedure ButtonCopyFromMonthClick(Sender: TObject);
    procedure ButtonAddTableClick(Sender: TObject);
    procedure ComboBoxTablesChange(Sender: TObject);
    procedure ButtonDeleteTableClick(Sender: TObject);
    procedure ButtonEditTableClick(Sender: TObject);
    procedure ButtonSaveFullClick(Sender: TObject);
    procedure ButtonCurrentLightToTableClick(Sender: TObject);
    procedure ButtonSaveCurrentTableClick(Sender: TObject);
    procedure ButtonGetSkyAmbToFogClick(Sender: TObject);
  private
    FEnvironment: TXEnvironment;
    procedure SetEnvironment(Value: TXEnvironment);
    function GetColorTableInterface: TXColorTableInterface;
    function GetDateTimeManager: TXDateTimeManager;
    function GetSelectedColorTableItem: TXColorTableItem;
  public
    procedure UpdateData;
  published
    property Environment: TXEnvironment read FEnvironment write SetEnvironment;
    property ColorTableInterface: TXColorTableInterface read GetColorTableInterface;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
    property SelectedColorTableItem: TXColorTableItem read GetSelectedColorTableItem;
  end;

procedure ReleaseColorTableIterfaceForm;
function ColorTableInterfaceForm: TColorTableInterfaceForm;

implementation

uses
  OSWScene, OSWTexture, frmColorTableViewer;

{$R *.dfm}

var
  vColorTableIterfaceForm: TColorTableInterfaceForm;

procedure ReleaseColorTableIterfaceForm;
begin
  if vColorTableIterfaceForm <> nil then
  begin
    vColorTableIterfaceForm.Free;
    vColorTableIterfaceForm := nil;
  end;
end;

function ColorTableInterfaceForm: TColorTableInterfaceForm;
begin
  if vColorTableIterfaceForm = nil then
    vColorTableIterfaceForm := TColorTableInterfaceForm.Create(nil);
  Result := vColorTableIterfaceForm;
end;

function TColorTableInterfaceForm.GetSelectedColorTableItem: TXColorTableItem;
begin
  if (ComboBoxTables.ItemIndex > 0) and (ComboBoxTables.ItemIndex < ComboBoxTables.Items.Count) then
    Result := ColorTableInterface.StaticTables[ComboBoxTables.ItemIndex - 1]
  else
    Result := ColorTableInterface.ColorTable[ListBoxMonth.ItemIndex].ColorTableItem[ListBoxHour.ItemIndex];
end;

procedure TColorTableInterfaceForm.ButtonColorCustomClick(Sender: TObject);
begin
  ColorDialogAll.Color := RGB(UpDownR.Position, UpDownG.Position, UpDownB.Position);
  if ColorDialogAll.Execute then
  begin
    UpDownR.Position := GetRValue(ColorDialogAll.Color);
    UpDownG.Position := GetGValue(ColorDialogAll.Color);
    UpDownB.Position := GetBValue(ColorDialogAll.Color);
  end;
end;

procedure TColorTableInterfaceForm.SetEnvironment(Value: TXEnvironment);
begin
  FEnvironment := Value;
end;

function TColorTableInterfaceForm.GetColorTableInterface: TXColorTableInterface;
begin
  if Environment <> nil then
    Result := Environment.ColorTableInterface
  else
    Result := nil;
end;

function TColorTableInterfaceForm.GetDateTimeManager: TXDateTimeManager;
begin
  if Environment <> nil then
    Result := Environment.DateTimeManager
  else
    Result := nil;
end;

procedure TColorTableInterfaceForm.UpdateData;
var
  I: Integer;
  Color: TColorVector4b;
begin
  case ListBoxType.ItemIndex of
    0: Color := SelectedColorTableItem.SkyDomeTop;
    1: Color := SelectedColorTableItem.SkyDomeHorizon;
    2: Color := SelectedColorTableItem.Fog;
    3: Color := SelectedColorTableItem.Ambient;
    4: Color := SelectedColorTableItem.CloudFogColor;
    5: Color := SelectedColorTableItem.CloudColor;
    6: Color := SelectedColorTableItem.LSAmbient;
    7: Color := SelectedColorTableItem.LSDiffuse;
    8: Color := SelectedColorTableItem.LSSpecular;
    9: Color := SelectedColorTableItem.MoonAmbient;
    10: Color := SelectedColorTableItem.MoonDiffuse;
    11: Color := SelectedColorTableItem.MoonSpecular;
    12: Color := SelectedColorTableItem.ShadowBlendingDiffuse;
    13: Color := SelectedColorTableItem.FogBack;
    14: Color := SelectedColorTableItem.CloudFogBackColor;
  end;
  EditR.OnChange := nil;
  UpDownR.Position := Color[0];
  EditR.OnChange := EditRChange;
  EditG.OnChange := nil;
  UpDownG.Position := Color[1];
  EditG.OnChange := EditRChange;
  EditB.OnChange := nil;
  UpDownB.Position := Color[2];
  EditB.OnChange := EditRChange;
  EditA.OnChange := nil;
  UpDownA.Position := Color[3];
  EditA.OnChange := EditRChange;
  EditFogStart.OnChange := nil;
  UpDownFogStart.Position := SelectedColorTableItem.FogStart;
  EditFogStart.OnChange := EditRChange;
  EditFogEnd.OnChange := nil;
  UpDownFogEnd.Position := SelectedColorTableItem.FogEnd;
  EditFogEnd.OnChange := EditRChange;
  ComboBoxFogMode.OnChange := nil;
  ComboBoxFogMode.ItemIndex := Ord(SelectedColorTableItem.FogMode);
  ComboBoxFogMode.OnChange := EditRChange;
  EditHFogStart.OnChange := nil;
  UpDownHFogStart.Position := SelectedColorTableItem.HFogStart;
  EditHFogStart.OnChange := EditRChange;
  ComboBoxHFogMode.OnChange := nil;
  ComboBoxHFogMode.ItemIndex := Ord(SelectedColorTableItem.HFogMode);
  ComboBoxHFogMode.OnChange := EditRChange;
  EditFogDepthFactor.OnChange := nil;
  EditFogDepthFactor.Text := FloatToStr(SelectedColorTableItem.FogDepthFactor);
  EditFogDepthFactor.OnChange := EditRChange;
  EditFogExpDepthFactor.OnChange := nil;
  EditFogExpDepthFactor.Text := FloatToStr(SelectedColorTableItem.FogExpDepthFactor);
  EditFogExpDepthFactor.OnChange := EditRChange;
  ComboBoxTables.Items.Clear;
  ComboBoxTables.Items.Add('');
  for I := 0 to ColorTableInterface.StaticTables.Count - 1 do
    ComboBoxTables.Items.Add(ColorTableInterface.StaticTables[I].Name);
  ComboBoxTables.ItemIndex := ColorTableInterface.CurrTableInd + 1;
end;

procedure TColorTableInterfaceForm.ButtonApplyClick(Sender: TObject);
var
  I, J, K: Integer;
  Color: TColorVector4b;
begin
  if ColorTableInterface <> nil then
  begin
    Color := VectorFill(UpDownR.Position, UpDownG.Position, UpDownB.Position, UpDownA.Position);
    if (ComboBoxTables.ItemIndex > 0) and (ComboBoxTables.ItemIndex < ComboBoxTables.Items.Count) then
    begin
      for K := 0 to ListBoxType.Count - 1 do
        if ListBoxType.Selected[K] then
          case K of
            0: SelectedColorTableItem.SkyDomeTop := Color;
            1: SelectedColorTableItem.SkyDomeHorizon := Color;
            2: SelectedColorTableItem.Fog := Color;
            3: SelectedColorTableItem.Ambient := Color;
            4: SelectedColorTableItem.CloudFogColor := Color;
            5: SelectedColorTableItem.CloudColor := Color;
            6: SelectedColorTableItem.LSAmbient := Color;
            7: SelectedColorTableItem.LSDiffuse := Color;
            8: SelectedColorTableItem.LSSpecular := Color;
            9: SelectedColorTableItem.MoonAmbient := Color;
            10: SelectedColorTableItem.MoonDiffuse := Color;
            11: SelectedColorTableItem.MoonSpecular := Color;
            12: SelectedColorTableItem.ShadowBlendingDiffuse := Color;
            13: SelectedColorTableItem.FogBack := Color;
            14: SelectedColorTableItem.CloudFogBackColor := Color;
          end;
      SelectedColorTableItem.FogStart := UpDownFogStart.Position;
      SelectedColorTableItem.FogEnd := UpDownFogEnd.Position;
      SelectedColorTableItem.FogMode := TFogMode(ComboBoxFogMode.ItemIndex);
      SelectedColorTableItem.HFogStart := UpDownHFogStart.Position;
      SelectedColorTableItem.HFogMode := TFogMode(ComboBoxHFogMode.ItemIndex);
      SelectedColorTableItem.FogDepthFactor := StrToFloatDef(EditFogDepthFactor.Text, 1);
      SelectedColorTableItem.FogExpDepthFactor := StrToFloatDef(EditFogExpDepthFactor.Text, 1);
    end
    else
      for I := 0 to ListBoxMonth.Count - 1 do
        if ListBoxMonth.Selected[I] then
          for J := 0 to ListBoxHour.Count - 1 do
            if ListBoxHour.Selected[J] then
            begin
              for K := 0 to ListBoxType.Count - 1 do
                if ListBoxType.Selected[K] then
                  case K of
                    0: ColorTableInterface.ColorTable[I].ColorTableItem[J].SkyDomeTop := Color;
                    1: ColorTableInterface.ColorTable[I].ColorTableItem[J].SkyDomeHorizon := Color;
                    2: ColorTableInterface.ColorTable[I].ColorTableItem[J].Fog := Color;
                    3: ColorTableInterface.ColorTable[I].ColorTableItem[J].Ambient := Color;
                    4: ColorTableInterface.ColorTable[I].ColorTableItem[J].CloudFogColor := Color;
                    5: ColorTableInterface.ColorTable[I].ColorTableItem[J].CloudColor := Color;
                    6: ColorTableInterface.ColorTable[I].ColorTableItem[J].LSAmbient := Color;
                    7: ColorTableInterface.ColorTable[I].ColorTableItem[J].LSDiffuse := Color;
                    8: ColorTableInterface.ColorTable[I].ColorTableItem[J].LSSpecular := Color;
                    9: ColorTableInterface.ColorTable[I].ColorTableItem[J].MoonAmbient := Color;
                    10: ColorTableInterface.ColorTable[I].ColorTableItem[J].MoonDiffuse := Color;
                    11: ColorTableInterface.ColorTable[I].ColorTableItem[J].MoonSpecular := Color;
                    12: ColorTableInterface.ColorTable[I].ColorTableItem[J].ShadowBlendingDiffuse := Color;
                    13: ColorTableInterface.ColorTable[I].ColorTableItem[J].FogBack := Color;
                    14: ColorTableInterface.ColorTable[I].ColorTableItem[J].CloudFogBackColor := Color;
                  end;
              ColorTableInterface.ColorTable[I].ColorTableItem[J].FogStart := UpDownFogStart.Position;
              ColorTableInterface.ColorTable[I].ColorTableItem[J].FogEnd := UpDownFogEnd.Position;
              ColorTableInterface.ColorTable[I].ColorTableItem[J].FogMode := TFogMode(ComboBoxFogMode.ItemIndex);
              ColorTableInterface.ColorTable[I].ColorTableItem[J].HFogStart := UpDownHFogStart.Position;
              ColorTableInterface.ColorTable[I].ColorTableItem[J].HFogMode := TFogMode(ComboBoxHFogMode.ItemIndex);
              ColorTableInterface.ColorTable[I].ColorTableItem[J].FogDepthFactor :=
                StrToFloatDef(EditFogDepthFactor.Text, 1);
              ColorTableInterface.ColorTable[I].ColorTableItem[J].FogExpDepthFactor :=
                StrToFloatDef(EditFogExpDepthFactor.Text, 1);
            end;
  end;
end;

procedure TColorTableInterfaceForm.ButtonGlobalTimeClick(Sender: TObject);
begin
  if DateTimeManager <> nil then
  begin
    ListBoxMonth.ClearSelection;
    ListBoxMonth.Selected[DateTimeManager.Month - 1] := True;
    ListBoxHour.ClearSelection;
    ListBoxHour.Selected[DateTimeManager.Hour] := True;
    UpdateData;
  end;
end;

procedure TColorTableInterfaceForm.ButtonSaveCurrentClick(Sender: TObject);
var
  I: Integer;
begin
  if ColorTableInterface <> nil then
  begin
    for I := 0 to ListBoxMonth.Count - 1 do
    begin
      if ListBoxMonth.Selected[I] then
        ColorTableInterface.ColorTable[I].SaveToFile(ColorTableInterface.ColorTable[I].Name);
    end;
  end;
end;

procedure TColorTableInterfaceForm.ButtonSaveAllClick(Sender: TObject);
var
  I: Integer;
begin
  if ColorTableInterface <> nil then
  begin
    for I := 0 to ListBoxMonth.Count - 1 do
      ColorTableInterface.ColorTable[I].SaveToFile(ColorTableInterface.ColorTable[I].Name);
  end;
end;

procedure TColorTableInterfaceForm.ListBoxTypeClick(Sender: TObject);
begin
  UpdateData;
end;

procedure TColorTableInterfaceForm.ListBoxHourClick(Sender: TObject);
begin
  UpdateData;
end;

procedure TColorTableInterfaceForm.ListBoxMonthClick(Sender: TObject);
begin
  UpdateData;
end;

procedure TColorTableInterfaceForm.EditRChange(Sender: TObject);
var
  I, J, K: Integer;
  Color: TColorVector4b;
begin
  if CheckBoxAutoUpdate.Checked and (ColorTableInterface <> nil) then
  begin
    Color := VectorFill(UpDownR.Position, UpDownG.Position, UpDownB.Position, UpDownA.Position);
    if (ComboBoxTables.ItemIndex > 0) and (ComboBoxTables.ItemIndex < ComboBoxTables.Items.Count) then
    begin
      for K := 0 to ListBoxType.Count - 1 do
        if ListBoxType.Selected[K] then
          case K of
            0: SelectedColorTableItem.SkyDomeTop := Color;
            1: SelectedColorTableItem.SkyDomeHorizon := Color;
            2: SelectedColorTableItem.Fog := Color;
            3: SelectedColorTableItem.Ambient := Color;
            4: SelectedColorTableItem.CloudFogColor := Color;
            5: SelectedColorTableItem.CloudColor := Color;
            6: SelectedColorTableItem.LSAmbient := Color;
            7: SelectedColorTableItem.LSDiffuse := Color;
            8: SelectedColorTableItem.LSSpecular := Color;
            9: SelectedColorTableItem.MoonAmbient := Color;
            10: SelectedColorTableItem.MoonDiffuse := Color;
            11: SelectedColorTableItem.MoonSpecular := Color;
            12: SelectedColorTableItem.ShadowBlendingDiffuse := Color;
            13: SelectedColorTableItem.FogBack := Color;
            14: SelectedColorTableItem.CloudFogBackColor := Color;
          end;
      SelectedColorTableItem.FogStart := UpDownFogStart.Position;
      SelectedColorTableItem.FogEnd := UpDownFogEnd.Position;
      SelectedColorTableItem.FogMode := TFogMode(ComboBoxFogMode.ItemIndex);
      SelectedColorTableItem.HFogStart := UpDownHFogStart.Position;
      SelectedColorTableItem.HFogMode := TFogMode(ComboBoxHFogMode.ItemIndex);
      SelectedColorTableItem.FogDepthFactor := StrToFloatDef(EditFogDepthFactor.Text, 1);
      SelectedColorTableItem.FogExpDepthFactor := StrToFloatDef(EditFogExpDepthFactor.Text, 1);
    end
    else
      for I := 0 to ListBoxMonth.Count - 1 do
        if ListBoxMonth.Selected[I] then
          for J := 0 to ListBoxHour.Count - 1 do
            if ListBoxHour.Selected[J] then
            begin
              for K := 0 to ListBoxType.Count - 1 do
                if ListBoxType.Selected[K] then
                  case K of
                    0: ColorTableInterface.ColorTable[I].ColorTableItem[J].SkyDomeTop := Color;
                    1: ColorTableInterface.ColorTable[I].ColorTableItem[J].SkyDomeHorizon := Color;
                    2: ColorTableInterface.ColorTable[I].ColorTableItem[J].Fog := Color;
                    3: ColorTableInterface.ColorTable[I].ColorTableItem[J].Ambient := Color;
                    4: ColorTableInterface.ColorTable[I].ColorTableItem[J].CloudFogColor := Color;
                    5: ColorTableInterface.ColorTable[I].ColorTableItem[J].CloudColor := Color;
                    6: ColorTableInterface.ColorTable[I].ColorTableItem[J].LSAmbient := Color;
                    7: ColorTableInterface.ColorTable[I].ColorTableItem[J].LSDiffuse := Color;
                    8: ColorTableInterface.ColorTable[I].ColorTableItem[J].LSSpecular := Color;
                    9: ColorTableInterface.ColorTable[I].ColorTableItem[J].MoonAmbient := Color;
                    10: ColorTableInterface.ColorTable[I].ColorTableItem[J].MoonDiffuse := Color;
                    11: ColorTableInterface.ColorTable[I].ColorTableItem[J].MoonSpecular := Color;
                    12: ColorTableInterface.ColorTable[I].ColorTableItem[J].ShadowBlendingDiffuse := Color;
                    13: ColorTableInterface.ColorTable[I].ColorTableItem[J].FogBack := Color;
                    14: ColorTableInterface.ColorTable[I].ColorTableItem[J].CloudFogBackColor := Color;
                  end;
              ColorTableInterface.ColorTable[I].ColorTableItem[J].FogStart := UpDownFogStart.Position;
              ColorTableInterface.ColorTable[I].ColorTableItem[J].FogEnd := UpDownFogEnd.Position;
              ColorTableInterface.ColorTable[I].ColorTableItem[J].FogMode := TFogMode(ComboBoxFogMode.ItemIndex);
              ColorTableInterface.ColorTable[I].ColorTableItem[J].HFogStart := UpDownHFogStart.Position;
              ColorTableInterface.ColorTable[I].ColorTableItem[J].HFogMode := TFogMode(ComboBoxHFogMode.ItemIndex);
              ColorTableInterface.ColorTable[I].ColorTableItem[J].FogDepthFactor :=
                StrToFloatDef(EditFogDepthFactor.Text, 1);
              ColorTableInterface.ColorTable[I].ColorTableItem[J].FogExpDepthFactor :=
                StrToFloatDef(EditFogExpDepthFactor.Text, 1);
            end;
  end;
end;

procedure TColorTableInterfaceForm.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then
    FormStyle := fsStayOnTop
  else
    FormStyle := fsNormal;
end;

procedure TColorTableInterfaceForm.ButtonViewTableClick(Sender: TObject);
begin
  FormColorTableViewer.ColorTableInterface := ColorTableInterface;
  FormColorTableViewer.FormParent := Self;
  FormColorTableViewer.Show;
end;

procedure TColorTableInterfaceForm.ButtonCopyFromMonthClick(Sender: TObject);
var
  I, J, K, Month, Hour: Integer;
  Item: TXColorTableItem;
begin
  if ColorTableInterface <> nil then
  begin
    if (ComboBoxTables.ItemIndex > 0) and (ComboBoxTables.ItemIndex < ComboBoxTables.Items.Count) then
    begin
      Month := ListBoxMonth.ItemIndex;
      Hour := ListBoxHour.ItemIndex;
      if (Month >= 0) and (Hour >= 0) then
        Item := ColorTableInterface.ColorTable[Month].ColorTableItem[Hour]
      else
        Item := nil;
      if Item <> nil then
        for K := 0 to ListBoxType.Count - 1 do
          if ListBoxType.Selected[K] then
            case K of
              0: SelectedColorTableItem.SkyDomeTop := Item.SkyDomeTop;
              1: SelectedColorTableItem.SkyDomeHorizon := Item.SkyDomeHorizon;
              2: SelectedColorTableItem.Fog := Item.Fog;
              3: SelectedColorTableItem.Ambient := Item.Ambient;
              4: SelectedColorTableItem.CloudFogColor := Item.CloudFogColor;
              5: SelectedColorTableItem.CloudColor := Item.CloudColor;
              6: SelectedColorTableItem.LSAmbient := Item.LSAmbient;
              7: SelectedColorTableItem.LSDiffuse := Item.LSDiffuse;
              8: SelectedColorTableItem.LSSpecular := Item.LSSpecular;
              9: SelectedColorTableItem.MoonAmbient := Item.MoonAmbient;
              10: SelectedColorTableItem.MoonDiffuse := Item.MoonDiffuse;
              11: SelectedColorTableItem.MoonSpecular := Item.MoonSpecular;
              12: SelectedColorTableItem.ShadowBlendingDiffuse := Item.ShadowBlendingDiffuse;
              13: SelectedColorTableItem.FogBack := Item.FogBack;
              14: SelectedColorTableItem.CloudFogBackColor := Item.CloudFogBackColor;
            end;
    end
    else
    begin
      Month := ComboBoxCopyFromMonth.ItemIndex;
      for I := 0 to ListBoxMonth.Count - 1 do
        if ListBoxMonth.Selected[I] then
          for J := 0 to ListBoxHour.Count - 1 do
            if ListBoxHour.Selected[J] then
              for K := 0 to ListBoxType.Count - 1 do
                if ListBoxType.Selected[K] then
                  case K of
                    0: ColorTableInterface.ColorTable[I].ColorTableItem[J].SkyDomeTop :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].SkyDomeTop;
                    1: ColorTableInterface.ColorTable[I].ColorTableItem[J].SkyDomeHorizon :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].SkyDomeHorizon;
                    2: ColorTableInterface.ColorTable[I].ColorTableItem[J].Fog :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].Fog;
                    3: ColorTableInterface.ColorTable[I].ColorTableItem[J].Ambient :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].Ambient;
                    4: ColorTableInterface.ColorTable[I].ColorTableItem[J].CloudFogColor :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].CloudFogColor;
                    5: ColorTableInterface.ColorTable[I].ColorTableItem[J].CloudColor :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].CloudColor;
                    6: ColorTableInterface.ColorTable[I].ColorTableItem[J].LSAmbient :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].LSAmbient;
                    7: ColorTableInterface.ColorTable[I].ColorTableItem[J].LSDiffuse :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].LSDiffuse;
                    8: ColorTableInterface.ColorTable[I].ColorTableItem[J].LSSpecular :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].LSSpecular;
                    9: ColorTableInterface.ColorTable[I].ColorTableItem[J].MoonAmbient :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].MoonAmbient;
                    10: ColorTableInterface.ColorTable[I].ColorTableItem[J].MoonDiffuse :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].MoonDiffuse;
                    11: ColorTableInterface.ColorTable[I].ColorTableItem[J].MoonSpecular :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].MoonSpecular;
                    12: ColorTableInterface.ColorTable[I].ColorTableItem[J].ShadowBlendingDiffuse :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].ShadowBlendingDiffuse;
                    13: ColorTableInterface.ColorTable[I].ColorTableItem[J].FogBack :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].FogBack;
                    14: ColorTableInterface.ColorTable[I].ColorTableItem[J].CloudFogBackColor :=
                        ColorTableInterface.ColorTable[Month].ColorTableItem[J].CloudFogBackColor;
                  end;
    end;
  end;
end;

procedure TColorTableInterfaceForm.ButtonAddTableClick(Sender: TObject);
var
  S: string;
begin
  if ColorTableInterface <> nil then
  begin
    S := 'StaticTable' + IntToStr(ColorTableInterface.StaticTables.Count);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ColorTableInterface.StaticTables.Add;
      ColorTableInterface.StaticTables[ColorTableInterface.StaticTables.Count - 1].Name := S;
      UpdateData;
    end;
  end;
end;

procedure TColorTableInterfaceForm.ComboBoxTablesChange(Sender: TObject);
begin
  if ColorTableInterface <> nil then
  begin
    ColorTableInterface.CurrTableInd := ComboBoxTables.ItemIndex - 1;
    UpdateData;
  end;
end;

procedure TColorTableInterfaceForm.ButtonDeleteTableClick(Sender: TObject);
begin
  if (ColorTableInterface <> nil) and (SelectedColorTableItem <> nil) then
  begin
    ColorTableInterface.StaticTables.Delete(ColorTableInterface.CurrTableInd);
    ColorTableInterface.CurrTableInd := -1;
    UpdateData;
  end;
end;

procedure TColorTableInterfaceForm.ButtonEditTableClick(Sender: TObject);
var
  S: string;
begin
  if (ColorTableInterface <> nil) and (SelectedColorTableItem <> nil) then
  begin
    S := SelectedColorTableItem.Name;
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      SelectedColorTableItem.Name := S;
      UpdateData;
    end;
  end;
end;

procedure TColorTableInterfaceForm.ButtonSaveFullClick(Sender: TObject);
begin
  if ColorTableInterface <> nil then
    ColorTableInterface.SaveToFile(ColorTableInterface.FileName);
end;

procedure TColorTableInterfaceForm.ButtonCurrentLightToTableClick(Sender: TObject);
var
  Index: Integer;
  S: string;
  Item: TXColorTableItem;
begin
  if ColorTableInterface <> nil then
  begin
    S := '';
    if InputQuery('Input Table Name', 'Name', S) then
    begin
      Index := ColorTableInterface.StaticTables.GetIndexByName(S);
      if (Index >= 0) and (Index < ColorTableInterface.StaticTables.Count) then
      begin
        Item := ColorTableInterface.StaticTables[Index];
        Item.SkyDomeTop := CvTOCv4b(ColorTableInterface.SkyDomeTop);
        Item.SkyDomeHorizon := CvTOCv4b(ColorTableInterface.SkyDomeHorizon);
        Item.Fog := CvTOCv4b(ColorTableInterface.Fog);
        Item.Ambient := CvTOCv4b(ColorTableInterface.Ambient);
        Item.CloudFogColor := CvTOCv4b(ColorTableInterface.CloudFogColor);
        Item.CloudColor := CvTOCv4b(ColorTableInterface.CloudColor);
        Item.LSAmbient := CvTOCv4b(ColorTableInterface.LSAmbient);
        Item.LSDiffuse := CvTOCv4b(ColorTableInterface.LSDiffuse);
        Item.LSSpecular := CvTOCv4b(ColorTableInterface.LSSpecular);
        Item.MoonAmbient := CvTOCv4b(ColorTableInterface.MoonAmbient);
        Item.MoonDiffuse := CvTOCv4b(ColorTableInterface.MoonDiffuse);
        Item.MoonSpecular := CvTOCv4b(ColorTableInterface.MoonSpecular);
        Item.ShadowBlendingDiffuse := CvTOCv4b(ColorTableInterface.ShadowBlendingDiffuse);
        Item.FogStart := Round(ColorTableInterface.FogStart);
        Item.FogEnd := Round(ColorTableInterface.FogEnd);
        Item.FogMode := ColorTableInterface.FogMode;
        Item.HFogStart := Round(ColorTableInterface.HFogStart);
        Item.HFogMode := ColorTableInterface.HFogMode;
        Item.FogDepthFactor := ColorTableInterface.FogDepthFactor;
        Item.FogExpDepthFactor := ColorTableInterface.FogExpDepthFactor;
        Item.FogBack := CvTOCv4b(ColorTableInterface.FogBack);
        Item.CloudFogBackColor := CvTOCv4b(ColorTableInterface.CloudFogBackColor);
        Item.SpaceHeightScale := ColorTableInterface.SpaceHeightScale;
        UpdateData;
      end;
    end;
  end;
end;

procedure TColorTableInterfaceForm.ButtonSaveCurrentTableClick(Sender: TObject);
begin
  if ColorTableInterface <> nil then
    ColorTableInterface.SaveToFile(ColorTableInterface.FileName);
end;

procedure TColorTableInterfaceForm.ButtonGetSkyAmbToFogClick(Sender: TObject);
var
  LibMaterial: TOSWLibMaterial;
begin
  if ColorTableInterface <> nil then
  begin
    LibMaterial := Environment.SkyDome.Material.LibMaterial;
    if (LibMaterial <> nil) and (LibMaterial.Tag = 1) then
      with LibMaterial.Material do
      begin
        SelectedColorTableItem.Fog := CvTOCv4b(FrontProperties.Ambient.Color);
        SelectedColorTableItem.FogBack := CvTOCv4b(BackProperties.Ambient.Color);
      end;
  end;
end;

initialization

finalization
  ReleaseColorTableIterfaceForm;

end.
