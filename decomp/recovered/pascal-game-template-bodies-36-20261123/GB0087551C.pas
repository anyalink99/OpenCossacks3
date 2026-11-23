unit GB0087551C;
interface
type
TV0087551C = class;
TW0087551C_1 = class;
TW0087551C_2 = class;
TV0087551C = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Byte;
  Pad1: array[0..146] of Byte;
  FB0: Single;
  FB4: TW0087551C_1;
  FB8: Boolean;
  procedure sub_0087551C(A: TW0087551C_2);
end;
TW0087551C_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
end;
TW0087551C_2 = class(TObject)
  procedure dep_00875028(P0: Byte; var P1; P2: Single);
end;
implementation
procedure TW0087551C_2.dep_00875028(P0: Byte; var P1; P2: Single);
begin end;
procedure TV0087551C.sub_0087551C(A: TW0087551C_2);
begin
  if ((F1C and 16) = 0) and (not FB8) then Exit;
  A.dep_00875028(1, FB4.F18, FB0);
end;
end.
