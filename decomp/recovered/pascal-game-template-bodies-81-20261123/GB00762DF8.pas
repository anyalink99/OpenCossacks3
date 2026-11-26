unit GB00762DF8;
//sym TX.sub_00762DF8
interface
type
PPtrArr = ^TPtrArr;
TPtrArr = array[0..1000] of TObject;
TD00404544 = class(TObject) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: PPtrArr;
  procedure dep_00762D10;
  procedure dep_00762D30(N: Integer);
  procedure sub_00762DF8(W, H: Integer);
end;
var dep_00761DF4: TD00404544C;
implementation
constructor TD00404544.dep_00404544; begin end;
procedure TX.dep_00762D10; begin end;
procedure TX.dep_00762D30(N: Integer); begin end;
procedure TX.sub_00762DF8(W, H: Integer);
var I: Integer;
begin
  if (W <> F8) or (H <> FC) then begin
    dep_00762D10;
    dep_00762D30(W * H);
    for I := 0 to F4 - 1 do
      F10^[I] := dep_00761DF4.dep_00404544;
    F8 := W;
    FC := H;
  end;
end;
end.
