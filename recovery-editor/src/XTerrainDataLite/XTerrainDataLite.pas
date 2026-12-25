unit XTerrainDataLite;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, XMath, XTile, XTerrainData;

type
  TXTerrainDataLite = class;

  { InstanceSize 40 }
  TXTerrainDataLite = class(TObject)
  public
    FWidth: Integer; // +4
    FHeight: Integer; // +8
    FTag: Integer; // +C
    FTiles: Pointer; // +10
    FHeights: array of array of Single; // +14
    FOnReset: TNotifyEvent; // +18
    FPad20: array[0..7] of Byte; // +20
    destructor Destroy; overload; override; // @005B2F30
    constructor Create; // @005B2EF4
    function MakeTileCalculATIOns: TVector4i;
    function CheckRange(Index, Index2: Integer): Boolean; // @005B2F8C
    function IsInRange(Index, Index2: Integer): Boolean; // @005B2FD8
    function GetColorData(Index, Index2: Integer): TVector; // @005B3014
    procedure SetColorData(Index, Index2: Integer; const V: TVector);
    function GetTileInf(Index, Index2: Integer): TXTileInf; // @005B3060
    procedure SetTileInf(Index, Index2: Integer; const ATileInf: TXTileInf); // @005B30B0
    function GetHeightData(Index, Index2: Integer): Single; // @005B3108
    procedure SetHeightData(Index, Index2: Integer; Value: Single); // @005B3140
    procedure ResetTileData(Tile: Byte); // @005B3178
    procedure ResetHeightData(Value: Single); // @005B3214
    procedure ResetSmoothHeight;
    procedure SetSize(AWidth, AHeight: Integer); // @005B32C4
    procedure SetMapWidth(Value: Integer);
    procedure SetMapHeight(Value: Integer);
    procedure RaiseTerrain(Index, Index2: Integer; Square: Boolean; Radius: Byte; Delta: Single); // @005B3330
    procedure LowerTerrain(Index, Index2: Integer; Square: Boolean; Radius: Byte; Delta: Single); // @005B3350
    procedure Plateau(Index, Index2: Integer; Round: Boolean; Radius: Byte; Apply: Boolean); // @005B3378
    function GetRightHeight(Index, Index2: Integer): Single; // @005B3500
    procedure Smooth(Index, Index2: Integer; Round: Boolean; Radius: Byte); // @005B3608
    procedure QuadraticSeed(Index, Index2: Integer; Value: Boolean; AValue: Byte; Value2: Single); // @005B36D0
    procedure RandomHeight(Index, Index2: Integer; Round: Boolean; Radius: Byte; Delta: Single); // @005B3880
    procedure ResetRandomHeight;
    procedure LoadAsBinary(Stream: TStream; Legacy: Boolean); // @005B3B68
    procedure SaveAsBinary(Stream: TStream); // @005B3D18
    procedure SetTileData(const ATerrainUnion: TXTerrainUnion; var Res: Byte); // @005B42EC
    procedure DoOnDestroyTerrainData; // @005B43F8
    procedure DoOnChangeTerrainDataQuad(AValue, AValue2: Integer; TileChanged: Boolean); // @005B440C
    procedure LoadFromFile(const FileName: string);
    procedure SaveToFile(const FileName: string);
    property TileInf[Index, Index2: Integer]: TXTileInf read GetTileInf write SetTileInf;
    property ColorData[Index: Integer; Index2: Integer]: TVector read GetColorData; // ?
    property HeightData[Index: Integer; Index2: Integer]: Single read GetHeightData write SetHeightData;
    property RightHeight[Index: Integer; Index2: Integer]: Single read GetRightHeight; // ?
    property Height: Integer read FHeight write FHeight;
    property OnReset: TNotifyEvent read FOnReset write FOnReset;
    property Tag: Integer read FTag write FTag; // ?
    property Tiles: Pointer read FTiles write FTiles; // ?
    property Width: Integer read FWidth write FWidth;
  end;


implementation

uses
  OSWApplicationFileIO;

destructor TXTerrainDataLite.Destroy; {@005B2F30}
begin
end;

constructor TXTerrainDataLite.Create; {@005B2EF4}
begin
end;

function TXTerrainDataLite.MakeTileCalculATIOns: TVector4i;
begin
end;

function TXTerrainDataLite.CheckRange(Index, Index2: Integer): Boolean; {@005B2F8C}
begin
end;

function TXTerrainDataLite.IsInRange(Index, Index2: Integer): Boolean; {@005B2FD8}
begin
end;

function TXTerrainDataLite.GetColorData(Index, Index2: Integer): TVector; {@005B3014}
begin
end;

procedure TXTerrainDataLite.SetColorData(Index, Index2: Integer; const V: TVector);
begin
end;

function TXTerrainDataLite.GetTileInf(Index, Index2: Integer): TXTileInf; {@005B3060}
begin
end;

procedure TXTerrainDataLite.SetTileInf(Index, Index2: Integer; const ATileInf: TXTileInf); {@005B30B0}
begin
end;

function TXTerrainDataLite.GetHeightData(Index, Index2: Integer): Single; {@005B3108}
begin
end;

procedure TXTerrainDataLite.SetHeightData(Index, Index2: Integer; Value: Single); {@005B3140}
begin
end;

procedure TXTerrainDataLite.ResetTileData(Tile: Byte); {@005B3178}
begin
end;

procedure TXTerrainDataLite.ResetHeightData(Value: Single); {@005B3214}
begin
end;

procedure TXTerrainDataLite.ResetSmoothHeight;
var
  X, Y: Integer;
begin
  for X := -FWidth div 8 to FWidth div 8 do
    for Y := -FHeight div 8 to FHeight div 8 do
      Smooth(X * 4, Y * 4, False, 4);
end;

procedure TXTerrainDataLite.SetSize(AWidth, AHeight: Integer); {@005B32C4}
begin
end;

procedure TXTerrainDataLite.SetMapWidth(Value: Integer);
begin
end;

procedure TXTerrainDataLite.SetMapHeight(Value: Integer);
begin
end;

procedure TXTerrainDataLite.RaiseTerrain(Index, Index2: Integer; Square: Boolean; Radius: Byte; Delta: Single); {@005B3330}
begin
end;

procedure TXTerrainDataLite.LowerTerrain(Index, Index2: Integer; Square: Boolean; Radius: Byte; Delta: Single); {@005B3350}
begin
end;

procedure TXTerrainDataLite.Plateau(Index, Index2: Integer; Round: Boolean; Radius: Byte; Apply: Boolean); {@005B3378}
begin
end;

function TXTerrainDataLite.GetRightHeight(Index, Index2: Integer): Single; {@005B3500}
begin
end;

procedure TXTerrainDataLite.Smooth(Index, Index2: Integer; Round: Boolean; Radius: Byte); {@005B3608}
begin
end;

procedure TXTerrainDataLite.QuadraticSeed(Index, Index2: Integer; Value: Boolean; AValue: Byte; Value2: Single); {@005B36D0}
begin
end;

procedure TXTerrainDataLite.RandomHeight(Index, Index2: Integer; Round: Boolean; Radius: Byte; Delta: Single); {@005B3880}
begin
end;

procedure TXTerrainDataLite.ResetRandomHeight;
var
  I, X, Y: Integer;
begin
  ResetHeightData(0);
  for I := 0 to FHeight * FWidth div 100 do
  begin
    X := Random(FWidth + 1) - FWidth div 2;
    Y := Random(FHeight + 1) - FHeight div 2;
    QuadraticSeed(X, Y, BinToBool(Random(2)), Random(20), BinToSign(Random(2)) * Random);
  end;
  for I := 0 to FHeight * FWidth div 1000 do
  begin
    X := Random(FWidth + 1) - FWidth div 2;
    Y := Random(FHeight + 1) - FHeight div 2;
    QuadraticSeed(X, Y, BinToBool(Random(2)), Random(20), BinToSign(Random(2)) * Random);
  end;
  ResetSmoothHeight;
end;

procedure TXTerrainDataLite.LoadAsBinary(Stream: TStream; Legacy: Boolean); {@005B3B68}
begin
end;

procedure TXTerrainDataLite.SaveAsBinary(Stream: TStream); {@005B3D18}
begin
end;

procedure TXTerrainDataLite.SetTileData(const ATerrainUnion: TXTerrainUnion; var Res: Byte); {@005B42EC}
begin
end;

procedure TXTerrainDataLite.DoOnDestroyTerrainData; {@005B43F8}
begin
end;

procedure TXTerrainDataLite.DoOnChangeTerrainDataQuad(AValue, AValue2: Integer; TileChanged: Boolean); {@005B440C}
begin
end;

procedure TXTerrainDataLite.LoadFromFile(const FileName: string);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName);
    try
      LoadAsBinary(Stream, False);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXTerrainDataLite.SaveToFile(const FileName: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate);
  try
    SaveAsBinary(Stream);
  finally
    Stream.Free;
  end;
end;

end.
