unit GB00545DB8;
interface
type
TD00545BD8 = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Integer;
  F2C: Integer;
  constructor dep_00545BD8(A, B: Integer);
end;
TD00545BD8C = class of TD00545BD8;
TL = class(TObject)
  procedure dep_0089DD90(P: TObject);
end;
TX = class(TObject)
  F4: TL;
  function dep_00545D34(A, B: Integer): TD00545BD8;
  function sub_00545DB8(A, B: Integer; C, D: Integer): TD00545BD8;
end;
var
  dep_00545980: TD00545BD8C;
implementation
constructor TD00545BD8.dep_00545BD8(A, B: Integer); begin end;
procedure TL.dep_0089DD90(P: TObject); begin end;
function TX.dep_00545D34(A, B: Integer): TD00545BD8; begin Result := nil; end;
function TX.sub_00545DB8(A, B: Integer; C, D: Integer): TD00545BD8;
begin
  Result := dep_00545D34(A, B);
  if Result = nil then begin
    Result := dep_00545980.dep_00545BD8(A, B);
    Result.F28 := D;
    Result.F2C := C;
    F4.dep_0089DD90(Result);
  end;
end;
end.
