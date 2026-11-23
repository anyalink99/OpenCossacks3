unit GB00516950;
interface
type
TW00516950_0 = class;
TW00516950_1 = class;
TV00516950 = class;
TW00516950_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
end;
TW00516950_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TV00516950 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00516950_1;
  procedure dep_004C43E0(P0: TObject);
  procedure sub_00516950(A: TW00516950_0);
end;
TC005146D4 = class(TW00516950_0) end;
implementation
procedure TW00516950_1.V0;
begin end;
procedure TW00516950_1.V1;
begin end;
procedure TW00516950_1.V2(P0: Integer);
begin end;
procedure TV00516950.dep_004C43E0(P0: TObject);
begin end;
procedure TV00516950.sub_00516950(A: TW00516950_0);
begin
  if (A is TC005146D4) then begin
F18.V2(A.F18);
end;
  dep_004C43E0(A);
end;
end.
