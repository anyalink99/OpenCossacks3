unit frmAngleTileZone;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XMapCover;

type
  TAngleTileZoneForm = class(TForm)
    ComboBoxSummerTileName: TComboBox;
    LabelSummerTileName: TLabel;
    LabelAutumnTileName: TLabel;
    ComboBoxAutumnTileName: TComboBox;
    ComboBoxWinterTileName: TComboBox;
    LabelWinterTileName: TLabel;
    LabelSpringTileName: TLabel;
    ComboBoxSpringTileName: TComboBox;
    ButtonApply: TButton;
    LabelMinAngle: TLabel;
    EditMinAngle: TEdit;
    EditMaxAngle: TEdit;
    LabelMaxAngle: TLabel;
    EditProbability: TEdit;
    LabelProbability: TLabel;
    procedure ButtonApplyClick(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure EditChange(Sender: TObject);
    procedure ComboBoxChange(Sender: TObject);
  private
    FAngleZoneEntry: TXAngleTileZoneItem;
    FProject: TObject;
    procedure SetAngleTileZoneItem(Value: TXAngleTileZoneItem);
    procedure SetProject(Value: TObject);
    procedure UpdateData;
    procedure RestoreEditBackground;
    procedure RestoreCOMBOBOXBackground;
  public
    property AngleZoneEntry: TXAngleTileZoneItem read FAngleZoneEntry write SetAngleTileZoneItem;
    property Project: TObject read FProject write SetProject;
  end;

var
  vAngleTileZoneForm: TAngleTileZoneForm;

function AngleTileZoneForm: TAngleTileZoneForm;
procedure ReleaseAngleTileZoneForm;

implementation

uses
  XProject, XSeasonType;

{$R *.dfm}

function AngleTileZoneForm: TAngleTileZoneForm;
begin
  if not Assigned(vAngleTileZoneForm) then
    vAngleTileZoneForm := TAngleTileZoneForm.Create(nil);
  Result := vAngleTileZoneForm;
end;

procedure ReleaseAngleTileZoneForm;
begin
  if Assigned(vAngleTileZoneForm) then
  begin
    vAngleTileZoneForm.Free;
    vAngleTileZoneForm := nil;
  end;
end;

procedure TAngleTileZoneForm.SetAngleTileZoneItem(Value: TXAngleTileZoneItem);
begin
  FAngleZoneEntry := Value;
  UpdateData;
end;

procedure TAngleTileZoneForm.SetProject(Value: TObject);
var
  I: Integer;
begin
  FProject := TXProject(Value);
  if Assigned(FProject) then
  begin
    ComboBoxSummerTileName.Clear;
    for I := 0 to TXProject(FProject).Map.SeasonSet.Season[stSummer].Count - 1 do
      ComboBoxSummerTileName.AddItem(TXProject(FProject).Map.SeasonSet.Season[stSummer].TileBlock[I].TileBlockName, nil);
    ComboBoxSummerTileName.ItemIndex := -1;
    ComboBoxAutumnTileName.Clear;
    for I := 0 to TXProject(FProject).Map.SeasonSet.Season[stAutumn].Count - 1 do
      ComboBoxAutumnTileName.AddItem(TXProject(FProject).Map.SeasonSet.Season[stAutumn].TileBlock[I].TileBlockName, nil);
    ComboBoxAutumnTileName.ItemIndex := -1;
    ComboBoxWinterTileName.Clear;
    for I := 0 to TXProject(FProject).Map.SeasonSet.Season[stWinter].Count - 1 do
      ComboBoxWinterTileName.AddItem(TXProject(FProject).Map.SeasonSet.Season[stWinter].TileBlock[I].TileBlockName, nil);
    ComboBoxWinterTileName.ItemIndex := -1;
    ComboBoxSpringTileName.Clear;
    for I := 0 to TXProject(FProject).Map.SeasonSet.Season[stSpring].Count - 1 do
      ComboBoxSpringTileName.AddItem(TXProject(FProject).Map.SeasonSet.Season[stSpring].TileBlock[I].TileBlockName, nil);
    ComboBoxSpringTileName.ItemIndex := -1;
  end;
end;

procedure TAngleTileZoneForm.UpdateData;
var
  S: string;
begin
  EditMinAngle.Text := FloatToStr(FAngleZoneEntry.MinAngle);
  EditMaxAngle.Text := FloatToStr(FAngleZoneEntry.MaxAngle);
  EditProbability.Text := FloatToStr(FAngleZoneEntry.Probability);
  S := FAngleZoneEntry.Covers[0].TileName;
  ComboBoxSummerTileName.ItemIndex := TXProject(FProject).Map.SeasonSet.Season[stSummer].FindTileBlock(S);
  S := FAngleZoneEntry.Covers[1].TileName;
  ComboBoxAutumnTileName.ItemIndex := TXProject(FProject).Map.SeasonSet.Season[stAutumn].FindTileBlock(S);
  S := FAngleZoneEntry.Covers[2].TileName;
  ComboBoxWinterTileName.ItemIndex := TXProject(FProject).Map.SeasonSet.Season[stWinter].FindTileBlock(S);
  S := FAngleZoneEntry.Covers[3].TileName;
  ComboBoxSpringTileName.ItemIndex := TXProject(FProject).Map.SeasonSet.Season[stSpring].FindTileBlock(S);
  RestoreEditBackground;
  RestoreCOMBOBOXBackground;
end;

procedure TAngleTileZoneForm.ButtonApplyClick(Sender: TObject);
begin
  FAngleZoneEntry.MinAngle := StrToFloat(EditMinAngle.Text);
  FAngleZoneEntry.MaxAngle := StrToFloat(EditMaxAngle.Text);
  FAngleZoneEntry.Probability := StrToFloat(EditProbability.Text);
  FAngleZoneEntry.Covers[0].TileName := ComboBoxSummerTileName.Items[ComboBoxSummerTileName.ItemIndex];
  FAngleZoneEntry.Covers[1].TileName := ComboBoxAutumnTileName.Items[ComboBoxAutumnTileName.ItemIndex];
  FAngleZoneEntry.Covers[2].TileName := ComboBoxWinterTileName.Items[ComboBoxWinterTileName.ItemIndex];
  FAngleZoneEntry.Covers[3].TileName := ComboBoxSpringTileName.Items[ComboBoxSpringTileName.ItemIndex];
  RestoreEditBackground;
  RestoreCOMBOBOXBackground;
end;

procedure TAngleTileZoneForm.FormDeactivate(Sender: TObject);
begin
  Hide;
end;

procedure TAngleTileZoneForm.EditChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;

procedure TAngleTileZoneForm.RestoreEditBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TEdit then
      TEdit(Components[I]).Color := clWindow;
  end;
end;

procedure TAngleTileZoneForm.ComboBoxChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;

procedure TAngleTileZoneForm.RestoreCOMBOBOXBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TComboBox then
      TComboBox(Components[I]).Color := clWindow;
  end;
end;

end.
