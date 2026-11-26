unit GB005623E0;
interface
type
TE = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Single;
  F54: Single;
  F58: Single;
end;
TArr = array[0..0] of TE;
PArr = ^TArr;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TL;
  function dep_00562434: Integer;
  function dep_0056233C(I: Integer): TObject;
  function sub_005623E0(A: Single; B: Single): TObject;
end;
implementation
function TX.dep_00562434: Integer; begin Result := 0; end;
function TX.dep_0056233C(I: Integer): TObject; begin Result := nil; end;
function TX.sub_005623E0(A: Single; B: Single): TObject;
var I: Integer;
begin
  Result := nil;
  for I := 0 to dep_00562434 - 1 do
    if (A = FC.F8^[I].F50) and (B = FC.F8^[I].F58) then begin
      Result := dep_0056233C(I);
      Break;
    end;
end;
end.
