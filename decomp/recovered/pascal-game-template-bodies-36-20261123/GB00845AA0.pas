unit GB00845AA0;
interface
type
TV00845AA0 = class;
TW00845AA0_1 = class;
TW00845AA0_2 = class;
TV00845AA0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00845AA0_2;
  procedure dep_00839454(P0: TObject);
  procedure sub_00845AA0(A: TW00845AA0_1);
end;
TW00845AA0_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TW00845AA0_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC00838E20 = class(TW00845AA0_1) end;
implementation
procedure TV00845AA0.dep_00839454(P0: TObject);
begin end;
procedure TW00845AA0_2.V0;
begin end;
procedure TW00845AA0_2.V1;
begin end;
procedure TW00845AA0_2.V2(P0: Integer);
begin end;
procedure TV00845AA0.sub_00845AA0(A: TW00845AA0_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC00838E20) then Exit;
  FC.V2(A.FC);
end;
end.
