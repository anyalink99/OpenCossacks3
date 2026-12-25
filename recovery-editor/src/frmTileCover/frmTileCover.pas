unit frmTileCover;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XMapCover;

type
  TTileCoverForm = class(TForm)
    EditFrequency: TEdit;
    LabelFrequency: TLabel;
    ComboBoxSummerTileName: TComboBox;
    LabelSummerTileName: TLabel;
    ComboBoxAutumnTileName: TComboBox;
    LabelAutumnTileName: TLabel;
    ComboBoxWinterTileName: TComboBox;
    LabelWinterTileName: TLabel;
    ComboBoxSpringTileName: TComboBox;
    LabelSpringTileName: TLabel;
    ButtonApply: TButton;
    procedure ButtonApplyClick(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure EditFrequencyChange(Sender: TObject);
    procedure ComboBoxChange(Sender: TObject);
  private
    FTileCoverItem: TXTileCoverItem;
    FProject: TObject;
    procedure SetTileCoverItem(Value: TXTileCoverItem);
    procedure SetProject(Value: TObject);
    procedure UpdateData;
    procedure RestoreCOMBOBOXBackground;
  public
    property TileCoverItem: TXTileCoverItem read FTileCoverItem write SetTileCoverItem;
    property Project: TObject read FProject write SetProject;
  end;

var
  vTileCoverForm: TTileCoverForm;

function TileCoverForm: TTileCoverForm;
procedure ReleaseTileCoverForm;

implementation

uses
  XProject, XSeasonType;

{$R *.dfm}

function TileCoverForm: TTileCoverForm;
begin
  if not Assigned(vTileCoverForm) then
    vTileCoverForm := TTileCoverForm.Create(nil);
  Result := vTileCoverForm;
end;

procedure ReleaseTileCoverForm;
begin
  if Assigned(vTileCoverForm) then
  begin
    vTileCoverForm.Free;
    vTileCoverForm := nil;
  end;
end;

procedure TTileCoverForm.SetTileCoverItem(Value: TXTileCoverItem);
begin
  FTileCoverItem := Value;
  UpdateData;
end;

procedure TTileCoverForm.SetProject(Value: TObject);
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

procedure TTileCoverForm.UpdateData;
var
  S: string;
begin
  EditFrequency.Text := FloatToStr(FTileCoverItem.Frequency);
  S := FTileCoverItem.Covers[0].TileName;
  ComboBoxSummerTileName.ItemIndex := TXProject(FProject).Map.SeasonSet.Season[stSummer].FindTileBlock(S);
  S := FTileCoverItem.Covers[1].TileName;
  ComboBoxAutumnTileName.ItemIndex := TXProject(FProject).Map.SeasonSet.Season[stAutumn].FindTileBlock(S);
  S := FTileCoverItem.Covers[2].TileName;
  ComboBoxWinterTileName.ItemIndex := TXProject(FProject).Map.SeasonSet.Season[stWinter].FindTileBlock(S);
  S := FTileCoverItem.Covers[3].TileName;
  ComboBoxSpringTileName.ItemIndex := TXProject(FProject).Map.SeasonSet.Season[stSpring].FindTileBlock(S);
  EditFrequency.Color := clWindow;
  RestoreCOMBOBOXBackground;
end;

procedure TTileCoverForm.ButtonApplyClick(Sender: TObject);
begin
  FTileCoverItem.Frequency := StrToFloat(EditFrequency.Text);
  FTileCoverItem.Covers[0].TileName := ComboBoxSummerTileName.Items[ComboBoxSummerTileName.ItemIndex];
  FTileCoverItem.Covers[1].TileName := ComboBoxAutumnTileName.Items[ComboBoxAutumnTileName.ItemIndex];
  FTileCoverItem.Covers[2].TileName := ComboBoxWinterTileName.Items[ComboBoxWinterTileName.ItemIndex];
  FTileCoverItem.Covers[3].TileName := ComboBoxSpringTileName.Items[ComboBoxSpringTileName.ItemIndex];
  EditFrequency.Color := clWindow;
  RestoreCOMBOBOXBackground;
end;

procedure TTileCoverForm.FormDeactivate(Sender: TObject);
begin
  Hide;
end;

procedure TTileCoverForm.EditFrequencyChange(Sender: TObject);
begin
  EditFrequency.Color := clSilver;
end;

procedure TTileCoverForm.ComboBoxChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;

procedure TTileCoverForm.RestoreCOMBOBOXBackground;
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
