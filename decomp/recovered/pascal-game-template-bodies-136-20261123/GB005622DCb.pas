unit GB005622DCb;
interface
type
TO1 = class(TObject) public
  FPad: array[0..$4F] of Byte; F54: Single; F58: Integer; F5C: Single;
end;
TArr = array[0..0] of TO1;
PArr = ^TArr;
TL = class(TObject) public
  F4: Integer; F8: PArr; FC: Integer;
end;
TS = class(TObject) public
  F4, F8: Integer; FC: TL;
  function sub_005622DC(I, N: Integer): TO1;
end;
implementation
function TS.sub_005622DC(I, N: Integer): TO1;
var E: Integer; L: TL; Best: Single;
begin
  L := FC;
  Result := L.F8^[I];
  Best := Result.F5C;
  E := N + I;
  if E >= L.FC then E := L.FC - 1;
  for I := I + 1 to E do
    if Best <= FC.F8^[I].F54 then begin
      Result := FC.F8^[I];
      Best := Result.F5C;
    end;
end;
end.
