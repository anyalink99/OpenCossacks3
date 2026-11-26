unit GB0078F704;
interface
type
TY = class(TObject)
  Pad0: array[0..$1A4-5] of Byte;
  F1A4: Single;
  F1A8: Integer;
end;
T78 = class(TObject)
  procedure dep_0089DD90(P: TY);
end;
TX = class(TObject)
  Pad0: array[0..$78-5] of Byte;
  F78: T78;
  procedure sub_0078F704(P: TY; X: Integer; A: Single);
end;
implementation
procedure T78.dep_0089DD90(P: TY); begin end;
procedure TX.sub_0078F704(P: TY; X: Integer; A: Single);
begin
  if P.F1A4 <= 0 then begin
    P.F1A4 := A;
    P.F1A8 := X;
    F78.dep_0089DD90(P);
  end;
end;
end.
