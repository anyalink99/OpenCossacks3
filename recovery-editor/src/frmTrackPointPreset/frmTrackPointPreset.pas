unit frmTrackPointPreset;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, Menus,
  XTrackPointPreset;

type
  TFormTrackPointPreset = class(TForm)
    ListBoxMoves: TListBox;
    GroupBoxAnimations: TGroupBox;
    CBoxAnimationMoveCycle: TComboBox;
    LabelAnimationMoveCycle: TLabel;
    CBoxAnimationMoveStart: TComboBox;
    LabelAnimationMoveStart: TLabel;
    CBoxAnimationMoveStop: TComboBox;
    LabelAnimationMoveStop: TLabel;
    CBoxAnimationTurnLeft: TComboBox;
    LabelAnimationTurnLeft: TLabel;
    CBoxAnimationTurnRight: TComboBox;
    LabelAnimationTurnRight: TLabel;
    TrackPointMainMenu: TMainMenu;
    File1: TMenuItem;
    MenuItemExport: TMenuItem;
    MenuItemImport: TMenuItem;
    N1: TMenuItem;
    MenuItemClose: TMenuItem;
    OpenDialogAAF: TOpenDialog;
    TPointExportDialog: TSaveDialog;
    TPointImportDialog: TOpenDialog;
    EditPresetName: TEdit;
    StaticTextSpeedList: TStaticText;
    LabelAnimationMoveInc: TLabel;
    LabelAnimationMoveDec: TLabel;
    CBoxAnimationMoveDec: TComboBox;
    CBoxAnimationMoveInc: TComboBox;
    LabelAnimationIdleTLeft: TLabel;
    LabelAnimationIdleTRight: TLabel;
    CBoxAnimationIdleTRight: TComboBox;
    CBoxAnimationIdleTLeft: TComboBox;
    CBoxAnimationIdle: TComboBox;
    CBoxAnimationIdleStop: TComboBox;
    LabelAnimationIdle: TLabel;
    LabelAnimationStepForward: TLabel;
    CBoxAnimationStepForward: TComboBox;
    CBoxAnimationStepBackward: TComboBox;
    CBoxAnimationStepLeft: TComboBox;
    CBoxAnimationStepRight: TComboBox;
    LabelAnimationStepRight: TLabel;
    LabelAnimationStepLeft: TLabel;
    LabelAnimationStepBackward: TLabel;
    LabelMaxTurnAngle: TLabel;
    LabelAnimationMaxStrafeDist: TLabel;
    EditAnimationMaxStrafeDist: TEdit;
    EditMaxTurnAngle: TEdit;
    ButtonMoveAdd: TButton;
    ButtonMoveRemove: TButton;
    ButtonLoadAAF: TButton;
    LabelAnimationMoveStartAccel: TLabel;
    EditAnimationMoveStartAccel: TEdit;
    LabelAnimationMoveStopAccel: TLabel;
    EditAnimationMoveStopAccel: TEdit;
    LabelAnimationIntervalMin: TLabel;
    EditAnimationIntervalMin: TEdit;
    EditTurnRadius: TEdit;
    LabelTurnRadius: TLabel;
    EditMoveStep: TEdit;
    LabelMoveStep: TLabel;
    Bevel1: TBevel;
    LabelAnimationStrafeMoveStep: TLabel;
    EditAnimationStrafeMoveStep: TEdit;
    LabelAnimationIntervalMax: TLabel;
    EditAnimationIntervalMax: TEdit;
    LabelAnimationMaxTurnAngle: TLabel;
    EditAnimationMaxTurnAngle: TEdit;
    LabelAnimationMinMoveStep: TLabel;
    LabelAnimationMaxMoveStep: TLabel;
    EditAnimationMinMoveStep: TEdit;
    EditAnimationMaxMoveStep: TEdit;
    CheckBoxZeroStart: TCheckBox;
    LabelSlowSpeedDist: TLabel;
    EditSlowSpeedDist: TEdit;
    LabelAnimationIdleStop: TLabel;
    procedure MenuItemExportClick(Sender: TObject);
    procedure MenuItemImportClick(Sender: TObject);
    procedure MenuItemCloseClick(Sender: TObject);
    procedure OnControInfoChange(Sender: TObject);
    procedure ButtonLoadAAFClick(Sender: TObject);
    procedure ButtonMoveAddClick(Sender: TObject);
    procedure ButtonMoveRemoveClick(Sender: TObject);
    procedure ListBoxMovesClick(Sender: TObject);
    procedure EditFloatControInfoKeyPress(Sender: TObject; var Key: Char);
  private
    FModified: Boolean;
    FUpdateCount: Integer;
    FTrackPointPreset: TXTrackPointPreset;
    procedure SetTrackPointPreset(Value: TXTrackPointPreset);
    procedure RefreshList(AMoveInfo: TXTrackPointMoveInfo);
    procedure RefreshCurrent;
    procedure ApplyCurrent;
    function InfoToString(AMoveInfo: TXTrackPointMoveInfo): string;
    function GetSelectedMoveInfo: TXTrackPointMoveInfo;
    procedure BeginUpdateInfo;
    procedure EndUpdateInfo;
    function GetAAFFile: string;
    procedure SetAAFFile(const Value: string);
  public
    destructor Destroy; override;
    function Execute(ATrackPointPreset: TXTrackPointPreset): TFormTrackPointPreset;
    property TrackPointPreset: TXTrackPointPreset read FTrackPointPreset write SetTrackPointPreset;
    property SelectedMoveInfo: TXTrackPointMoveInfo read GetSelectedMoveInfo;
    property AAFFile: string read GetAAFFile write SetAAFFile;
  end;

function FormTrackPointPreset: TFormTrackPointPreset;

implementation

uses
  OSWSerializer, Math, XBaseActor, OSWApplicationFileIO;

{$R *.dfm}

var
  gTheFormtrackpointpreset: TFormTrackPointPreset;

function FormTrackPointPreset: TFormTrackPointPreset;
begin
  if not Assigned(gTheFormtrackpointpreset) then
    gTheFormtrackpointpreset := TFormTrackPointPreset.Create(nil);
  Result := gTheFormtrackpointpreset;
end;

destructor TFormTrackPointPreset.Destroy;
begin
  if Self = gTheFormtrackpointpreset then
    gTheFormtrackpointpreset := nil;
  inherited Destroy;
end;

procedure TFormTrackPointPreset.MenuItemExportClick(Sender: TObject);
var
  ParserEx: TOSWParserEx;
begin
  if Assigned(FTrackPointPreset) then
  begin
    ParserEx := TOSWParserEx.Create();
    if TPointExportDialog.Execute then
    begin
      FTrackPointPreset.SaveToStruct(ParserEx.AddSection(nil, '', '', ''));
      ParserEx.SaveToFile(TPointExportDialog.FileName);
      FModified := False;
    end;
    ParserEx.Free;
  end;
end;

procedure TFormTrackPointPreset.MenuItemImportClick(Sender: TObject);
var
  ParserEx: TOSWParserEx;
begin
  if Assigned(FTrackPointPreset) then
  begin
    ParserEx := TOSWParserEx.Create();
    if TPointExportDialog.Execute then
    begin
      if ParserEx.LoadFromFile(TPointExportDialog.FileName) then
      begin
        FTrackPointPreset.LoadFromStruct(ParserEx.Section[0]);
        FModified := False;
        RefreshList(nil);
      end;
    end;
    ParserEx.Free;
  end;
end;

procedure TFormTrackPointPreset.MenuItemCloseClick(Sender: TObject);
begin

end;

procedure TFormTrackPointPreset.SetTrackPointPreset(Value: TXTrackPointPreset);
begin
  FModified := False;
  FUpdateCount := 0;
  FTrackPointPreset := Value;
  RefreshList(nil);
end;

procedure TFormTrackPointPreset.RefreshList(AMoveInfo: TXTrackPointMoveInfo);
var
  I, Top, Index: Integer;
begin
  Top := ListBoxMoves.TopIndex;
  Index := Max(ListBoxMoves.ItemIndex, 0);
  ListBoxMoves.Items.BeginUpdate;
  ListBoxMoves.Clear;
  for I := 0 to FTrackPointPreset.Count - 1 do
    ListBoxMoves.AddItem(InfoToString(FTrackPointPreset.ItemByIndex[I]), FTrackPointPreset.ItemByIndex[I]);
  if Assigned(AMoveInfo) then
    Index := ListBoxMoves.Items.IndexOfObject(AMoveInfo);
  with ListBoxMoves do
    ItemIndex := Min(Index, Count - 1);
  ListBoxMoves.TopIndex := Top;
  RefreshCurrent;
  ListBoxMoves.Items.EndUpdate;
end;

procedure TFormTrackPointPreset.RefreshCurrent;
begin
  BeginUpdateInfo;
  if Assigned(SelectedMoveInfo) then
  begin
    EditMoveStep.Text := Format('%0.5f', [SelectedMoveInfo.MoveStep]);
    EditTurnRadius.Text := Format('%0.5f', [SelectedMoveInfo.TurnRadius]);
    EditAnimationIntervalMin.Text := Format('%0.5f', [SelectedMoveInfo.IntervalMin]);
    EditAnimationIntervalMax.Text := Format('%0.5f', [SelectedMoveInfo.IntervalMax]);
    EditAnimationMaxTurnAngle.Text := Format('%0.5f', [SelectedMoveInfo.MaxTurnAngle]);
    CBoxAnimationMoveCycle.Text := SelectedMoveInfo.AnimCycle;
    CBoxAnimationMoveStart.Text := SelectedMoveInfo.AnimStart;
    CBoxAnimationMoveStop.Text := SelectedMoveInfo.AnimStop;
    EditAnimationMoveStartAccel.Text := Format('%0.5f', [SelectedMoveInfo.AccelStart]);
    EditAnimationMoveStopAccel.Text := Format('%0.5f', [SelectedMoveInfo.AccelStop]);
    CBoxAnimationMoveInc.Text := SelectedMoveInfo.AnimInc;
    CBoxAnimationMoveDec.Text := SelectedMoveInfo.AnimDec;
    CBoxAnimationTurnLeft.Text := SelectedMoveInfo.AnimTLeft;
    CBoxAnimationTurnRight.Text := SelectedMoveInfo.AnimTRight;
    EditMaxTurnAngle.Text := Format('%0.5f', [FTrackPointPreset.MaxTurnAngle]);
    EditAnimationMaxStrafeDist.Text := Format('%0.5f', [FTrackPointPreset.MaxStrafeDist]);
    EditAnimationStrafeMoveStep.Text := Format('%0.5f', [FTrackPointPreset.StrafeMoveStep]);
    EditAnimationMinMoveStep.Text := Format('%0.5f', [FTrackPointPreset.MinMoveStep]);
    EditAnimationMaxMoveStep.Text := Format('%0.5f', [FTrackPointPreset.MaxMoveStep]);
    CheckBoxZeroStart.Checked := FTrackPointPreset.ZeroStart;
    EditSlowSpeedDist.Text := Format('%0.5f', [FTrackPointPreset.SlowSpeedDist]);
    CBoxAnimationStepForward.Text := FTrackPointPreset.AnimForward;
    CBoxAnimationStepBackward.Text := FTrackPointPreset.AnimBackward;
    CBoxAnimationStepLeft.Text := FTrackPointPreset.AnimLeft;
    CBoxAnimationStepRight.Text := FTrackPointPreset.AnimRight;
    EditPresetName.Text := FTrackPointPreset.Name;
    CBoxAnimationIdleTLeft.Text := FTrackPointPreset.AnimIdleTurnLeft;
    CBoxAnimationIdleTRight.Text := FTrackPointPreset.AnimIdleTurnRight;
    CBoxAnimationIdle.Text := FTrackPointPreset.AnimIdle;
    CBoxAnimationIdleStop.Text := FTrackPointPreset.AnimIdleStop;
  end;
  EndUpdateInfo;
end;

procedure TFormTrackPointPreset.ApplyCurrent;
begin
  if FUpdateCount <= 0 then
  begin
    if Assigned(SelectedMoveInfo) then
    begin
      SelectedMoveInfo.MoveStep := StrToFloatDef(EditMoveStep.Text, SelectedMoveInfo.MoveStep);
      SelectedMoveInfo.TurnRadius := StrToFloatDef(EditTurnRadius.Text, SelectedMoveInfo.TurnRadius);
      SelectedMoveInfo.IntervalMin := StrToFloatDef(EditAnimationIntervalMin.Text, SelectedMoveInfo.IntervalMin);
      SelectedMoveInfo.IntervalMax := StrToFloatDef(EditAnimationIntervalMax.Text, SelectedMoveInfo.IntervalMax);
      SelectedMoveInfo.MaxTurnAngle := StrToFloatDef(EditAnimationMaxTurnAngle.Text, SelectedMoveInfo.MaxTurnAngle);
      SelectedMoveInfo.AnimCycle := CBoxAnimationMoveCycle.Text;
      SelectedMoveInfo.AnimStart := CBoxAnimationMoveStart.Text;
      SelectedMoveInfo.AnimStop := CBoxAnimationMoveStop.Text;
      SelectedMoveInfo.AccelStart := StrToFloatDef(EditAnimationMoveStartAccel.Text, SelectedMoveInfo.AccelStart);
      SelectedMoveInfo.AccelStop := StrToFloatDef(EditAnimationMoveStopAccel.Text, SelectedMoveInfo.AccelStop);
      SelectedMoveInfo.AnimInc := CBoxAnimationMoveInc.Text;
      SelectedMoveInfo.AnimDec := CBoxAnimationMoveDec.Text;
      SelectedMoveInfo.AnimTLeft := CBoxAnimationTurnLeft.Text;
      SelectedMoveInfo.AnimTRight := CBoxAnimationTurnRight.Text;
      FTrackPointPreset.MaxTurnAngle := StrToFloatDef(EditMaxTurnAngle.Text, FTrackPointPreset.MaxTurnAngle);
      FTrackPointPreset.MaxStrafeDist := StrToFloatDef(EditAnimationMaxStrafeDist.Text, FTrackPointPreset.MaxStrafeDist);
      FTrackPointPreset.StrafeMoveStep := StrToFloatDef(EditAnimationStrafeMoveStep.Text, FTrackPointPreset.StrafeMoveStep);
      FTrackPointPreset.MinMoveStep := StrToFloatDef(EditAnimationMinMoveStep.Text, FTrackPointPreset.MinMoveStep);
      FTrackPointPreset.MaxMoveStep := StrToFloatDef(EditAnimationMaxMoveStep.Text, FTrackPointPreset.MaxMoveStep);
      FTrackPointPreset.ZeroStart := CheckBoxZeroStart.Checked;
      FTrackPointPreset.SlowSpeedDist := StrToFloatDef(EditSlowSpeedDist.Text, FTrackPointPreset.SlowSpeedDist);
      FTrackPointPreset.AnimForward := CBoxAnimationStepForward.Text;
      FTrackPointPreset.AnimBackward := CBoxAnimationStepBackward.Text;
      FTrackPointPreset.AnimLeft := CBoxAnimationStepLeft.Text;
      FTrackPointPreset.AnimRight := CBoxAnimationStepRight.Text;
      FTrackPointPreset.Name := Trim(EditPresetName.Text);
      FTrackPointPreset.AnimIdleTurnLeft := Trim(CBoxAnimationIdleTLeft.Text);
      FTrackPointPreset.AnimIdleTurnRight := Trim(CBoxAnimationIdleTRight.Text);
      FTrackPointPreset.AnimIdle := Trim(CBoxAnimationIdle.Text);
      FTrackPointPreset.AnimIdleStop := Trim(CBoxAnimationIdleStop.Text);
      ListBoxMoves.Items[ListBoxMoves.Items.IndexOfObject(SelectedMoveInfo)] := InfoToString(SelectedMoveInfo);
      FModified := True;
    end;
  end;
end;

function TFormTrackPointPreset.InfoToString(AMoveInfo: TXTrackPointMoveInfo): string;
begin
  if not Assigned(AMoveInfo) then
    Result := '<nil>'
  else
    Result := 'Speed: ' + Format('%0.3f', [AMoveInfo.MoveStep]) + ' Cycle: ' + AMoveInfo.AnimCycle;
end;

function TFormTrackPointPreset.GetSelectedMoveInfo: TXTrackPointMoveInfo;
begin
  if Cardinal(ListBoxMoves.ItemIndex) < ListBoxMoves.Count then
    Result := TXTrackPointMoveInfo(ListBoxMoves.Items.Objects[ListBoxMoves.ItemIndex])
  else
    Result := nil;
end;

procedure TFormTrackPointPreset.BeginUpdateInfo;
begin
  Inc(FUpdateCount);
end;

procedure TFormTrackPointPreset.EndUpdateInfo;
begin
  FUpdateCount := Max(FUpdateCount - 1, 0);
end;

procedure TFormTrackPointPreset.OnControInfoChange(Sender: TObject);
begin
  ApplyCurrent;
end;

procedure TFormTrackPointPreset.ButtonLoadAAFClick(Sender: TObject);
begin
  if OpenDialogAAF.Execute then
    AAFFile := OpenDialogAAF.FileName;
end;

procedure TFormTrackPointPreset.SetAAFFile(const Value: string);
var
  I: Integer;
  Animations: TXAnimations;
begin
  OpenDialogAAF.FileName := Value;
  if FileStreamExists(Value) then
  begin
    BeginUpdateInfo;
    Animations := TXAnimations.Create;
    CBoxAnimationMoveCycle.Clear;
    CBoxAnimationMoveStart.Clear;
    CBoxAnimationMoveStop.Clear;
    CBoxAnimationMoveInc.Clear;
    CBoxAnimationMoveDec.Clear;
    CBoxAnimationTurnLeft.Clear;
    CBoxAnimationTurnRight.Clear;
    CBoxAnimationStepForward.Clear;
    CBoxAnimationStepBackward.Clear;
    CBoxAnimationStepLeft.Clear;
    CBoxAnimationStepRight.Clear;
    CBoxAnimationIdle.Clear;
    CBoxAnimationIdleStop.Clear;
    CBoxAnimationIdleTLeft.Clear;
    CBoxAnimationIdleTRight.Clear;
    try
      Animations.LoadFromFile(OpenDialogAAF.FileName);
      for I := 0 to Animations.Count - 1 do
        CBoxAnimationMoveCycle.AddItem(Animations.Items[I].Name, nil);
      CBoxAnimationMoveCycle.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationMoveStart.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationMoveStop.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationMoveInc.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationMoveDec.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationTurnLeft.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationTurnRight.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationStepForward.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationStepBackward.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationStepLeft.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationStepRight.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationIdle.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationIdleStop.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationIdleTLeft.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationIdleTRight.Items.AddStrings(CBoxAnimationMoveCycle.Items);
    finally
      Animations.Free;
      EndUpdateInfo;
      RefreshCurrent;
    end;
  end;
end;

procedure TFormTrackPointPreset.ButtonMoveAddClick(Sender: TObject);
begin
  if Assigned(FTrackPointPreset) then
    RefreshList(FTrackPointPreset.Add);
end;

procedure TFormTrackPointPreset.ButtonMoveRemoveClick(Sender: TObject);
begin
  if Assigned(FTrackPointPreset) then
  begin
    if Assigned(SelectedMoveInfo) then
    begin
      FTrackPointPreset.Delete(FTrackPointPreset.IndexOf(SelectedMoveInfo));
      RefreshList(nil);
    end;
  end;
end;

procedure TFormTrackPointPreset.ListBoxMovesClick(Sender: TObject);
begin
  RefreshCurrent;
end;

function TFormTrackPointPreset.Execute(ATrackPointPreset: TXTrackPointPreset): TFormTrackPointPreset;
begin
  TrackPointPreset := ATrackPointPreset;
  Result := Self;
end;

procedure TFormTrackPointPreset.EditFloatControInfoKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then
    Key := DecimalSeparator;
end;

function TFormTrackPointPreset.GetAAFFile: string;
begin
  Result := OpenDialogAAF.FileName;
end;

end.
