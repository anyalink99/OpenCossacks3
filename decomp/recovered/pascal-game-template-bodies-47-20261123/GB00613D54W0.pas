unit GB00613D54W0;
interface
type
TW00613D54_0 = class;
TV00613D54 = class;
TW00613D54_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: AnsiString;
  F14: AnsiString;
end;
TV00613D54 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: AnsiString;
  F14: AnsiString;
  procedure dep_004C43E0(P0: TObject);
  procedure sub_00613D54(A: TW00613D54_0);
end;
TC00611BB0 = class(TW00613D54_0) end;
implementation
procedure TV00613D54.dep_004C43E0(P0: TObject);
begin end;
procedure TV00613D54.sub_00613D54(A: TW00613D54_0);
begin
  if (A is TC00611BB0) then begin
with TW00613D54_0(A) do begin
Self.FC := FC;
Self.F10 := F10;
Self.F14 := F14;
end;
end;
  dep_004C43E0(A);
end;
end.
