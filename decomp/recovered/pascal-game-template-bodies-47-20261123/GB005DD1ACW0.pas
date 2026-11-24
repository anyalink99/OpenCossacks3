unit GB005DD1ACW0;
interface
type
TW005DD1AC_0 = class;
TV005DD1AC = class;
TW005DD1AC_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Integer;
end;
TV005DD1AC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Integer;
  procedure sub_005DD1AC(A: TW005DD1AC_0);
end;
TC005DCD0C = class(TW005DD1AC_0) end;
implementation
procedure TV005DD1AC.sub_005DD1AC(A: TW005DD1AC_0);
begin
  if not (A is TC005DCD0C) then Exit;
with TW005DD1AC_0(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
end;
end;
end.
