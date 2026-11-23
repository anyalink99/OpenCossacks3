unit GB00843C84;
interface
type
TV00843C84 = class;
TW00843C84_1 = class;
TV00843C84 = class(TObject)
  procedure dep_00839454(P0: TObject);
  procedure dep_00843BAC(P0: Integer);
  procedure sub_00843C84(A: TW00843C84_1);
end;
TW00843C84_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TC008388C8 = class(TW00843C84_1) end;
implementation
procedure TV00843C84.dep_00839454(P0: TObject);
begin end;
procedure TV00843C84.dep_00843BAC(P0: Integer);
begin end;
procedure TV00843C84.sub_00843C84(A: TW00843C84_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC008388C8) then Exit;
  dep_00843BAC(A.FC);
end;
end.
