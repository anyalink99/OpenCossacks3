unit frmAIRegion;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, XAIRegion;

type
  TFormAIRegion = class(TForm)
    ListBoxAIRegionList: TListBox;
    LabelAIRegionList: TLabel;
    LabelAIRegionName: TLabel;
    EditAIRegionName: TEdit;
    CheckBoxAIRegionEnabled: TCheckBox;
    LabelAIRegionMinX: TLabel;
    LabelAIRegionMinY: TLabel;
    LabelAIRegionMaxX: TLabel;
    EditAIRegionMinX: TEdit;
    EditAIRegionMinY: TEdit;
    EditAIRegionMaxX: TEdit;
    CheckBoxAIRegionScanObjects: TCheckBox;
    LabelAIRegionOnProgress: TLabel;
    LabelAIRegionInterval: TLabel;
    EditAIRegionInterval: TEdit;
    EditAIRegionDeltaTime: TEdit;
    LabelAIRegionDeltaTime: TLabel;
    EditAIRegionMaxY: TEdit;
    LabelAIRegionMaxY: TLabel;
    ButtonAIRegionStateMachine: TButton;
    ComboBoxAIRegionStateOnProgress: TComboBox;
    ButtonAIRegionAdd: TButton;
    ButtonAIRegionRemove: TButton;
    CheckBoxAIRegionManagerEnable: TCheckBox;
    LabelAIRegionScanPlayerName: TLabel;
    EditAIRegionScanPlayerName: TEdit;
    LabelAIRegionScanMode: TLabel;
    ComboBoxAIRegionScanMode: TComboBox;
    LabelOnInclude: TLabel;
    LabelOnDeclude: TLabel;
    ComboBoxAIRegionStateOnInclude: TComboBox;
    ComboBoxAIRegionStateOnDeclude: TComboBox;
    SpeedButtonGetAreaFromTerrain: TSpeedButton;
    LabelOnNotify: TLabel;
    EditOnNotify: TEdit;
    ButtonSave: TButton;
    ButtonLoad: TButton;
    CheckBoxAIRegionExecuteAsFunc: TCheckBox;
    procedure ButtonAIRegionAddClick(Sender: TObject);
    procedure ListBoxAIRegionListClick(Sender: TObject);
    procedure ButtonAIRegionRemoveClick(Sender: TObject);
    procedure EditAIRegionNameChange(Sender: TObject);
    procedure ButtonAIRegionStateMachineClick(Sender: TObject);
    procedure ComboBoxAIRegionStateOnProgressChange(Sender: TObject);
    procedure CheckBoxAIRegionEnabledClick(Sender: TObject);
    procedure CheckBoxAIRegionScanObjectsClick(Sender: TObject);
    procedure EditAIRegionMinXChange(Sender: TObject);
    procedure EditAIRegionMinYChange(Sender: TObject);
    procedure EditAIRegionMaxXChange(Sender: TObject);
    procedure EditAIRegionMaxYChange(Sender: TObject);
    procedure EditAIRegionIntervalChange(Sender: TObject);
    procedure EditAIRegionDeltaTimeChange(Sender: TObject);
    procedure CheckBoxAIRegionManagerEnableClick(Sender: TObject);
    procedure EditAIRegionScanPlayerNameChange(Sender: TObject);
    procedure ComboBoxAIRegionScanModeChange(Sender: TObject);
    procedure ComboBoxAIRegionStateOnIncludeChange(Sender: TObject);
    procedure ComboBoxAIRegionStateOnDecludeChange(Sender: TObject);
    procedure SpeedButtonGetAreaFromTerrainClick(Sender: TObject);
    procedure EditOnNotifyChange(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonLoadClick(Sender: TObject);
    procedure CheckBoxAIRegionExecuteAsFuncClick(Sender: TObject);
  private
    FAIRegionManager: TXAIRegionManager;
    procedure SetAIRegionManager(Value: TXAIRegionManager);
    procedure OnGetArea(Sender: TObject);
  public
    procedure RegionListRefresh;
    procedure ExecuteStateListRefresh;
    procedure RegionEnable;
    procedure RegionDisable;
  published
    property AIRegionManager: TXAIRegionManager read FAIRegionManager write SetAIRegionManager;
  end;

function FormAIRegion: TFormAIRegion;
procedure ReleaseFormAIRegion;

implementation

uses
  OSWCrossPlatform, OSWVectorTypes, XManager, XPlayer, XProject, XStateMachine, frmAIXEditor;

{$R *.dfm}

var
  vFormAIRegion: TFormAIRegion;

function FormAIRegion: TFormAIRegion;
begin
  if vFormAIRegion = nil then
    vFormAIRegion := TFormAIRegion.Create(nil);
  Result := vFormAIRegion;
end;

procedure ReleaseFormAIRegion;
begin
  if vFormAIRegion <> nil then
  begin
    vFormAIRegion.Free;
    vFormAIRegion := nil;
  end;
end;

procedure TFormAIRegion.SetAIRegionManager(Value: TXAIRegionManager);
begin
  FAIRegionManager := Value;
  if FAIRegionManager <> nil then
  begin
    RegionDisable;
    RegionListRefresh;
    CheckBoxAIRegionManagerEnable.Checked := FAIRegionManager.Enabled;
  end;
end;

procedure TFormAIRegion.RegionListRefresh;
var
  I: Integer;
begin
  if FAIRegionManager <> nil then
  begin
    ListBoxAIRegionList.Clear;
    for I := 0 to FAIRegionManager.AIRegions.Count - 1 do
      ListBoxAIRegionList.Items.Add(FAIRegionManager.AIRegions[I].Name);
  end;
end;

procedure TFormAIRegion.ExecuteStateListRefresh;
var
  I: Integer;
begin
  if FAIRegionManager <> nil then
  begin
    ComboBoxAIRegionStateOnProgress.Clear;
    ComboBoxAIRegionStateOnProgress.Items.Add('');
    ComboBoxAIRegionStateOnInclude.Clear;
    ComboBoxAIRegionStateOnInclude.Items.Add('');
    ComboBoxAIRegionStateOnDeclude.Clear;
    ComboBoxAIRegionStateOnDeclude.Items.Add('');
    for I := 0 to FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].StateMachine.StateCount - 1 do
    begin
      ComboBoxAIRegionStateOnProgress.Items.Add(
        FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].StateMachine.States[I].Name);
      ComboBoxAIRegionStateOnInclude.Items.Add(
        FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].StateMachine.States[I].Name);
      ComboBoxAIRegionStateOnDeclude.Items.Add(
        FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].StateMachine.States[I].Name);
    end;
  end;
end;

procedure TFormAIRegion.RegionEnable;
begin
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].CorrectMinmax;
  LabelAIRegionName.Enabled := True;
  EditAIRegionName.Enabled := True;
  with EditAIRegionName do
  begin
    OnChange := nil;
    Text := FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].Name;
  end;
  EditAIRegionName.OnChange := EditAIRegionNameChange;
  ButtonAIRegionStateMachine.Enabled := True;
  LabelAIRegionOnProgress.Enabled := True;
  ComboBoxAIRegionStateOnProgress.Enabled := True;
  ComboBoxAIRegionStateOnProgress.OnChange := nil;
  ExecuteStateListRefresh;
  ComboBoxAIRegionStateOnProgress.ItemIndex := ComboBoxAIRegionStateOnProgress.Items.IndexOf(
    FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].OnProgress);
  ComboBoxAIRegionStateOnProgress.OnChange := ComboBoxAIRegionStateOnProgressChange;
  LabelOnInclude.Enabled := True;
  ComboBoxAIRegionStateOnInclude.Enabled := True;
  with ComboBoxAIRegionStateOnInclude do
  begin
    OnChange := nil;
    ItemIndex := Items.IndexOf(FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].OnInclude);
  end;
  ComboBoxAIRegionStateOnInclude.Text := FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].OnInclude;
  ComboBoxAIRegionStateOnInclude.OnChange := ComboBoxAIRegionStateOnIncludeChange;
  LabelOnDeclude.Enabled := True;
  ComboBoxAIRegionStateOnDeclude.Enabled := True;
  with ComboBoxAIRegionStateOnDeclude do
  begin
    OnChange := nil;
    ItemIndex := Items.IndexOf(FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].OnDeclude);
  end;
  ComboBoxAIRegionStateOnDeclude.Text := FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].OnDeclude;
  ComboBoxAIRegionStateOnDeclude.OnChange := ComboBoxAIRegionStateOnDecludeChange;
  ButtonAIRegionRemove.Enabled := True;
  CheckBoxAIRegionEnabled.Enabled := True;
  with CheckBoxAIRegionEnabled do
  begin
    OnClick := nil;
    Checked := FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].Enabled;
  end;
  CheckBoxAIRegionEnabled.OnClick := CheckBoxAIRegionEnabledClick;
  CheckBoxAIRegionScanObjects.Enabled := True;
  with CheckBoxAIRegionScanObjects do
  begin
    OnClick := nil;
    Checked := FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].ScanObjects;
  end;
  CheckBoxAIRegionScanObjects.OnClick := CheckBoxAIRegionScanObjectsClick;
  CheckBoxAIRegionExecuteAsFunc.Enabled := True;
  with CheckBoxAIRegionExecuteAsFunc do
  begin
    OnClick := nil;
    Checked := FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].ExecuteAsFunc;
  end;
  CheckBoxAIRegionExecuteAsFunc.OnClick := CheckBoxAIRegionExecuteAsFuncClick;
  LabelOnNotify.Enabled := True;
  EditOnNotify.Enabled := True;
  with EditOnNotify do
  begin
    OnChange := nil;
    Text := FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].OnNotify;
  end;
  EditOnNotify.OnChange := EditOnNotifyChange;
  LabelAIRegionMinX.Enabled := True;
  EditAIRegionMinX.Enabled := True;
  with EditAIRegionMinX do
  begin
    OnChange := nil;
    Text := FloatToStr(FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].MinX);
  end;
  EditAIRegionMinX.OnChange := EditAIRegionMinXChange;
  LabelAIRegionMinY.Enabled := True;
  EditAIRegionMinY.Enabled := True;
  with EditAIRegionMinY do
  begin
    OnChange := nil;
    Text := FloatToStr(FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].MinY);
  end;
  EditAIRegionMinY.OnChange := EditAIRegionMinYChange;
  LabelAIRegionMaxX.Enabled := True;
  EditAIRegionMaxX.Enabled := True;
  with EditAIRegionMaxX do
  begin
    OnChange := nil;
    Text := FloatToStr(FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].MaxX);
  end;
  EditAIRegionMaxX.OnChange := EditAIRegionMaxXChange;
  LabelAIRegionMaxY.Enabled := True;
  EditAIRegionMaxY.Enabled := True;
  with EditAIRegionMaxY do
  begin
    OnChange := nil;
    Text := FloatToStr(FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].MaxY);
  end;
  EditAIRegionMaxY.OnChange := EditAIRegionMaxYChange;
  LabelAIRegionInterval.Enabled := True;
  EditAIRegionInterval.Enabled := True;
  with EditAIRegionInterval do
  begin
    OnChange := nil;
    Text := IntToStr(FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].Interval);
  end;
  EditAIRegionInterval.OnChange := EditAIRegionIntervalChange;
  LabelAIRegionDeltaTime.Enabled := True;
  EditAIRegionDeltaTime.Enabled := True;
  with EditAIRegionDeltaTime do
  begin
    OnChange := nil;
    Text := FloatToStr(FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].DeltaTime);
  end;
  EditAIRegionDeltaTime.OnChange := EditAIRegionDeltaTimeChange;
  LabelAIRegionScanPlayerName.Enabled := True;
  EditAIRegionScanPlayerName.Enabled := True;
  with EditAIRegionScanPlayerName do
  begin
    OnChange := nil;
    Text := FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].ScanPlayerName;
  end;
  EditAIRegionScanPlayerName.OnChange := EditAIRegionScanPlayerNameChange;
  LabelAIRegionScanMode.Enabled := True;
  ComboBoxAIRegionScanMode.Enabled := True;
  with ComboBoxAIRegionScanMode do
  begin
    OnChange := nil;
    ItemIndex := Ord(FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].ScanMode);
  end;
  ComboBoxAIRegionScanMode.OnChange := ComboBoxAIRegionScanModeChange;
  SpeedButtonGetAreaFromTerrain.Enabled := True;
end;

procedure TFormAIRegion.RegionDisable;
begin
  LabelAIRegionName.Enabled := False;
  EditAIRegionName.OnChange := nil;
  EditAIRegionName.Text := '';
  EditAIRegionName.OnChange := EditAIRegionNameChange;
  EditAIRegionName.Enabled := False;
  ButtonAIRegionStateMachine.Enabled := False;
  LabelAIRegionOnProgress.Enabled := False;
  ComboBoxAIRegionStateOnProgress.OnChange := nil;
  ComboBoxAIRegionStateOnProgress.ItemIndex := -1;
  ComboBoxAIRegionStateOnProgress.OnChange := ComboBoxAIRegionStateOnProgressChange;
  ComboBoxAIRegionStateOnProgress.Enabled := False;
  LabelOnInclude.Enabled := False;
  ComboBoxAIRegionStateOnInclude.OnChange := nil;
  ComboBoxAIRegionStateOnInclude.ItemIndex := -1;
  ComboBoxAIRegionStateOnInclude.OnChange := ComboBoxAIRegionStateOnIncludeChange;
  ComboBoxAIRegionStateOnInclude.Enabled := False;
  LabelOnDeclude.Enabled := False;
  ComboBoxAIRegionStateOnDeclude.OnChange := nil;
  ComboBoxAIRegionStateOnDeclude.ItemIndex := -1;
  ComboBoxAIRegionStateOnDeclude.OnChange := ComboBoxAIRegionStateOnDecludeChange;
  ComboBoxAIRegionStateOnDeclude.Enabled := False;
  ButtonAIRegionRemove.Enabled := False;
  CheckBoxAIRegionEnabled.OnClick := nil;
  CheckBoxAIRegionEnabled.Checked := False;
  CheckBoxAIRegionEnabled.OnClick := CheckBoxAIRegionEnabledClick;
  CheckBoxAIRegionEnabled.Enabled := False;
  CheckBoxAIRegionScanObjects.OnClick := nil;
  CheckBoxAIRegionScanObjects.Checked := False;
  CheckBoxAIRegionScanObjects.OnClick := CheckBoxAIRegionScanObjectsClick;
  CheckBoxAIRegionScanObjects.Enabled := False;
  CheckBoxAIRegionExecuteAsFunc.OnClick := nil;
  CheckBoxAIRegionExecuteAsFunc.Checked := False;
  CheckBoxAIRegionExecuteAsFunc.OnClick := CheckBoxAIRegionExecuteAsFuncClick;
  CheckBoxAIRegionExecuteAsFunc.Enabled := False;
  LabelOnNotify.Enabled := False;
  EditOnNotify.Enabled := False;
  EditOnNotify.OnChange := nil;
  EditOnNotify.Text := '';
  EditOnNotify.OnChange := EditOnNotifyChange;
  LabelAIRegionMinX.Enabled := False;
  EditAIRegionMinX.OnChange := nil;
  EditAIRegionMinX.Text := '';
  EditAIRegionMinX.OnChange := EditAIRegionMinXChange;
  EditAIRegionMinX.Enabled := False;
  LabelAIRegionMinY.Enabled := False;
  EditAIRegionMinY.OnChange := nil;
  EditAIRegionMinY.Text := '';
  EditAIRegionMinY.OnChange := EditAIRegionMinYChange;
  EditAIRegionMinY.Enabled := False;
  LabelAIRegionMaxX.Enabled := False;
  EditAIRegionMaxX.OnChange := nil;
  EditAIRegionMaxX.Text := '';
  EditAIRegionMaxX.OnChange := EditAIRegionMaxXChange;
  EditAIRegionMaxX.Enabled := False;
  LabelAIRegionMaxY.Enabled := False;
  EditAIRegionMaxY.OnChange := nil;
  EditAIRegionMaxY.Text := '';
  EditAIRegionMaxY.OnChange := EditAIRegionMaxYChange;
  EditAIRegionMaxY.Enabled := False;
  LabelAIRegionInterval.Enabled := False;
  EditAIRegionInterval.OnChange := nil;
  EditAIRegionInterval.Text := '';
  EditAIRegionInterval.OnChange := EditAIRegionIntervalChange;
  EditAIRegionInterval.Enabled := False;
  LabelAIRegionDeltaTime.Enabled := False;
  EditAIRegionDeltaTime.OnChange := nil;
  EditAIRegionDeltaTime.Text := '';
  EditAIRegionDeltaTime.OnChange := EditAIRegionDeltaTimeChange;
  EditAIRegionDeltaTime.Enabled := False;
  LabelAIRegionScanPlayerName.Enabled := False;
  EditAIRegionScanPlayerName.OnChange := nil;
  EditAIRegionScanPlayerName.Text := '';
  EditAIRegionScanPlayerName.OnChange := EditAIRegionScanPlayerNameChange;
  EditAIRegionScanPlayerName.Enabled := False;
  LabelAIRegionScanMode.Enabled := False;
  ComboBoxAIRegionScanMode.OnChange := nil;
  ComboBoxAIRegionScanMode.ItemIndex := 0;
  ComboBoxAIRegionScanMode.OnChange := ComboBoxAIRegionScanModeChange;
  ComboBoxAIRegionScanMode.Enabled := False;
  SpeedButtonGetAreaFromTerrain.Enabled := False;
end;

procedure TFormAIRegion.ButtonAIRegionAddClick(Sender: TObject);
var
  RegionName: string;
begin
  if FAIRegionManager <> nil then
  begin
  RegionName := Format('AIRegion%d', [FAIRegionManager.AIRegions.Count]);
  if InputQuery('Input Box', 'Prompt', RegionName) then
  begin
    FAIRegionManager.AIRegions.Add;
    FAIRegionManager.AIRegions[FAIRegionManager.AIRegions.Count - 1].Name := RegionName;
    RegionListRefresh;
  end;
  end;
end;

procedure TFormAIRegion.ListBoxAIRegionListClick(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  if (ListBoxAIRegionList.ItemIndex >= 0) and (ListBoxAIRegionList.ItemIndex < ListBoxAIRegionList.Count) then
    RegionEnable;
end;

procedure TFormAIRegion.ButtonAIRegionRemoveClick(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  begin
  FAIRegionManager.AIRegions.Delete(ListBoxAIRegionList.ItemIndex);
  RegionListRefresh;
  RegionDisable;
  end;
end;

procedure TFormAIRegion.EditAIRegionNameChange(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  begin
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].Name := EditAIRegionName.Text;
  ListBoxAIRegionList.Items[ListBoxAIRegionList.ItemIndex] := EditAIRegionName.Text;
  end;
end;

procedure TFormAIRegion.ButtonAIRegionStateMachineClick(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  begin
  AIXEditor.StateMachine := FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].StateMachine;
  AIXEditor.OnEnter := nil;
  AIXEditor.OnExit := nil;
  AIXEditorShowModal;
  SetAIRegionManager(FAIRegionManager);
  end;
end;

procedure TFormAIRegion.ComboBoxAIRegionStateOnProgressChange(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].OnProgress :=
    ComboBoxAIRegionStateOnProgress.Items[ComboBoxAIRegionStateOnProgress.ItemIndex];
end;

procedure TFormAIRegion.CheckBoxAIRegionEnabledClick(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].Enabled := CheckBoxAIRegionEnabled.Checked;
end;

procedure TFormAIRegion.CheckBoxAIRegionScanObjectsClick(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].ScanObjects := CheckBoxAIRegionScanObjects.Checked;
end;

procedure TFormAIRegion.EditAIRegionMinXChange(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].MinX := StrToFloatDef(EditAIRegionMinX.Text, -1);
end;

procedure TFormAIRegion.EditAIRegionMinYChange(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].MinY := StrToFloatDef(EditAIRegionMinY.Text, -1);
end;

procedure TFormAIRegion.EditAIRegionMaxXChange(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].MaxX := StrToFloatDef(EditAIRegionMaxX.Text, 1);
end;

procedure TFormAIRegion.EditAIRegionMaxYChange(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].MaxY := StrToFloatDef(EditAIRegionMaxY.Text, 1);
end;

procedure TFormAIRegion.EditAIRegionIntervalChange(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].Interval := StrToIntDef(EditAIRegionInterval.Text, 1000);
end;

procedure TFormAIRegion.EditAIRegionDeltaTimeChange(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].DeltaTime := StrToFloatDef(EditAIRegionDeltaTime.Text, 0);
end;

procedure TFormAIRegion.CheckBoxAIRegionManagerEnableClick(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.Enabled := CheckBoxAIRegionManagerEnable.Checked;
end;

procedure TFormAIRegion.EditAIRegionScanPlayerNameChange(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].ScanPlayerName := EditAIRegionScanPlayerName.Text;
end;

procedure TFormAIRegion.ComboBoxAIRegionScanModeChange(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].ScanMode :=
    TXAIRegionScanMode(ComboBoxAIRegionScanMode.ItemIndex);
end;

procedure TFormAIRegion.ComboBoxAIRegionStateOnIncludeChange(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].OnInclude := ComboBoxAIRegionStateOnInclude.Text;
end;

procedure TFormAIRegion.ComboBoxAIRegionStateOnDecludeChange(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].OnDeclude := ComboBoxAIRegionStateOnDeclude.Text;
end;

procedure TFormAIRegion.SpeedButtonGetAreaFromTerrainClick(Sender: TObject);
begin
  TXProject(FAIRegionManager.Players.Project).EditManager.OnGetAreaNotify := OnGetArea;
end;

procedure TFormAIRegion.OnGetArea(Sender: TObject);
var
  P1, P2: TAffineVector;
begin
  if (FAIRegionManager <> nil) and (Sender is TXEditManager) then
  begin
    with TXEditManager(Sender) do
    begin
      P1 := TXProject(FAIRegionManager.Players.Project).PixelRayToWorld(X1, Y1);
      P2 := TXProject(FAIRegionManager.Players.Project).PixelRayToWorld(X2, Y2);
    end;
    FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].SetRectangle(P1[0], -P1[2], P2[0], -P2[2]);
    RegionEnable;
  end;
end;

procedure TFormAIRegion.EditOnNotifyChange(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].OnNotify := Trim(EditOnNotify.Text);
end;

procedure TFormAIRegion.ButtonSaveClick(Sender: TObject);
var
  FileName: string;
begin
  if FAIRegionManager <> nil then
  if SaveDialog(FileName, '') then
    FAIRegionManager.SaveToTextFile(FileName);
end;

procedure TFormAIRegion.ButtonLoadClick(Sender: TObject);
var
  FileName: string;
begin
  if FAIRegionManager <> nil then
  if OpenDialog(FileName, '') then
  begin
    FAIRegionManager.LoadFromTextFile(FileName);
    SetAIRegionManager(FAIRegionManager);
  end;
end;

procedure TFormAIRegion.CheckBoxAIRegionExecuteAsFuncClick(Sender: TObject);
begin
  if FAIRegionManager <> nil then
  FAIRegionManager.AIRegions[ListBoxAIRegionList.ItemIndex].ExecuteAsFunc := CheckBoxAIRegionExecuteAsFunc.Checked;
end;

initialization

finalization
  ReleaseFormAIRegion;

end.
