unit XCliff;
{$I oc3.inc}

{ Cliff block sets (native unit XCliff, code 0x84F4F8..0x851FFF).
  PORT: TODO partial unit, only what XTerrainData / XSeason call. TXCliffBlockSetLibrary fields from
  port\decl\XCliff.pas; Sub_008509C4, Sub_00851228 and Sub_0085127C written from the disassembly of
  decomp/game-g/cossacks.exe. TXCliffBlockSet (blocks at +08, name +390, material library +3A8, loaded +3B4,
  counts +3CC, 0x71 slots) is not declared in port\decl and not ported: its members below are stubs; the
  unit needs OSWVectorFileObjects and XMaterialLibraryInterface (not ported) for the real layout. }

interface

uses
  Classes, SysUtils, OSWScene, OSWTexture;

type
  TXCliffBlockSet = class(TObject)
  public
    FName: String;                               { PORT: +390 in the game }
    FMaterialLibrary: TOSWMaterialLibrary;       { PORT: +3A8 in the game }
    FLoaded: Boolean;                            { PORT: +3B4 in the game }
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary);       { PORT: TODO }
    procedure Sub_0085014C;                                          { PORT: TODO load the blocks (162 bytes) }
    procedure Sub_008501F0;                                          { PORT: TODO unload }
    property Loaded: Boolean read FLoaded write FLoaded;
  end;

  TXCliffBlockSetLibrary = class(TList)
  public
    FVersion: Integer;                           { 10 }
    FFileName: String;                           { 14 }
    FOwnerObject: TOSWBaseSceneObject;           { 18 }
    FMaterialLibraryInterface: TObject;          { 1C TXMaterialLibraryInterface }
    FSeasonSetLibrary: TObject;                  { 20 }
    FNULLCliffBlockSet: TObject;                 { 24 TXCliffBlockSet }
    procedure Sub_008509C4;                                          { unload every set }
    function Sub_00851228(const Name: AnsiString): Integer;          { index by name (CompareStr) }
    function Sub_0085127C(const Name: AnsiString): TObject;          { set by name (nil) }
    property NULLCliffBlockSet: TObject read FNULLCliffBlockSet;
  end;

  { native VMT 0x84EB18 (parent TOSWBaseSceneObject, InstanceSize $B8): the water cell proxy of the terrain data.
    f3: Create, GetWaterManager and GetWaterOffset from the disassembly (0x851378, 0x851348, 0x85135C);
    PORT: the other virtual overrides of the native VMT are not ported yet. }
  TXWaterProxy = class(TOSWBaseSceneObject)
  public
    FTerrain: TObject;                           { A0 TXTerrain }
    FFlagA4: Boolean;                            { A4 }
    FValueA8: Pointer;                           { A8 }
    FValueAC: Pointer;                           { AC }
    FValueB0: Pointer;                           { B0 }
    FValueB4: Pointer;                           { B4 }
    constructor Create(AOwner: TComponent); override;                { 0x851378 }
    function GetWaterManager: TObject;                               { 0x851348 terrain +E0 }
    function GetWaterOffset: Single;                                 { 0x85135C }
  end;

implementation

uses XTerrain, XWater;

constructor TXWaterProxy.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FObjectStyle := [osDirectDraw];   { byte 0x8513E4 = 1 }
  FTerrain := nil;
  FFlagA4 := False;
  FValueA8 := nil;
  FValueAC := nil;
  FValueB0 := nil;
  FValueB4 := nil;
end;

function TXWaterProxy.GetWaterManager: TObject;
begin
  if FTerrain <> nil then
    Result := TXTerrain(FTerrain).FE0
  else
    Result := nil;
end;

function TXWaterProxy.GetWaterOffset: Single;
begin
  Result := TXWaterManager(GetWaterManager).Sub_00851CB8;
end;

procedure TXCliffBlockSet.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  FMaterialLibrary := Value;   { PORT: TODO the game also passes it on to the blocks }
end;

procedure TXCliffBlockSet.Sub_0085014C;
begin
  FLoaded := True;             { PORT: TODO 0x85014C also sets every block's material library and name }
end;

procedure TXCliffBlockSet.Sub_008501F0;
begin
end;

{ 0x8509C4 }
procedure TXCliffBlockSetLibrary.Sub_008509C4;
var
  I: Integer;
begin
  if Self = nil then
    Exit;
  for I := Count - 1 downto 0 do
    TXCliffBlockSet(Items[I]).Sub_008501F0;
end;

{ 0x851228 }
function TXCliffBlockSetLibrary.Sub_00851228(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if (Items[I] <> nil) and (CompareStr(TXCliffBlockSet(Items[I]).FName, Name) = 0) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x85127C }
function TXCliffBlockSetLibrary.Sub_0085127C(const Name: AnsiString): TObject;
var
  I: Integer;
begin
  Result := nil;
  I := Sub_00851228(Name);
  if I > -1 then
    Result := TObject(Items[I]);
end;

end.
