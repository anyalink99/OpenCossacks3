unit GB00799A64;
interface
type
TItem = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  Pad1: array[0..$108-$20-1] of Byte;
  F108: Integer;
end;
TP = class(TObject)
  function dep_0079AF6C: Integer;
  function dep_0079AF38(I: Integer): TItem;
  procedure dep_0079AF04(I, J: Integer);
  procedure Outer;
end;
implementation
function TP.dep_0079AF6C: Integer; begin Result := 0; end;
function TP.dep_0079AF38(I: Integer): TItem; begin Result := nil; end;
procedure TP.dep_0079AF04(I, J: Integer); begin end;
procedure TP.Outer;
var SA: Pointer absolute Self; A, B, Idx, Last: Integer;
  procedure sub_00799A64;
  var I, J: Integer;
  begin
    for I := 0 to dep_0079AF6C - 1 do
      if dep_0079AF38(I).F1C = A then dep_0079AF38(I).F108 := 0
      else if dep_0079AF38(I).F1C = B then dep_0079AF38(I).F108 := 1
      else if dep_0079AF38(I).F1C = 1 then dep_0079AF38(I).F108 := 1
      else if dep_0079AF38(I).F1C = 3 then dep_0079AF38(I).F108 := 2;
    for I := 0 to dep_0079AF6C - 1 do
      for J := I + 1 to dep_0079AF6C - 1 do
        if dep_0079AF38(I).F108 > dep_0079AF38(J).F108 then
          dep_0079AF04(I, J);
    Idx := 0;
    Last := -1;
    for I := 0 to dep_0079AF6C - 1 do
      if dep_0079AF38(I).F108 = 1 then
      begin
        Idx := I;
        Last := dep_0079AF6C - 1;
        Break;
      end;
  end;
begin
  A := 0; B := 0; Idx := 0; Last := 0;
  sub_00799A64;
end;
end.
