unit GB00771064;
interface
type
TW00771064_0 = class;
TV00771064 = class;
TW00771064_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  procedure dep_0089E128(P0: Integer);
end;
TV00771064 = class(TObject)
  Pad0: array[0..919] of Byte;
  F39C: TW00771064_0;
  procedure dep_0077110C(P0: Integer);
  procedure sub_00771064(A: Integer; B: Boolean);
end;
implementation
procedure TW00771064_0.dep_0089E128(P0: Integer);
begin end;
procedure TV00771064.dep_0077110C(P0: Integer);
begin end;
procedure TV00771064.sub_00771064(A: Integer; B: Boolean);
begin
  if A < 0 then Exit;
  if A >= F39C.FC then Exit;
  if B then begin
dep_0077110C(A);
end;
  F39C.dep_0089E128(A);
end;
end.
