unit GB0086FC7C;
interface
type
TV0086FC7C = class;
TW0086FC7C_1 = class;
TV0086FC7C = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0086FC7C_1;
  procedure dep_0086F6E8;
  procedure dep_0086F694;
  procedure sub_0086FC7C(A: Integer; B: Byte; S0: Byte);
end;
TW0086FC7C_1 = class(TObject)
  procedure dep_007C8090(P0: Integer; P1: Byte; P2: Byte);
end;
implementation
procedure TV0086FC7C.dep_0086F6E8;
begin end;
procedure TV0086FC7C.dep_0086F694;
begin end;
procedure TW0086FC7C_1.dep_007C8090(P0: Integer; P1: Byte; P2: Byte);
begin end;
procedure TV0086FC7C.sub_0086FC7C(A: Integer; B: Byte; S0: Byte);
begin
  dep_0086F6E8;
  dep_0086F694;
  F8.dep_007C8090(A, B, S0);
end;
end.
