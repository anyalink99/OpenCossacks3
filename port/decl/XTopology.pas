unit XTopology;
{$I oc3.inc}
{ Source revision of TZone.Destroy (save-replay-20-storage, pascal-topology-storage/C3TopologyStorage.pas, 0x7DA104):
  the zone destructor in the real unit XTopology as TXTopZone.Destroy. The unit's types and their complete field
  layouts are the XTopology revision's (game-template-bodies-XTopology-20261202, unchanged): the track points
  TXTopTrackPoints (TypeInfo 0x7D9D00), the neighbour record TXNeighbour (TypeInfo 0x7D9D30), the zone class
  TXTopZone (VMT 0x7D9DE8, size 0x64, parent TObject) and the topology class TXTopology (VMT 0x7D9F8C, size 0x54,
  parent TObject). TXTopZone is `.1` and its neighbour and hop arrays are `.2`/`.3` (the native records 0x7D9D54 and
  0x7D9D78, unit XTopology), which this body reads; TXTopology is `.4`.
  The destructor is not virtual: TXTopZone's VMT keeps TObject.Destroy in its vmtDestroy slot and TXTopology.Destroy
  (0x7DAEF0) calls 0x7DA104 directly, so it is declared without `override` (it hides TObject.Destroy; compiler
  warning W1010). Of the classes' other methods none is needed here and none is declared. }

interface

uses
  Classes;

type
  TXTopology = class;

  TXTopTrackPoint = record
    X, Y, Z: Single;                          { 00 }
    Enabled: Boolean;                         { 0C }
  end;
  TXTopTrackPoints = array of TXTopTrackPoint;

  TXNeighbour = record
    Target: Integer;                          { 00 }
    Ready: Boolean;                           { 04 }
    X0, Y0, X1, Y1: Integer;                  { 08 }
    Track: TXTopTrackPoints;                  { 18 }
  end;

  TXTopHop = record
    Target, Cost: Integer;
  end;

  TXTopZone = class(TObject)
    FIndex: Integer;                          { 04 }
    FCount: Integer;                          { 08 }
    FSeedX, FSeedY: Single;                   { 0C }
    FCenterX, FCenterY: Single;               { 14 }
    FCostX, FCostY: Single;                   { 1C }
    F24: Single;                              { 24 }
    F28: Integer;                             { 28 }
    F2C, F2D, F2E: Boolean;                   { 2C }
    FVisited: Boolean;                        { 2F }
    F30, F31: Boolean;                        { 30 }
    FRegular: Boolean;                        { 32 }
    F34: Integer;                             { 34 }
    FMinX, FMaxX, FMinY, FMaxY: Integer;      { 38 }
    FMasks: PByte;                            { 48 }
    FComponent: Integer;                      { 4C }
    FTopology: TXTopology;                    { 50 }
    FNeighbours: array of TXNeighbour;        { 54 }
    FHops: array of TXTopHop;                 { 58 }
    FRoute: TXTopTrackPoints;                 { 5C }
    FAlternative: TXTopTrackPoints;           { 60 }
    destructor Destroy;
  end;

  TXTopologyCell = record
    ZoneIndex, PathIndex: Integer;
  end;

  TXTopology = class(TObject)
    FWidth, FHeight: Integer;                 { 04 }
    FZoneSize: Integer;                       { 0C }
    FMaxRadius: Integer;                      { 10 }
    FWorld: TObject;                          { 14 }
    FOwner: Pointer;                          { 18 }
    FOtherValue: Integer;                     { 1C }
    FMode: Integer;                           { 20 }
    FOtherIndex: Integer;                     { 24 }
    FMaskMode: Integer;                       { 28 }
    FMaskCount: Integer;                      { 2C }
    FHopRadius: Integer;                      { 30 }
    FCurrentZone: Integer;                    { 34 }
    FWorkA: TPersistent;                      { 38 }
    FWorkB: TPersistent;                      { 3C }
    FQueue: TPersistent;                      { 40 }
    FZoneMap: array of array of Integer;      { 44 }
    FPathMap: array of array of Integer;      { 48 }
    FZones: array of TXTopZone;               { 4C }
    FCells: array of array of TXTopologyCell; { 50 }
  end;

implementation

destructor TXTopZone.Destroy;
begin
  if FMasks <> nil then
    FreeMem(FMasks);
  SetLength(FAlternative, 0);
  SetLength(FRoute, 0);
  SetLength(FHops, 0);
  SetLength(FNeighbours, 0);
  inherited Destroy;
end;

end.
