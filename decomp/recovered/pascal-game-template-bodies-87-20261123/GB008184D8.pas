unit GB008184D8;
interface
type
TEv = procedure(A, B: Single) of object;
TG = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TP = class(TObject)
  procedure dep_00817E2C(X: Integer; Y: Integer);
end;
TX = class(TP)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TG;
  Pad1: array[0..$160-$A4-1] of Byte;
  F160: TEv;
  procedure sub_008184D8(S: Integer; X: Integer; Y: Integer);
end;
implementation
procedure TP.dep_00817E2C(X: Integer; Y: Integer); begin end;
procedure TX.sub_008184D8(S: Integer; X: Integer; Y: Integer);
begin
  dep_00817E2C(X, Y);
  if Assigned(F160) then F160(X - FA0.F4 / 2, Y - FA0.F8 / 2);
end;
end.