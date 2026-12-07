unit XGuiBackground;

{ Classes of the native unit XGuiBackground declared by the twenty-sixth class witness route (class-metadata-witness-26, META19).
  The nine-part GUI background of the native unit XGuiBackground (RTTI unit name). Every own field is evidenced by
  installed game code (declarations.json).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWGui;

type
  TXGuiBackground = class(TOSWBaseGuiControl)
  private
    FMatSideLeft: TOSWUpdateAbleObject;          { 188 TOSWMaterial }
    FMatSideRight: TOSWUpdateAbleObject;         { 18C TOSWMaterial }
    FMatSideTop: TOSWUpdateAbleObject;           { 190 TOSWMaterial }
    FMatSideBottom: TOSWUpdateAbleObject;        { 194 TOSWMaterial }
    FMatCornerLT: TOSWUpdateAbleObject;          { 198 TOSWMaterial }
    FMatCornerRT: TOSWUpdateAbleObject;          { 19C TOSWMaterial }
    FMatCornerLB: TOSWUpdateAbleObject;          { 1A0 TOSWMaterial }
    FMatCornerRB: TOSWUpdateAbleObject;          { 1A4 TOSWMaterial }
    FMatTile: TOSWUpdateAbleObject;              { 1A8 TOSWMaterial }
    FSideOffset: Integer;                        { 1AC }
    FCornerOffset: Integer;                      { 1B0 }
    FSideLeftTexOffset: Single;                  { 1B4 }
    FSideRightTexOffset: Single;                 { 1B8 }
    FSideTopTexOffset: Single;                   { 1BC }
    FSideBottomTexOffset: Single;                { 1C0 }
    FTileTexOffsetS: Single;                     { 1C4 }
    FTileTexOffsetT: Single;                     { 1C8 }
  end;

implementation

end.
