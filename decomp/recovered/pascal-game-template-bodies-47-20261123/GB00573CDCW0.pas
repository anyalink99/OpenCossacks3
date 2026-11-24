unit GB00573CDCW0;
interface
type
TV00573CDC = class;
TW00573CDC_1 = class;
TW00573CDC_2 = class;
TV00573CDC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: TW00573CDC_2;
  F14: AnsiString;
  procedure dep_00425698(P0: TObject);
  procedure sub_00573CDC(A: TW00573CDC_1);
end;
TW00573CDC_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: AnsiString;
end;
TW00573CDC_2 = class(TObject)
  procedure dep_008462AC(P0: Integer);
end;
TC00573488 = class(TW00573CDC_1) end;
implementation
procedure TV00573CDC.dep_00425698(P0: TObject);
begin end;
procedure TW00573CDC_2.dep_008462AC(P0: Integer);
begin end;
procedure TV00573CDC.sub_00573CDC(A: TW00573CDC_1);
begin
  dep_00425698(A);
  if A = nil then Exit;
  if not (A is TC00573488) then Exit;
with TW00573CDC_1(A) do begin
  Self.F10.dep_008462AC(F10);
  Self.F14 := F14;
  Self.FC := FC;
end;
end;
end.
