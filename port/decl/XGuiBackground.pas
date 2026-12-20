unit XGuiBackground;
{$I oc3.inc}

{ Classes of the native unit XGuiBackground declared by the twenty-sixth class witness route (class-metadata-witness-26, META19).
  The nine-part GUI background of the native unit XGuiBackground (RTTI unit name). Every own field is evidenced by
  installed game code (declarations.json).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWGui, OSWTexture;

type
  TXGuiBackground = class(TOSWBaseGuiControl)
  private
    FMatSideLeft: TOSWMaterial;                  { 188 }
    FMatSideRight: TOSWMaterial;                 { 18C }
    FMatSideTop: TOSWMaterial;                   { 190 }
    FMatSideBottom: TOSWMaterial;                { 194 }
    FMatCornerLT: TOSWMaterial;                  { 198 }
    FMatCornerRT: TOSWMaterial;                  { 19C }
    FMatCornerLB: TOSWMaterial;                  { 1A0 }
    FMatCornerRB: TOSWMaterial;                  { 1A4 }
    FMatTile: TOSWMaterial;                      { 1A8 }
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
