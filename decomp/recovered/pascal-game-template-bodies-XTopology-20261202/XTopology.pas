unit XTopology;
{ Source revision of GB007DAEF0_Q2 (game-template-bodies-231-20261123): the real unit XTopology with its types in
  their native order: the track points TXTopTrackPoints (TypeInfo 0x7D9D00, 16-byte elements), the neighbour record
  TXNeighbour (TypeInfo 0x7D9D30, size 0x1C, the track at 0x18), the zone class TXTopZone (VMT 0x7D9DE8, size 0x64,
  parent TObject, class TypeInfo 0x7D9E1C) and the topology class TXTopology (VMT 0x7D9F8C, size 0x54, parent
  TObject). Delphi 7 numbers a unit's anonymous types in declaration order, and every class declaration takes one
  number before its fields: TXTopZone is `.1`, its neighbour and hop arrays `.2`/`.3`, TXTopology `.4`, its zone and
  path maps `.5`..`.8` (inner and outer arrays), its zone array `.9` and its cell map `.01`/`.11` (the native records
  0x7D9D54..0x7D9F1C). Field names follow the accepted C3 views of these classes (C3TopologyStorage TZone/TTopology).
  The objects at 0x14, 0x38, 0x3C and 0x40 belong to classes that no installed source declares (XWorld.TXWorld; the
  OSW fork's TPersistentObjectList twice and TIntegerList); they are typed as their nearest declarable ancestors
  TObject and TPersistent (owner decision B2, 2026-12-02). }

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
    constructor dep_007D9FC4(ATopology: TXTopology);
    destructor dep_007DA104;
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
    destructor Destroy; override;
  end;

implementation

constructor TXTopZone.dep_007D9FC4(ATopology: TXTopology);
begin
end;

destructor TXTopZone.dep_007DA104;
begin
end;

destructor TXTopology.Destroy;
var
  I: Integer;
begin
  FQueue.Free;
  FWorkB.Free;
  FWorkA.Free;
  SetLength(FZoneMap, 0, 0);
  SetLength(FPathMap, 0, 0);
  SetLength(FCells, 0, 0);
  for I := High(FZones) downto 0 do
    FZones[I].dep_007DA104;
  SetLength(FZones, 0);
  inherited Destroy;
end;

end.
