unit GB007B4F3C;
interface
type
TV = record X, Y, Z: Single; end;
TX = class(TObject)
  Pad0: array[0..$F8-5] of Byte;
  FF8: TV;
  function sub_007B4F3C: TV;
end;
function dep_004A3C30(const A: TV; S: Single): TV;
implementation
function dep_004A3C30(const A: TV; S: Single): TV; begin end;
function TX.sub_007B4F3C: TV;
begin
  Result := dep_004A3C30(FF8, -1.5707963705062866);
end;
end.
