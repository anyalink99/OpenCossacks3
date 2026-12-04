unit XMapCover;

{ The tile cover record of the map cover unit: TXTileCover (TypeInfo 0x72E2D8, a record of 8 bytes with one managed
  field, the string at 4), the element type of XTileSmooth's cover list and of XMapCover's own anonymous
  `array[0..3] of TXTileCover` types `.4` (0x72E2FC) and `.9` (0x72E6C8). The tile smoother's loader 0x72D858 stores
  a tile node's 'TileName' attribute into the string at 4; the cover item's constructor 0x72FA68 sets the Integer at 0
  of each of its four covers to -1 and clears their strings. Field names are invented (record TypeInfo carries
  none). The unit's classes are not used here. }

interface

type
  TXTileCover = record
    Tile: Integer;                           { 00 }
    TileName: string;                        { 04 }
  end;

implementation

end.
