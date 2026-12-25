unit frmNewMap;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TNewMapDlg.FormShow(Sender: TObject); {@006FEDE0}
begin
end;

procedure TNewMapDlg.ComboBoxSeasonLibSelect(Sender: TObject); {@006FF218}
begin
end;

procedure TNewMapDlg.CheckBoxRandomHeightFieldClick(Sender: TObject); {@006FF3F8}
begin
end;

procedure TNewMapDlg.ComboBoxMapWidthSelect(Sender: TObject); {@006FF414}
begin
end;

procedure TNewMapDlg.ComboBoxMapHeightSelect(Sender: TObject); {@006FF438}
begin
end;

procedure TNewMapDlg.ComboBoxInitialSeasonSelect(Sender: TObject); {@006FF294}
begin
end;

procedure TNewMapDlg.ComboBoxInitialTerrainSetSelect(Sender: TObject); {@006FF370}
begin
end;

procedure TNewMapDlg.ComboBoxInitialTerrainBlockSelect(Sender: TObject); {@006FF3B0}
begin
end;

procedure TNewMapDlg.FormCreate(Sender: TObject); {@006FF45C}
begin
end;

procedure TNewMapDlg.FormHide(Sender: TObject); {@006FF464}
begin
end;

procedure TNewMapDlg.CheckBoxChooseTerrainBlockClick(Sender: TObject); {@006FF468}
begin
end;

procedure TNewMapDlg.ButtonExportClick(Sender: TObject); {@006FF524}
begin
end;

procedure TNewMapDlg.ButtonImportClick(Sender: TObject); {@006FF5F4}
begin
end;

procedure TNewMapDlg.FillComboBoxDim(Index: Integer); {@006FEA04}
begin
end;

procedure TNewMapDlg.FillComboBoxSeasonLib(Index: Integer); {@006FEB38}
begin
end;

procedure TNewMapDlg.FillComboBoxInitialSeason(Index: Integer); {@006FEB9C}
begin
end;

procedure TNewMapDlg.FillComboBoxInitialTerrainSet(Index: Integer); {@006FEC58}
begin
end;

procedure TNewMapDlg.FillComboBoxInitialTerrainBlock(Index: Integer); {@006FECA0}
begin
end;

procedure TNewMapDlg.SetSeasonSet(Value: TXSeasonSet); {@006FE9FC}
begin
end;

procedure TNewMapDlg.SetEditAllowed(Value: Boolean); {@006FF0EC}
begin
end;

procedure TNewMapDlg.SetMap(Value: TXMap); {@006FF4F0}
begin
end;

procedure ReleaseNewMapDlg; {@006FE9BC}
begin
end;

function FormNewMapDlg: TNewMapDlg; {@006FE9D8}
begin
end;

end.
