unit GB005776C0;
interface
type
TW005776C0_0 = class;
TV005776C0 = class;
TW005776C0_0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
  function dep_00896B1C(const P0: AnsiString; P1: Single): Single;
end;
TV005776C0 = class(TObject)
  F4: AnsiString;
  Pad0: array[0..3] of Byte;
  FC: Single;
  procedure sub_005776C0(A: TW005776C0_0; B: Integer);
end;
implementation
function TW005776C0_0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
begin Result := ''; end;
function TW005776C0_0.dep_00896B1C(const P0: AnsiString; P1: Single): Single;
begin Result := 0; end;
procedure TV005776C0.sub_005776C0(A: TW005776C0_0; B: Integer);
begin
  if A = nil then Exit;
  F4 := A.dep_00896BAC('Pattern', F4);
  FC := A.dep_00896B1C('Frequency', FC);
end;
end.
