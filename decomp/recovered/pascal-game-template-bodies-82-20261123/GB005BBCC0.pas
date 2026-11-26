unit GB005BBCC0;
interface
type
TSArr = array[0..0] of Single;
PSArr = ^TSArr;
TX = class(TObject)
  Pad0: array[0..$A8-5] of Byte;
  FA8: Integer;
  Pad1: array[0..$218-$AC-1] of Byte;
  F218: PSArr;
  F21C: Integer;
  function sub_005BBCC0(P: Integer): Single;
end;
function dep_004A6E54(V: Integer; Lo: Integer; Hi: Integer): Integer;
implementation
function dep_004A6E54(V: Integer; Lo: Integer; Hi: Integer): Integer; begin Result := 0; end;
function TX.sub_005BBCC0(P: Integer): Single;
var J: Integer;
begin
  J := F21C - dep_004A6E54(P, 0, FA8 - 1) - 1;
  if J < 0 then J := J + FA8;
  Result := F218^[J];
end;
end.
