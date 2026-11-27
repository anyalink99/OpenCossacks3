unit GB00829F58;
interface
type
TX = class(TObject)
  procedure sub_00829F58(P1: Pointer; A1, B1, A2, B2, A3, B3, A4, B4: Integer);
end;
procedure dep_00829BC4(F: Boolean; S, P: Pointer; I1, I2, A, B: Integer);
implementation
procedure dep_00829BC4(F: Boolean; S, P: Pointer; I1, I2, A, B: Integer); begin end;
procedure TX.sub_00829F58(P1: Pointer; A1, B1, A2, B2, A3, B3, A4, B4: Integer);
begin
  dep_00829BC4(True, Pointer(Integer(Self) * 1), Pointer(Integer(P1) * 1), 0, 1, A1, B1);
  dep_00829BC4(True, Self, P1, 2, 3, A2, B2);
  dep_00829BC4(True, Self, P1, 1, 2, A3, B3);
  dep_00829BC4(True, Self, P1, 0, 3, A4, B4);
end;
end.
