unit GB007DAD44_Q2;

interface

type
  { XWorld: TX3DArray / TXQuadTree (12 bytes, managed field at 8) }
  TX3DArray = array of array of array of Integer;
  TXQuadTree = record
    Size: Integer;
    Kind: Byte;
    Cells: TX3DArray;
  end;

  { XWorld.TXWorld (class slot 007D70BC) }
  TC007D70BC = class(TObject)
  public
    function dep_007D9C20(Size: Integer; Kind: Byte): TXQuadTree;
  end;

  { OSWPersistentClasses.TPersistentObjectList (class slot 0089D1DC) }
  TC0089D1DC = class(TObject)
  public
    constructor dep_0089DD0C;
  end;

  { OSWVectorLists.TIntegerList (class slot 004A8D5C) }
  TC004A8D5C = class(TObject)
  private
    F04: Pointer;
    FCount: Integer;                  { 08 }
    FCapacity: Integer;               { 0C }
    FGrowthDelta: Integer;            { 10 }
    FBufferItem: Pointer;             { 14 }
    FOptions: Byte;                   { 18 }
    F19: Boolean;                     { 19, True after TBaseList.Create }
  public
    constructor dep_004AA4E4;
  end;

  TXTopology = class;

  { XTopology.TXTopTrackPoints: 16-byte track points }
  TXTopTrackPoint = record
    X, Y, Z, W: Single;
  end;
  TXTopTrackPoints = array of TXTopTrackPoint;

  { XTopology.TXNeighbour (28 bytes, managed field at 24) }
  TXNeighbour = record
    Data: array[0..5] of Integer;
    Track: TXTopTrackPoints;
  end;

  TXZoneLink = record
    A, B: Integer;
  end;

  { XTopology.TXTopZone (VMT 007D9DE8, 100 bytes) }
  TXTopZone = class(TObject)
  private
    FIndex: Integer;                  { 04 }
    F08: Integer;                     { 08 }
    FX: Single;                       { 0C }
    FY: Single;                       { 10 }
    F14: Integer;
    F18: Integer;
    F1C: Integer;
    F20: Integer;
    F24: Integer;
    F28: Integer;
    F2C: array[0..6] of Boolean;
    F34: Integer;
    FMinX: Integer;                   { 38 }
    FMaxX: Integer;                   { 3C }
    FMinY: Integer;                   { 40 }
    FMaxY: Integer;                   { 44 }
    FCells: Pointer;                  { 48 }
    F4C: Integer;
    FTopology: TXTopology;            { 50 }
    FNeighbours: array of TXNeighbour;{ 54 }
    FLinks: array of TXZoneLink;      { 58 }
    FTrack: TXTopTrackPoints;         { 5C }
    FTrack2: TXTopTrackPoints;        { 60 }
  public
    constructor dep_007D9FC4(ATopology: TXTopology);
    destructor dep_007DA104;
  end;
  TXTopZoneClass = class of TXTopZone;

  { XTopology.TXTopology (VMT 007D9F8C, 84 bytes) }
  TXTopology = class(TObject)
  private
    F04: Integer;
    F08: Integer;
    F0C: Integer;
    F10: Integer;
    FWorld: TC007D70BC;               { 14 }
    F18: Integer;
    F1C: Integer;
    F20: Integer;
    F24: Integer;
    F28: Integer;
    F2C: Integer;
    F30: Integer;
    F34: Integer;
    F38: TObject;                     { 38 TPersistentObjectList }
    F3C: TObject;                     { 3C TPersistentObjectList }
    F40: TC004A8D5C;                  { 40 TIntegerList }
    F44: array of array of Integer;   { 44 }
    F48: array of array of Integer;   { 48 }
    FZones: array of TXTopZone;       { 4C }
    FLinks: array of array of TXZoneLink; { 50 }
    procedure dep_007DB364(AWidth, AHeight: Integer);
  public
    constructor Create(AWorld: TObject; AWidth, AHeight: Integer);
    destructor Destroy; override;
    function AddZone(X, Y: Single): TXTopZone;
  end;

var
  dep_007D9D9C: TXTopZoneClass;      { TXTopZone class reference slot }

implementation

function TC007D70BC.dep_007D9C20(Size: Integer; Kind: Byte): TXQuadTree;
begin
end;

constructor TC0089D1DC.dep_0089DD0C;
begin
end;

constructor TC004A8D5C.dep_004AA4E4;
begin
end;

constructor TXTopZone.dep_007D9FC4(ATopology: TXTopology);
begin
end;

destructor TXTopZone.dep_007DA104;
begin
end;

procedure TXTopology.dep_007DB364(AWidth, AHeight: Integer);
begin
end;

constructor TXTopology.Create(AWorld: TObject; AWidth, AHeight: Integer);
var
  I, J: Integer;
begin
  F0C := 15;
  F10 := 15;
  FWorld := nil;
  F18 := 90;
  F1C := 70;
  F28 := 7;
  F2C := 0;
  F30 := 0;
  F34 := -1;
  dep_007DB364(AWidth, AHeight);
  for I := 0 to AWidth - 1 do
    for J := 0 to AHeight - 1 do
    begin
      F44[I][J] := -1;
      F48[I][J] := -1;
      FLinks[I][J].A := -1;
      FLinks[I][J].B := -1;
    end;
  SetLength(FZones, 0);
  F38 := TC0089D1DC.dep_0089DD0C;
  F3C := TC0089D1DC.dep_0089DD0C;
  F40 := TC004A8D5C.dep_004AA4E4;
  F40.F19 := False;
  if AWorld is TC007D70BC then
  begin
    FWorld := TC007D70BC(AWorld);
    FWorld.dep_007D9C20(F18, 6);
    FWorld.dep_007D9C20(F1C, 6);
    F20 := 0;
    F24 := 1;
  end;
end;

destructor TXTopology.Destroy;
var
  I: Integer;
begin
  F40.Free;
  F3C.Free;
  F38.Free;
  SetLength(F44, 0, 0);
  SetLength(F48, 0, 0);
  SetLength(FLinks, 0, 0);
  for I := High(FZones) downto 0 do
    FZones[I].dep_007DA104;
  SetLength(FZones, 0);
  inherited Destroy;
end;

function TXTopology.AddZone(X, Y: Single): TXTopZone;
var
  N: Integer;
begin
  N := High(FZones);
  SetLength(FZones, N + 2);
  FZones[N + 1] := dep_007D9D9C.dep_007D9FC4(Self);
  FZones[N + 1].FX := X;
  FZones[N + 1].FY := Y;
  FZones[N + 1].FIndex := N + 1;
  Result := FZones[N + 1];
end;

end.
