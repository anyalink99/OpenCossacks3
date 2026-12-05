unit GC0059B808;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TRec = record A, B: Integer; V: TVec4; end;
const
  { The default terrain cell: two Integers and a white colour vector, read through its imported-data cell
    (identifier not evidenced in the game; value, type and placement proved by the compile, owner decision Q-DATA9-1) }
  DefaultTerrainCell: TRec = (A: 0; B: 0; V: (X: 1; Y: 1; Z: 1; W: 1));
implementation
end.
