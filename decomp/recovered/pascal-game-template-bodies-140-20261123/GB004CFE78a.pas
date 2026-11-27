unit GB004CFE78a;
interface
type
TD = class(TObject)
  procedure D1; dynamic;
  procedure D2; dynamic;
  procedure D3(A: Integer; B: Double); dynamic;
end;
TX = class(TObject)
  Pad: array[4..$37] of Byte;
  F38: TD;
  F3C: TD;
  procedure sub_004CFE78(A: Integer; B: Double);
end;
implementation
procedure TD.D1; begin end;
procedure TD.D2; begin end;
procedure TD.D3(A: Integer; B: Double); begin end;
procedure TX.sub_004CFE78(A: Integer; B: Double);
begin
  F38.D3(A, B);
  F3C.D3(A, B);
end;
end.
