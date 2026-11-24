unit GB0072F904;
interface
type
TV0072F904 = class;
TW0072F904_1 = class;
TW0072F904_2 = class;
TV0072F904 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0072F7F4(P0: Integer): TW0072F904_1;
  function sub_0072F904(A: Integer): Integer;
end;
TW0072F904_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0072F904_2;
end;
TW0072F904_2 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
implementation
function TV0072F904.dep_00425DDC: Integer;
begin Result := 0; end;
function TV0072F904.dep_0072F7F4(P0: Integer): TW0072F904_1;
begin Result := nil; end;
function TW0072F904_2.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function TV0072F904.sub_0072F904(A: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_0072F7F4(I1).FC.dep_0040BE30(A) then begin
Result := Integer(dep_0072F7F4(I1));
Break;
end;
end;
end;
end.
