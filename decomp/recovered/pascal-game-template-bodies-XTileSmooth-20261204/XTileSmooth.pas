unit XTileSmooth;

{ Source revision of GB0072D808 (game-template-bodies-142-20261123): the constructor 0x72D808 (IDR
  XTileSmooth.TXTileSmooth.Create) in the real unit XTileSmooth. The unit's first declarations in their native order:
  the tile map TXTileMap (TypeInfo 0x72D64C, unit XTileSmooth; its inner level `array of Byte` is the unit's anonymous
  type `.1`, 0x72D628, as in the XMapGenerator and XGlobalMap revisions) and the tile smoother TXTileSmooth (VMT
  0x72D6E8, size 0x0C, parent TObject; InitTable: the dynamic array at 8). Delphi 7 numbers a unit's anonymous types
  in declaration order; a named type takes none, every class declaration takes one before its fields: TXTileSmooth `.2`,
  then its `array of TXTileCover` `.3` (0x72D67C, element type XMapCover.TXTileCover, TypeInfo 0x72E2D8). The tile
  smooth list TXTileSmoothList (VMT 0x72D754) follows natively and is outside this description.

  Layout of TXTileSmooth (the accepted cover loader 0x72D858, round 133, and this constructor): the cover count 4 (set
  from the node count of the tile list before SetLength) and the covers 8 (one entry per tile; the loader stores each
  tile node's 'TileName' attribute into the entry's name). Names are invented (the class has no RTTI). }

interface

uses
  XMapCover;

type
  TXTileMap = array of array of Byte;

  TXTileSmooth = class(TObject)
  private
    FCount: Integer;                         { 04 }
    FCovers: array of TXTileCover;           { 08 }
  public
    constructor Create;
  end;

implementation

{ Starts with an empty cover list. }
constructor TXTileSmooth.Create;
begin
  inherited Create;
  SetLength(FCovers, 0);
end;

end.
