unit GB0072A154;
interface
type
TW0072A154_0 = class;
TV0072A154 = class;
TW0072A154_2 = class;
TW0072A154_0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
  function dep_008959F8(const P0: AnsiString): Integer;
end;
TV0072A154 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: TW0072A154_2;
  procedure sub_0072A154(A: TW0072A154_0; B: Integer);
end;
TW0072A154_2 = class(TObject)
  procedure dep_0072A088(P0: Integer);
end;
implementation
function TW0072A154_0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
begin Result := ''; end;
function TW0072A154_0.dep_008959F8(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TW0072A154_2.dep_0072A088(P0: Integer);
begin end;
procedure TV0072A154.sub_0072A154(A: TW0072A154_0; B: Integer);
begin
  if A = nil then Exit;
  FC := A.dep_00896BAC('Name', FC);
  F10.dep_0072A088(A.dep_008959F8('DonjonColorList'));
end;
end.
