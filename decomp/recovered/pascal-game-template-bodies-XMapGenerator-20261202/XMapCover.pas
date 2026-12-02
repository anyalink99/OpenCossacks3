unit XMapCover;

{ TXTerrainLocalParamsItem (VMT 0x72DF60, size 0x40, parent TCollectionItem, class TypeInfo 0x72DFAC, unit XMapCover):
  the local terrain parameters of one map region, the element class of the generator's local parameter map. Fields
  and published properties as the native class TypeInfo records them (13 properties reading and writing the fields
  0x0C..0x3C directly). The unit's other classes are not used here. }

interface

uses Classes;

type
  TXTerrainLocalParamsItem = class(TCollectionItem)
  private
    FName: string;                            { 0C }
    FHillPointsDensity: Single;               { 10 }
    FMaxHillsHeight: Single;                  { 14 }
    FHillsHeightFactor: Single;               { 18 }
    FGlobalMixFactor: Single;                 { 1C }
    FLocalMixFactor: Single;                  { 20 }
    FOffsetRadius: Single;                    { 24 }
    FSmoothLevel: Single;                     { 28 }
    FSmoothPasses: Integer;                   { 2C }
    FSmoothFactor: Single;                    { 30 }
    FMinHeight: Single;                       { 34 }
    FMaxHeight: Single;                       { 38 }
    FCriticalPointsDist: Single;              { 3C }
  published
    property Name: string read FName write FName;
    property HillPointsDensity: Single read FHillPointsDensity write FHillPointsDensity;
    property MaxHillsHeight: Single read FMaxHillsHeight write FMaxHillsHeight;
    property HillsHeightFactor: Single read FHillsHeightFactor write FHillsHeightFactor;
    property GlobalMixFactor: Single read FGlobalMixFactor write FGlobalMixFactor;
    property LocalMixFactor: Single read FLocalMixFactor write FLocalMixFactor;
    property OffsetRadius: Single read FOffsetRadius write FOffsetRadius;
    property SmoothLevel: Single read FSmoothLevel write FSmoothLevel;
    property SmoothPasses: Integer read FSmoothPasses write FSmoothPasses;
    property SmoothFactor: Single read FSmoothFactor write FSmoothFactor;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property CriticalPointsDist: Single read FCriticalPointsDist write FCriticalPointsDist;
  end;

implementation

end.
