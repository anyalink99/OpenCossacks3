unit GB004D1840;
//SYM TX.sub_004D1840
interface
type
TR = record RA, RB, RC, RD: Integer; end;
TX = class(TObject)
  Pad0: array[0..$100-5] of Byte;
  F100: TR;
  procedure sub_004D1840(A, B, C, D: Integer);
end;
implementation
procedure TX.sub_004D1840(A, B, C, D: Integer);
begin
  with F100 do begin
    RA := A;
    RB := B;
    RC := C;
    RD := D;
  end;
end;
end.
