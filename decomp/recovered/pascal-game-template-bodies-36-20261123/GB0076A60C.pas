unit GB0076A60C;
interface
type
TV0076A60C = class;
TW0076A60C_1 = class;
TV0076A60C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  procedure dep_0076A074(P0: TObject);
  procedure sub_0076A60C(A: TW0076A60C_1);
end;
TW0076A60C_1 = class(TObject)
  procedure dep_00898270(P0: Integer; P1: Integer);
end;
implementation
procedure TV0076A60C.dep_0076A074(P0: TObject);
begin end;
procedure TW0076A60C_1.dep_00898270(P0: Integer; P1: Integer);
begin end;
procedure TV0076A60C.sub_0076A60C(A: TW0076A60C_1);
begin
  dep_0076A074(A);
  if F14 = 0 then Exit;
  A.dep_00898270(F14, 0);
end;
end.
