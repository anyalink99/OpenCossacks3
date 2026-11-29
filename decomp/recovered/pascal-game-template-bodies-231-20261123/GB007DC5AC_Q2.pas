unit GB007DC5AC_Q2;

interface

type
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
    FWorld: TObject;                  { 14 }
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
    F40: TObject;                     { 40 TIntegerList }
    F44: array of array of Integer;   { 44 }
    F48: array of array of Integer;   { 48 }
    FZones: array of TXTopZone;       { 4C }
    FLinks: array of array of TXZoneLink; { 50 }
  public
    destructor Destroy; override;
    function AddZone(X, Y: Single): TXTopZone;
  end;

var
  dep_007D9D9C: TXTopZoneClass;      { TXTopZone class reference slot }

implementation

constructor TXTopZone.dep_007D9FC4(ATopology: TXTopology);
begin
end;

destructor TXTopZone.dep_007DA104;
begin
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

end.
