unit GB0062A028;
interface
type
TW0062A028_0 = class;
TV0062A028 = class;
TW0062A028_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0062A028 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  procedure sub_0062A028(A: TW0062A028_0; B: Integer; S0: Integer);
end;
implementation
function TW0062A028_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0062A028.sub_0062A028(A: TW0062A028_0; B: Integer; S0: Integer);
begin
  if not A.dep_0040BE30('DelayTime') then Exit;
  FC := S0;
end;
end.
