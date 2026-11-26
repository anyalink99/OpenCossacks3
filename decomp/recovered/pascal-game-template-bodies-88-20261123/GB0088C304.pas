unit GB0088C304;
interface
type
TR = record Pad: array[0..$13] of Byte; F14: Single; Pad2: array[0..3] of Byte; F1C: Single; end;
PR = ^TR;
TX = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0088C214(I: Integer): PR;
  procedure sub_0088C304;
end;
implementation
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_0088C214(I: Integer): PR; begin Result := nil; end;
procedure TX.sub_0088C304;
var I: Integer;
begin
  for I := 0 to dep_00425DDC - 2 do
    dep_0088C214(I).F1C := 1 / (dep_0088C214(I + 1).F14 - dep_0088C214(I).F14);
end;
end.
