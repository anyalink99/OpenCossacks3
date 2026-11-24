unit GB00839CF8W0;
interface
type
TV00839CF8 = class;
TW00839CF8_1 = class;
TV00839CF8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  FD: Byte;
  procedure dep_00839454(P0: TObject);
  procedure sub_00839CF8(A: TW00839CF8_1);
end;
TW00839CF8_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  FD: Byte;
end;
TC00836E34 = class(TW00839CF8_1) end;
implementation
procedure TV00839CF8.dep_00839454(P0: TObject);
begin end;
procedure TV00839CF8.sub_00839CF8(A: TW00839CF8_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC00836E34) then Exit;
with TW00839CF8_1(A) do begin
  Self.FC := FC;
  Self.FD := FD;
end;
end;
end.
