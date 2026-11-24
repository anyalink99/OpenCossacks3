unit GB0076046C;
interface
type
TV0076046C = class;
TW0076046C_1 = class;
TW0076046C_2 = class;
TV0076046C = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00760444(P0: Integer): TW0076046C_1;
  function sub_0076046C(A: AnsiString; B: Integer): Integer;
end;
TW0076046C_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0076046C_2;
end;
TW0076046C_2 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TV0076046C.dep_00425DDC: Integer;
begin Result := 0; end;
function TV0076046C.dep_00760444(P0: Integer): TW0076046C_1;
begin Result := nil; end;
function TW0076046C_2.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV0076046C.sub_0076046C(A: AnsiString; B: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_00760444(I1).FC.dep_0040BE30(A) then begin
Result := Integer(dep_00760444(I1));
Break;
end;
end;
end;
end.
