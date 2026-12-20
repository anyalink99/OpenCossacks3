unit XPathTypes;
{$I oc3.inc}

{ The path-finding grid types of the game (unit XPathTypes, no code of its own), as far as XWorld's declaration needs
  them: the A* cell grid TXAStarCellArray (TypeInfo 0x541780, a two-level dynamic array of 12-byte cells) and the
  changed-cell grid TXPathCellChangedArray (TypeInfo 0x5417D8, two-level, 2-byte cells). Their inner levels are the
  unit's anonymous `.1` (0x54175C) and `.2` (0x5417B4). The cell layouts follow the accepted C3 views of the pool
  (pascal-pool-collision TPath and TBlock); the cell records have no TypeInfo (unmanaged elements, element type 2 nil),
  their names are invented and do not reach the image (owner decision 2026-12-01). }

interface

type
  TXAStarCell = record
    Y, X: SmallInt;                           { 00 }
    Cost: Integer;                            { 04 }
    Closed: Boolean;                          { 08 }
    Direction: Byte;                          { 09 }
  end;
  TXAStarCellArray = array of array of TXAStarCell;

  TXPathCellChanged = record
    Changed, Blocked: Boolean;
  end;
  TXPathCellChangedArray = array of array of TXPathCellChanged;

implementation

end.
