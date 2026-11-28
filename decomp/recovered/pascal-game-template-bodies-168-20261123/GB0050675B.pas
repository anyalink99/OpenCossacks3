unit GB0050675B;
interface
type
TL = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: Integer;
end;
TY = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TL;
end;
TX = class(TObject)
  function sub_0050675B(A: Integer; B: TY): Integer;
end;
implementation
function TX.sub_0050675B(A: Integer; B: TY): Integer;
begin
  Result := B.F1C.F8 div 3;
end;
end.
