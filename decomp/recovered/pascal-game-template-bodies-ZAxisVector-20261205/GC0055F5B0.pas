unit GC0055F5B0;
interface
type TV3 = record X, Y, Z: Single; end;
var
  { The unit Z axis passed to the rotation helper, reached through its imported-data cell (identifier not evidenced in
    the game; value, type and placement proved by the compile, owner decision Q-DATA9-1) }
  ZAxisVector: TV3 = (X: 0; Y: 0; Z: 1);
implementation
end.
