unit frmNewMap;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, XMap, XSeason,
  XSeasonType, XTerrain;

type
  TNewMapDlg = class(TForm)
    OKBtn: TButton;
    CancelBtn: TButton;
    Bevel: TBevel;
    LabelTiles: TLabel;
    ComboBoxSeasonLib: TComboBox;
    LabelInitialSeason: TLabel;
    ComboBoxInitialSeason: TComboBox;
    CheckBoxRandomHeightField: TCheckBox;
    ComboBoxMapWidth: TComboBox;
    ComboBoxMapHeight: TComboBox;
    LabelWidth: TLabel;
    LabelHeight: TLabel;
    LabelInitialTerrainSet: TLabel;
    ComboBoxInitialTerrainSet: TComboBox;
    ComboBoxInitialTerrainBlock: TComboBox;
    LabelInitialTerrainBlock: TLabel;
    Bevel1: TBevel;
    CheckBoxChooseTerrainBlock: TCheckBox;
    ButtonExport: TButton;
    ButtonImport: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    procedure FormShow(Sender: TObject);
    procedure ComboBoxSeasonLibSelect(Sender: TObject);
    procedure CheckBoxRandomHeightFieldClick(Sender: TObject);
    procedure ComboBoxMapWidthSelect(Sender: TObject);
    procedure ComboBoxMapHeightSelect(Sender: TObject);
    procedure ComboBoxInitialSeasonSelect(Sender: TObject);
    procedure ComboBoxInitialTerrainSetSelect(Sender: TObject);
    procedure ComboBoxInitialTerrainBlockSelect(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormHide(Sender: TObject);
    procedure CheckBoxChooseTerrainBlockClick(Sender: TObject);
    procedure ButtonExportClick(Sender: TObject);
    procedure ButtonImportClick(Sender: TObject);
  private
    FEditAllowed: Boolean;
    FTerrain: TXTerrain;
    FSeasonSet: TXSeasonSet;
    FSeasonSetLibrary: TXSeasonSetLibrary;
    FMap: TXMap;
    FReserved: Byte;
    FMapWidth: Byte;
    FMapHeight: Byte;
    FTerrainBlock: Byte;
    FRandomHeight: Boolean;
    FChooseTerrainBlock: Boolean;
    procedure FillComboBoxDim(Index: Integer);
    procedure FillComboBoxSeasonLib(Index: Integer);
    procedure FillComboBoxInitialSeason(Index: Integer);
    procedure FillComboBoxInitialTerrainSet(Index: Integer);
    procedure FillComboBoxInitialTerrainBlock(Index: Integer);
  public
    procedure SetSeasonSet(Value: TXSeasonSet);
    procedure SetEditAllowed(Value: Boolean);
    procedure SetMap(Value: TXMap);
    property EditAllowed: Boolean read FEditAllowed write SetEditAllowed;
    property Terrain: TXTerrain read FTerrain write FTerrain;
    property SeasonSet: TXSeasonSet read FSeasonSet write SetSeasonSet;
    property SeasonSetLibrary: TXSeasonSetLibrary read FSeasonSetLibrary write FSeasonSetLibrary;
    property Map: TXMap read FMap write SetMap;
    property MapWidth: Byte read FMapWidth;
    property MapHeight: Byte read FMapHeight;
    property TerrainBlock: Byte read FTerrainBlock;
    property RandomHeight: Boolean read FRandomHeight;
    property ChooseTerrainBlock: Boolean read FChooseTerrainBlock;
  end;

procedure ReleaseNewMapDlg;
function FormNewMapDlg: TNewMapDlg;

implementation

uses
  XTerrainData, XTile, XCliff, XResource, XProject, XMisc, OSWApplicationFileIO, WinMain;

{$R *.dfm}

var
  vNewMapDlg: TNewMapDlg;

resourcestring
  SCreateNewMap = 'Create New Map';
  SEditMap = 'Edit Map';

procedure ReleaseNewMapDlg;
begin
  if vNewMapDlg <> nil then
  begin
    vNewMapDlg.Free;
    vNewMapDlg := nil;
  end;
end;

function FormNewMapDlg: TNewMapDlg;
begin
  if vNewMapDlg = nil then
    vNewMapDlg := TNewMapDlg.Create(nil);
  Result := vNewMapDlg;
end;

procedure TNewMapDlg.SetSeasonSet(Value: TXSeasonSet);
begin
  FSeasonSet := Value;
end;

procedure TNewMapDlg.FillComboBoxDim(Index: Integer);
var
  I: Integer;
begin
  ComboBoxMapWidth.Clear;
  ComboBoxMapHeight.Clear;
  for I := Low(cMapSizes) to High(cMapSizes) do
  begin
    ComboBoxMapWidth.Items.Add(cMapSizes[I] + ' (' + IntToStr(cMapSizeN[I]) + ')');
    ComboBoxMapHeight.Items.Add(cMapSizes[I] + ' (' + IntToStr(cMapSizeN[I]) + ')');
  end;
  ComboBoxMapWidth.ItemIndex := Index;
  ComboBoxMapHeight.ItemIndex := Index;
end;

procedure TNewMapDlg.FillComboBoxSeasonLib(Index: Integer);
var
  I: Integer;
begin
  ComboBoxSeasonLib.Clear;
  for I := 0 to FSeasonSetLibrary.Count - 1 do
    ComboBoxSeasonLib.Items.Add(FSeasonSetLibrary.GetSet(I).Name);
  ComboBoxSeasonLib.ItemIndex := Index;
end;

procedure TNewMapDlg.FillComboBoxInitialSeason(Index: Integer);
var
  I: TXSeasonType;
begin
  ComboBoxInitialSeason.Clear;
  for I := Low(TXSeasonType) to High(TXSeasonType) do
    if FSeasonSetLibrary.GetDefaultSet.Season[I] <> nil then
      ComboBoxInitialSeason.Items.Add(SeasonTypesAsString(I));
  ComboBoxInitialSeason.ItemIndex := ComboBoxInitialSeason.Items.IndexOf(SeasonTypeToStr(TXSeasonType(Index)));
end;

procedure TNewMapDlg.FillComboBoxInitialTerrainSet(Index: Integer);
begin
  ComboBoxInitialTerrainSet.Clear;
  ComboBoxInitialTerrainSet.Items.Add(FSeasonSet.GetDefaultSeason.SetName);
  ComboBoxInitialTerrainSet.ItemIndex := Index;
end;

procedure TNewMapDlg.FillComboBoxInitialTerrainBlock(Index: Integer);
var
  I: Integer;
begin
  ComboBoxInitialTerrainBlock.Clear;
  for I := 0 to FSeasonSet.GetDefaultSeason.GetCount - 1 do
    with FSeasonSet.GetDefaultSeason do
      ComboBoxInitialTerrainBlock.Items.Add('Tile  block: ' + TileBlock[I].TileBlockName + ' ' + 'Cliff block set: ' +
        CliffBlockSet[I].Name);
  ComboBoxInitialTerrainBlock.ItemIndex := Index;
  if not CheckBoxChooseTerrainBlock.Checked then
    ComboBoxInitialTerrainBlock.ItemIndex := -1;
end;

procedure TNewMapDlg.FormShow(Sender: TObject);
begin
  ComboBoxInitialTerrainSet.Enabled := False;
  if FEditAllowed then
  begin
    FSeasonSetLibrary := MainForm.Project.Resource.SeasonSetLibrary;
    SetSeasonSet(MainForm.Project.Map.SeasonSet);
    ComboBoxMapHeight.Clear;
    ComboBoxMapHeight.Items.Add(IntToStr(MainForm.Project.Terrain.Height));
    ComboBoxMapHeight.ItemIndex := 0;
    ComboBoxMapWidth.Clear;
    ComboBoxMapWidth.Items.Add(IntToStr(MainForm.Project.Terrain.Width));
    ComboBoxMapWidth.ItemIndex := 0;
    FRandomHeight := CheckBoxRandomHeightField.Checked;
    ComboBoxSeasonLib.Clear;
    ComboBoxSeasonLib.Items.Add(FSeasonSet.Name);
    ComboBoxSeasonLib.ItemIndex := 0;
    FillComboBoxInitialSeason(Ord(FSeasonSet.SeasonIndex));
    FillComboBoxInitialTerrainSet(0);
    FillComboBoxInitialTerrainBlock(FSeasonSet.GetDefaultSeason.DefaultIndex);
    CheckBoxChooseTerrainBlock.Checked := False;
    CheckBoxChooseTerrainBlock.Enabled := True;
    ComboBoxInitialTerrainBlock.ItemIndex := -1;
    ComboBoxInitialTerrainBlock.Enabled := False;
    LabelInitialTerrainBlock.Enabled := False;
  end
  else
  begin
    FSeasonSetLibrary := MainForm.Project.Resource.SeasonSetLibrary;
    SetSeasonSet(FSeasonSetLibrary.GetDefaultSet);
    FillComboBoxDim(5);
    FillComboBoxSeasonLib(FSeasonSetLibrary.DefaultIndex);
    FillComboBoxInitialSeason(Ord(FSeasonSet.SeasonIndex));
    FillComboBoxInitialTerrainSet(0);
    FillComboBoxInitialTerrainBlock(FSeasonSet.GetDefaultSeason.DefaultIndex);
    FRandomHeight := CheckBoxRandomHeightField.Checked;
    FMapWidth := cMapSizeIndex[ComboBoxMapWidth.ItemIndex];
    FMapHeight := cMapSizeIndex[ComboBoxMapHeight.ItemIndex];
    CheckBoxChooseTerrainBlock.Checked := True;
    CheckBoxChooseTerrainBlock.Enabled := False;
    ComboBoxInitialTerrainBlock.Enabled := True;
    LabelInitialTerrainBlock.Enabled := True;
  end;
  FChooseTerrainBlock := CheckBoxChooseTerrainBlock.Checked;
end;

procedure TNewMapDlg.SetEditAllowed(Value: Boolean);
begin
  FEditAllowed := Value;
  CheckBoxRandomHeightField.Checked := False;
  if FEditAllowed then
  begin
    Caption := SEditMap;
    ComboBoxMapWidth.Enabled := False;
    ComboBoxMapHeight.Enabled := False;
    ComboBoxSeasonLib.Enabled := False;
    ComboBoxInitialSeason.Enabled := True;
    ComboBoxInitialTerrainSet.Enabled := True;
    ComboBoxInitialTerrainBlock.Enabled := True;
  end
  else
  begin
    Caption := SCreateNewMap;
    ComboBoxMapWidth.Enabled := True;
    ComboBoxMapHeight.Enabled := True;
    ComboBoxSeasonLib.Enabled := True;
    ComboBoxInitialSeason.Enabled := True;
    ComboBoxInitialTerrainSet.Enabled := True;
    ComboBoxInitialTerrainBlock.Enabled := True;
  end;
end;

procedure TNewMapDlg.ComboBoxSeasonLibSelect(Sender: TObject);
begin
  FSeasonSetLibrary.SetDefaultIndex(ComboBoxSeasonLib.ItemIndex);
  SetSeasonSet(FSeasonSetLibrary.GetDefaultSet);
  FillComboBoxInitialSeason(Ord(FSeasonSetLibrary.GetDefaultSet.SeasonIndex));
  FillComboBoxInitialTerrainSet(0);
  FillComboBoxInitialTerrainBlock(FSeasonSetLibrary.GetDefaultSet.GetDefaultSeason.DefaultIndex);
  ComboBoxInitialSeasonSelect(Sender);
end;

procedure TNewMapDlg.ComboBoxInitialSeasonSelect(Sender: TObject);
begin
  FSeasonSet.SetDefaultIndex(StrToSeasonType(ComboBoxInitialSeason.Items[ComboBoxInitialSeason.ItemIndex]));
  FTerrain.Update;
  ComboBoxInitialTerrainSet.Clear;
  ComboBoxInitialTerrainBlock.Clear;
  if FSeasonSet.GetDefaultSeason <> nil then
  begin
    FillComboBoxInitialTerrainSet(0);
    FillComboBoxInitialTerrainBlock(FSeasonSetLibrary.GetDefaultSet.GetDefaultSeason.DefaultIndex);
  end;
  ComboBoxInitialTerrainBlockSelect(Sender);
end;

procedure TNewMapDlg.ComboBoxInitialTerrainSetSelect(Sender: TObject);
begin
  FSeasonSet.GetDefaultSeason.DefaultIndex := ComboBoxInitialTerrainBlock.ItemIndex;
  FillComboBoxInitialTerrainBlock(FSeasonSetLibrary.GetDefaultSet.GetDefaultSeason.DefaultIndex);
end;

procedure TNewMapDlg.ComboBoxInitialTerrainBlockSelect(Sender: TObject);
begin
  if ComboBoxInitialTerrainBlock.Enabled then
    FTerrainBlock := ComboBoxInitialTerrainBlock.ItemIndex;
  FSeasonSet.GetDefaultSeason.DefaultIndex := ComboBoxInitialTerrainBlock.ItemIndex;
end;

procedure TNewMapDlg.CheckBoxRandomHeightFieldClick(Sender: TObject);
begin
  FRandomHeight := CheckBoxRandomHeightField.Checked;
end;

procedure TNewMapDlg.ComboBoxMapWidthSelect(Sender: TObject);
begin
  FMapWidth := cMapSizeIndex[ComboBoxMapWidth.ItemIndex];
end;

procedure TNewMapDlg.ComboBoxMapHeightSelect(Sender: TObject);
begin
  FMapHeight := cMapSizeIndex[ComboBoxMapHeight.ItemIndex];
end;

procedure TNewMapDlg.FormCreate(Sender: TObject);
begin
  FEditAllowed := False;
end;

procedure TNewMapDlg.FormHide(Sender: TObject);
begin
end;

procedure TNewMapDlg.CheckBoxChooseTerrainBlockClick(Sender: TObject);
begin
  if CheckBoxChooseTerrainBlock.Checked then
    with ComboBoxInitialTerrainBlock do
    begin
      Enabled := True;
      LabelInitialTerrainBlock.Enabled := True;
      ItemIndex := FSeasonSet.GetDefaultSeason.DefaultIndex;
      FChooseTerrainBlock := True;
    end
  else
    with ComboBoxInitialTerrainBlock do
    begin
      Enabled := False;
      LabelInitialTerrainBlock.Enabled := False;
      ItemIndex := -1;
      FChooseTerrainBlock := False;
    end;
end;

procedure TNewMapDlg.SetMap(Value: TXMap);
begin
  FMap := Value;
  ButtonExport.Enabled := FMap <> nil;
  ButtonImport.Enabled := FMap <> nil;
end;

procedure TNewMapDlg.ButtonExportClick(Sender: TObject);
var
  Stream: TStream;
begin
  if (FMap <> nil) and SaveDialog.Execute and FileCreateValid(SaveDialog.FileName) then
  begin
    Stream := CreateFileStream(SaveDialog.FileName, fmCreate);
    try
      FMap.ExportToBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TNewMapDlg.ButtonImportClick(Sender: TObject);
var
  Stream: TStream;
begin
  if (FMap <> nil) and OpenDialog.Execute and FileStreamExists(OpenDialog.FileName) then
  begin
    Stream := CreateFileStream(OpenDialog.FileName);
    try
      FMap.ImportFromBinStream(Stream);
      Close;
    finally
      Stream.Free;
    end;
  end;
end;

initialization

finalization
  ReleaseNewMapDlg;

end.
