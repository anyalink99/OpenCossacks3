unit OSWHUDObjects;

{ Sixty-fourth route (class-metadata-witness-64, ANON17): the HUD sprite of the native unit OSWHUDObjects (RTTI unit
  name): its two own fields are the published XTiles / YTiles field accessors; the own field block starts at $180
  (parent InstanceSize $17C rounded up to the 8-byte alignment of TOSWSprite's method pointer field). Methods are
  outside this description. }

interface

uses OSWObjects;

type
  TOSWHUDSprite = class(TOSWSprite)
  private
    FXTiles: Integer;                            { 180 }
    FYTiles: Integer;                            { 184 }
    procedure dep_005A5A70(Value: Integer);
    procedure dep_005A5A88(Value: Integer);
  published
    property XTiles: Integer read FXTiles write dep_005A5A70 default 1;
    property YTiles: Integer read FYTiles write dep_005A5A88 default 1;
  end;

implementation

procedure TOSWHUDSprite.dep_005A5A70(Value: Integer); begin end;
procedure TOSWHUDSprite.dep_005A5A88(Value: Integer); begin end;

end.
