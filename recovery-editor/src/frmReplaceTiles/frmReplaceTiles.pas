unit frmReplaceTiles;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XProject;

type
  TReplaceTilesDlg = class(TForm)
    ComboBoxOldTile: TComboBox;
    ComboBoxNewTile: TComboBox;
    LabelOldTile: TLabel;
    LabelNewTile: TLabel;
    CheckBoxSwapBothTiles: TCheckBox;
    ButtonOk: TButton;
    ButtonCancel: TButton;
    EditOldTileIndex: TEdit;
    EditNewTileIndex: TEdit;
    procedure ComboBoxOldTileChange(Sender: TObject);
    procedure ComboBoxNewTileChange(Sender: TObject);
    procedure ButtonOkClick(Sender: TObject);
    procedure ButtonCancelClick(Sender: TObject);
  private
    FProject: TXProject;
    procedure SetProject(Value: TXProject);
    procedure FillCOMBOBOX;
  public
    property Project: TXProject read FProject write SetProject;
  end;

var
  vReplaceTilesDlg: TReplaceTilesDlg;

function FormReplaceTilesDlg: TReplaceTilesDlg;
procedure ReleaseReplaceTilesDlg;

implementation

uses
  XTerrainData, XTile;

{$R *.dfm}

procedure ReleaseReplaceTilesDlg;
begin
  if Assigned(vReplaceTilesDlg) then
  begin
    vReplaceTilesDlg.Free;
    vReplaceTilesDlg := nil;
  end;
end;

function FormReplaceTilesDlg: TReplaceTilesDlg;
begin
  if not Assigned(vReplaceTilesDlg) then
    vReplaceTilesDlg := TReplaceTilesDlg.Create(nil);
  Result := vReplaceTilesDlg;
end;

procedure TReplaceTilesDlg.SetProject(Value: TXProject);
begin
  FProject := Value;
  FillCOMBOBOX;
end;

procedure TReplaceTilesDlg.FillCOMBOBOX;
var
  I: Integer;
  TerrainSet: TXTerrainSet;
begin
  if Assigned(FProject) then
  begin
    ComboBoxOldTile.Clear;
    ComboBoxNewTile.Clear;
    for I := 0 to FProject.Map.SeasonSet.DefaultSeason.Count - 1 do
    begin
      TerrainSet := FProject.Map.SeasonSet.DefaultSeason;
      ComboBoxOldTile.Items.Add('Tile  block : ' + TerrainSet.TileBlock[I].TileBlockName + ' ' + 'Cliff block set : ' + TerrainSet.CliffBlockSet[I].Name);
      ComboBoxNewTile.Items.Add('Tile  block : ' + TerrainSet.TileBlock[I].TileBlockName + ' ' + 'Cliff block set : ' + TerrainSet.CliffBlockSet[I].Name);
    end;
    ComboBoxOldTile.ItemIndex := -1;
    ComboBoxNewTile.ItemIndex := -1;
  end;
end;

procedure TReplaceTilesDlg.ComboBoxOldTileChange(Sender: TObject);
begin
  EditOldTileIndex.Text := IntToStr(ComboBoxOldTile.ItemIndex);
end;

procedure TReplaceTilesDlg.ComboBoxNewTileChange(Sender: TObject);
begin
  EditNewTileIndex.Text := IntToStr(ComboBoxNewTile.ItemIndex);
end;

procedure TReplaceTilesDlg.ButtonOkClick(Sender: TObject);
var
  OldTile, NewTile: Integer;
  X, Z, I, J: Integer;
  TileInf: TXTileInf;
begin
  if Assigned(FProject) then
  begin
    OldTile := StrToIntDef(EditOldTileIndex.Text, 0);
    NewTile := StrToIntDef(EditNewTileIndex.Text, 0);
    if (OldTile >= 0) and (OldTile < FProject.Map.SeasonSet.DefaultSeason.Count) and
      (NewTile >= 0) and (NewTile < FProject.Map.SeasonSet.DefaultSeason.Count) then
      for X := 0 to FProject.Map.Terrain.TerrainData.Width - 1 do
        for Z := 0 to FProject.Map.Terrain.TerrainData.Height - 1 do
        begin
          TileInf := FProject.Map.Terrain.TerrainData.TileInf[X, Z];
          for I := 0 to 1 do
            for J := 0 to 1 do
              if TileInf.Tiles[I, J] = OldTile then
                TileInf.Tiles[I, J] := NewTile
              else if CheckBoxSwapBothTiles.Checked and (TileInf.Tiles[I, J] = NewTile) then
                TileInf.Tiles[I, J] := OldTile;
          FProject.Map.Terrain.TerrainData.TileInf[X, Z] := TileInf;
        end;
  end;
end;

procedure TReplaceTilesDlg.ButtonCancelClick(Sender: TObject);
begin
  Hide;
end;

initialization

finalization
  ReleaseReplaceTilesDlg;

end.
