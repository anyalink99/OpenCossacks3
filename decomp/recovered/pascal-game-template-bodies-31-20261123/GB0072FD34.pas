unit GB0072FD34;
interface
type
TW0072FD34_0 = class;
TV0072FD34 = class;
TW0072FD34_2 = class;
TW0072FD34_0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
  function dep_00896B1C(const P0: AnsiString; P1: Single): Single;
  function dep_008959F8(const P0: AnsiString): Integer;
end;
TV0072FD34 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: Single;
  F14: Single;
  F18: TW0072FD34_2;
  procedure sub_0072FD34(A: TW0072FD34_0; B: Integer);
end;
TW0072FD34_2 = class(TObject)
  procedure dep_0072FC00(P0: Integer);
end;
implementation
function TW0072FD34_0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
begin Result := ''; end;
function TW0072FD34_0.dep_00896B1C(const P0: AnsiString; P1: Single): Single;
begin Result := 0; end;
function TW0072FD34_0.dep_008959F8(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TW0072FD34_2.dep_0072FC00(P0: Integer);
begin end;
procedure TV0072FD34.sub_0072FD34(A: TW0072FD34_0; B: Integer);
begin
  if A = nil then Exit;
  FC := A.dep_00896BAC('Name', FC);
  F10 := A.dep_00896B1C('MinHeight', 0.0);
  F14 := A.dep_00896B1C('MaxHeight', 0.0);
  F18.dep_0072FC00(A.dep_008959F8('Tiles'));
end;
end.
