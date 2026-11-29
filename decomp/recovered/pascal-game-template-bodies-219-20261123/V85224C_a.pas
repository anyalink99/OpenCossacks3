unit V85224C_a;
interface
type
TF = class;
TY = class;
TQ = class(TObject)
  function dep_0088F244(A: TF; B: TY): Integer;
end;
TY = class(TObject)
  Pad0: array[4..$63] of Byte;
  F64: TQ;
end;
TF = class(TObject)
  Pad0: array[4..$43] of Byte;
  F44: Boolean;
end;
TX = class(TObject)
  Pad0: array[4..$F] of Byte;
  F10: TF;
  procedure sub_0085224C(A: Integer; B: TY);
end;
implementation
function TQ.dep_0088F244(A: TF; B: TY): Integer; begin Result := 0; end;
procedure TX.sub_0085224C(A: Integer; B: TY);
begin
  if F10.F44 then B.F64.dep_0088F244(F10, B);
end;
end.
