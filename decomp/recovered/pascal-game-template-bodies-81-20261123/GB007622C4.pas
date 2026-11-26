unit GB007622C4;
interface
type
TD00404544 = class(TObject) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TArr = array[0..0] of TObject;
PArr = ^TArr;
TS = class(TObject) public
  F4, F8, FC: Integer; F10: PArr;
  procedure dep_00762110;
  procedure dep_00762130(N: Integer);
  procedure sub_007622C4(W, H: Integer);
end;
var dep_00761D44: TD00404544C;
implementation
constructor TD00404544.dep_00404544; begin end;
procedure TS.dep_00762110; begin end;
procedure TS.dep_00762130(N: Integer); begin end;
procedure TS.sub_007622C4(W, H: Integer);
var I: Integer;
begin
  if (W <> F8) or (H <> FC) then begin
    dep_00762110;
    dep_00762130(W * H);
    for I := 0 to F4 - 1 do
      F10^[I] := dep_00761D44.dep_00404544;
    F8 := W;
    FC := H;
  end;
end;
end.
