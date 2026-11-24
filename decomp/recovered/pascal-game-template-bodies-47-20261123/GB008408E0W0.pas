unit GB008408E0W0;
interface
type
TV008408E0 = class;
TW008408E0_1 = class;
TV008408E0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: Integer;
  F18: Integer;
  procedure dep_00839454(P0: TObject);
  procedure sub_008408E0(A: TW008408E0_1);
end;
TW008408E0_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: Integer;
  F18: Integer;
end;
TC00837E0C = class(TW008408E0_1) end;
implementation
procedure TV008408E0.dep_00839454(P0: TObject);
begin end;
procedure TV008408E0.sub_008408E0(A: TW008408E0_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC00837E0C) then Exit;
with TW008408E0_1(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
  Self.F14 := F14;
  Self.F18 := F18;
end;
end;
end.
