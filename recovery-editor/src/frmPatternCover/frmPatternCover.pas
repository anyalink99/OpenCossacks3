unit frmPatternCover;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XMapCover,
  XProject;

type
  TPatternCoverForm = class(TForm)
    LabelPatternName: TLabel;
    EditMinHeight: TEdit;
    LabelMinHeight: TLabel;
    LabelMaxHeight: TLabel;
    EditMaxHeight: TEdit;
    EditFrequency: TEdit;
    LabelFrequency: TLabel;
    EditMaxMapCount: TEdit;
    LabelMaxMapCount: TLabel;
    EditMaxAngle: TEdit;
    LabelMaxAngle: TLabel;
    CheckBoxOnMap: TCheckBox;
    CheckBoxOnBorder: TCheckBox;
    ButtonApply: TButton;
    ComboBoxPatternName: TComboBox;
    CheckBoxNoIntersect: TCheckBox;
    GroupBoxLocalZones: TGroupBox;
    ListBoxLocalZones: TListBox;
    LabelLocalZones: TLabel;
    LabelLocalZoneFrequency: TLabel;
    EditLocalZoneFrequency: TEdit;
    ComboBoxLocalZones: TComboBox;
    ButtonAddLocalZone: TButton;
    ButtonDeleteLocalZone: TButton;
    CheckBoxNoObjectsOnBorder: TCheckBox;
    EditMaxBorderCount: TEdit;
    LabelMaxBorderCount: TLabel;
    EditMinDeltaHeight: TEdit;
    LabelMinDeltaHeight: TLabel;
    CheckBoxBorderIntersect: TCheckBox;
    CheckBoxObjectAngleEnabled: TCheckBox;
    EditMaxObjectAngle: TEdit;
    LabelMaxObjectAngle: TLabel;
    EditMaxDeltaHeight: TEdit;
    LabelMaxDeltaHeight: TLabel;
    CheckBoxLastStand: TCheckBox;
    EditMinObjectAngle: TEdit;
    LabelMinObjectAngle: TLabel;
    EditMinAngle: TEdit;
    LabelMinAngle: TLabel;
    CheckBoxRandomAngle: TCheckBox;
    procedure ButtonApplyClick(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure EditChange(Sender: TObject);
    procedure ComboBoxPatternNameChange(Sender: TObject);
    procedure ButtonAddLocalZoneClick(Sender: TObject);
    procedure ComboBoxLocalZonesChange(Sender: TObject);
    procedure ListBoxLocalZonesClick(Sender: TObject);
    procedure ButtonDeleteLocalZoneClick(Sender: TObject);
  private
    FPatternCover: TXPatternCover;
    FNode: TTreeNode;
    FProject: TXProject;
    procedure SetPatternCover(Value: TXPatternCover);
    procedure UpdateData;
    procedure SetProject(Value: TObject);
    procedure RestoreEditBackground;
  public
    property CoverOfPattern: TXPatternCover read FPatternCover write SetPatternCover;
    property Project: TObject write SetProject;
    property Node: TTreeNode read FNode write FNode;
  end;

var
  vPatternCoverForm: TPatternCoverForm;

function PatternCoverForm: TPatternCoverForm;
procedure ReleasePatternCoverForm;

implementation

{$R *.dfm}

function PatternCoverForm: TPatternCoverForm;
begin
  if not Assigned(vPatternCoverForm) then
    vPatternCoverForm := TPatternCoverForm.Create(nil);
  Result := vPatternCoverForm;
end;

procedure ReleasePatternCoverForm;
begin
  if Assigned(vPatternCoverForm) then
  begin
    vPatternCoverForm.Free;
    vPatternCoverForm := nil;
  end;
end;

procedure TPatternCoverForm.SetPatternCover(Value: TXPatternCover);
begin
  FPatternCover := Value;
  UpdateData;
end;

procedure TPatternCoverForm.UpdateData;
var
  S: string;
  I: Integer;
begin
  S := FPatternCover.PatternName;
  ComboBoxPatternName.ItemIndex := FProject.Resource.PatternCollection.IndexByName[S];
  EditMinHeight.Text := FloatToStr(FPatternCover.MinHeight);
  EditMaxHeight.Text := FloatToStr(FPatternCover.MaxHeight);
  EditFrequency.Text := FloatToStr(FPatternCover.Frequency);
  EditMaxMapCount.Text := IntToStr(FPatternCover.MaxMapCount);
  EditMaxBorderCount.Text := IntToStr(FPatternCover.MaxBorderCount);
  EditMinAngle.Text := FloatToStr(FPatternCover.MinAngle);
  EditMaxAngle.Text := FloatToStr(FPatternCover.MaxAngle);
  EditMinDeltaHeight.Text := FloatToStr(FPatternCover.MinDeltaHeight);
  EditMaxDeltaHeight.Text := FloatToStr(FPatternCover.MaxDeltaHeight);
  EditMinObjectAngle.Text := FloatToStr(FPatternCover.MinObjectAngle);
  EditMaxObjectAngle.Text := FloatToStr(FPatternCover.MaxObjectAngle);
  CheckBoxOnMap.Checked := FPatternCover.OnMap;
  CheckBoxOnBorder.Checked := FPatternCover.OnBorder;
  CheckBoxNoIntersect.Checked := FPatternCover.NoIntersect;
  CheckBoxNoObjectsOnBorder.Checked := FPatternCover.NoObjectsOnBorder;
  CheckBoxBorderIntersect.Checked := FPatternCover.BorderIntersect;
  CheckBoxObjectAngleEnabled.Checked := FPatternCover.ObjectAngleEnabled;
  CheckBoxLastStand.Checked := FPatternCover.LastStand;
  CheckBoxRandomAngle.Checked := FPatternCover.RandomAngle;
  RestoreEditBackground;
  ComboBoxPatternName.Color := clWindow;
  ComboBoxLocalZones.Clear;
  for I := 0 to FProject.MapGen.LocalParams.Count - 1 do
    ComboBoxLocalZones.AddItem(FProject.MapGen.LocalParams.TerrainParamsItem[I].Name, nil);
  ListBoxLocalZones.Clear;
  for I := 0 to FPatternCover.LocalZones.Count - 1 do
    ListBoxLocalZones.AddItem(FPatternCover.LocalZones.PatternLocalZone[I].LocalItemName, nil);
  ListBoxLocalZones.ItemIndex := -1;
  EditLocalZoneFrequency.Enabled := False;
  EditLocalZoneFrequency.Text := '';
  EditLocalZoneFrequency.Color := clWindow;
  ButtonAddLocalZone.Enabled := False;
  ButtonDeleteLocalZone.Enabled := False;
end;

procedure TPatternCoverForm.SetProject(Value: TObject);
var
  I: Integer;
begin
  FProject := TXProject(Value);
  if Assigned(FProject) then
  begin
    ComboBoxPatternName.Clear;
    for I := 0 to FProject.Resource.PatternCollection.Count - 1 do
      ComboBoxPatternName.AddItem(FProject.Resource.PatternCollection.Pattern[I].Name, nil);
  end;
end;

procedure TPatternCoverForm.ButtonApplyClick(Sender: TObject);
begin
  with FPatternCover do
  begin
    PatternName := ComboBoxPatternName.Items[ComboBoxPatternName.ItemIndex];
    Pattern := FProject.Resource.PatternCollection.PatternByName[PatternName];
    MinHeight := StrToFloat(EditMinHeight.Text);
    MaxHeight := StrToFloat(EditMaxHeight.Text);
    Frequency := StrToFloat(EditFrequency.Text);
    MaxMapCount := StrToInt(EditMaxMapCount.Text);
    MaxBorderCount := StrToInt(EditMaxBorderCount.Text);
    MinAngle := StrToFloat(EditMinAngle.Text);
    MaxAngle := StrToFloat(EditMaxAngle.Text);
    MinDeltaHeight := StrToFloat(EditMinDeltaHeight.Text);
    MaxDeltaHeight := StrToFloat(EditMaxDeltaHeight.Text);
    MinObjectAngle := StrToFloat(EditMinObjectAngle.Text);
    MaxObjectAngle := StrToFloat(EditMaxObjectAngle.Text);
    OnMap := CheckBoxOnMap.Checked;
    OnBorder := CheckBoxOnBorder.Checked;
    NoIntersect := CheckBoxNoIntersect.Checked;
    NoObjectsOnBorder := CheckBoxNoObjectsOnBorder.Checked;
    BorderIntersect := CheckBoxBorderIntersect.Checked;
    ObjectAngleEnabled := CheckBoxObjectAngleEnabled.Checked;
    LastStand := CheckBoxLastStand.Checked;
    RandomAngle := CheckBoxRandomAngle.Checked;
    if ListBoxLocalZones.ItemIndex > -1 then
    begin
      Name := ListBoxLocalZones.Items[ListBoxLocalZones.ItemIndex];
      FPatternCover.LocalZones.PatternLocalZoneByName(Name).Frequency := StrToFloat(EditLocalZoneFrequency.Text);
    end;
  end;
  RestoreEditBackground;
  ComboBoxPatternName.Color := clWindow;
  FNode.Text := FPatternCover.PatternName;
end;

procedure TPatternCoverForm.FormDeactivate(Sender: TObject);
begin
  Hide;
end;

procedure TPatternCoverForm.RestoreEditBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if Components[I] is TEdit then
      TEdit(Components[I]).Color := clWindow;
end;

procedure TPatternCoverForm.EditChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;

procedure TPatternCoverForm.ComboBoxPatternNameChange(Sender: TObject);
begin
  ComboBoxPatternName.Color := clSilver;
end;

procedure TPatternCoverForm.ButtonAddLocalZoneClick(Sender: TObject);
var
  Index: Integer;
  ZoneEntry: TXPatternLocalZone;
begin
  Index := ComboBoxLocalZones.ItemIndex;
  if (Index <> -1) and (FPatternCover.LocalZones.PatternLocalZoneByName(ComboBoxLocalZones.Items[Index]) = nil) then
  begin
    ZoneEntry := FPatternCover.LocalZones.AddPatternLocalZone;
    ZoneEntry.LocalItem := FProject.MapGen.LocalParams.TerrainParamsItem[Index];
    ZoneEntry.LocalItemName := FProject.MapGen.LocalParams.TerrainParamsItem[Index].Name;
    ListBoxLocalZones.AddItem(ZoneEntry.LocalItemName, nil);
    ListBoxLocalZones.ItemIndex := ListBoxLocalZones.Count - 1;
    EditLocalZoneFrequency.Text := FloatToStr(ZoneEntry.Frequency);
    EditLocalZoneFrequency.Color := clWindow;
    EditLocalZoneFrequency.Enabled := True;
    ComboBoxLocalZones.ItemIndex := -1;
    ButtonAddLocalZone.Enabled := False;
  end;
end;

procedure TPatternCoverForm.ComboBoxLocalZonesChange(Sender: TObject);
begin
  if ComboBoxLocalZones.ItemIndex = -1 then
    ButtonAddLocalZone.Enabled := False
  else
    ButtonAddLocalZone.Enabled := True;
end;

procedure TPatternCoverForm.ListBoxLocalZonesClick(Sender: TObject);
var
  ZoneName: string;
  ZoneEntry: TXPatternLocalZone;
begin
  if ListBoxLocalZones.ItemIndex <> -1 then
  begin
    ZoneName := ListBoxLocalZones.Items[ListBoxLocalZones.ItemIndex];
    ZoneEntry := FPatternCover.LocalZones.PatternLocalZoneByName(ZoneName);
    EditLocalZoneFrequency.Text := FloatToStr(ZoneEntry.Frequency);
    EditLocalZoneFrequency.Color := clWindow;
    EditLocalZoneFrequency.Enabled := True;
    if ListBoxLocalZones.ItemIndex = -1 then
      ButtonDeleteLocalZone.Enabled := False
    else
      ButtonDeleteLocalZone.Enabled := True;
  end;
end;

procedure TPatternCoverForm.ButtonDeleteLocalZoneClick(Sender: TObject);
var
  ZoneName: string;
begin
  ZoneName := ListBoxLocalZones.Items[ListBoxLocalZones.ItemIndex];
  FPatternCover.LocalZones.PatternLocalZoneByName(ZoneName);
  FPatternCover.LocalZones.Delete(ListBoxLocalZones.ItemIndex);
  ListBoxLocalZones.DeleteSelected;
  EditLocalZoneFrequency.Text := '';
  EditLocalZoneFrequency.Enabled := False;
  EditLocalZoneFrequency.Color := clWindow;
  ButtonDeleteLocalZone.Enabled := False;
end;

end.
