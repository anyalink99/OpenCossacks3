unit GB00800374W0;
interface
type
TW00800374_0 = class;
TV00800374 = class;
TW00800374_2 = class;
TW00800374_0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  F18: Byte;
  F19: Byte;
  F1A: Byte;
end;
TV00800374 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00800374_2;
  F18: Byte;
  F19: Byte;
  F1A: Byte;
  procedure sub_00800374(A: TW00800374_0);
end;
TW00800374_2 = class(TObject)
  procedure dep_007FF838(P0: Integer);
end;
TC007FEB9C = class(TW00800374_0) end;
implementation
procedure TW00800374_2.dep_007FF838(P0: Integer);
begin end;
procedure TV00800374.sub_00800374(A: TW00800374_0);
begin
  if not (A is TC007FEB9C) then Exit;
with TW00800374_0(A) do begin
  Self.F14.dep_007FF838(F14);
  Self.F18 := F18;
  Self.F19 := F19;
  Self.F1A := F1A;
end;
end;
end.
