unit XPathTypes;

interface

type
  TXRotationDirection = (rdNorth, rdEast, rdSouth, rdWest, rdNorthEast, rdSouthEast, rdSouthWest,
    rdNorthWest, rdNoDirection); // @size $01
  TXAStarCell = record // @size $0C
    X: SmallInt; // @offset $00
    Y: SmallInt; // @offset $02
    Cost: Integer; // @offset $04
    Flags: Byte; // @offset $08
    Direction: TXRotationDirection; // @offset $09
  end;
  PXAStarCell = ^TXAStarCell;
  TXAStarCellArray = array of array of TXAStarCell;
  PXAStarCellArray = ^TXAStarCellArray;
  TPathCell = packed record // @size $02
    Dirty: Boolean; // @offset $00
    HasDetail: Boolean; // @offset $01
  end;
  PPathCell = ^TPathCell;
  TXPathCellChangedArray = array of array of TPathCell;
  PXPathCellChangedArray = ^TXPathCellChangedArray;

var
  cBlankPathCell: TPathCell = (Dirty: False; HasDetail: False); // @addr $8F6140 @indirect $8FC3B4
  cNullPathCell: TPathCell = (Dirty: False; HasDetail: False); // @addr $8F6144 @indirect $8FCDC8

implementation

// @unit-initialization $541840
// @unit-finalization $541810
initialization
  cBlankPathCell.Dirty := True;
  cBlankPathCell.HasDetail := False;
  cNullPathCell.Dirty := False;
  cNullPathCell.HasDetail := False;
end.
