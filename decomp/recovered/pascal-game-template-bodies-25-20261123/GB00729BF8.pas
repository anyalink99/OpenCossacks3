unit GB00729BF8;
interface
type
TW00729BF8_0 = class;
TV00729BF8 = class;
TW00729BF8_2 = class;
TW00729BF8_0 = class(TObject)
  function dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
  function dep_008959F8(const P0: AnsiString): Integer;
end;
TV00729BF8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: TW00729BF8_2;
  procedure sub_00729BF8(A: TW00729BF8_0; B: Integer);
end;
TW00729BF8_2 = class(TObject)
  procedure dep_00729B2C(P0: Integer);
end;
implementation
function TW00729BF8_0.dep_00896BAC(const P0: AnsiString; const P1: AnsiString): AnsiString;
begin Result := ''; end;
function TW00729BF8_0.dep_008959F8(const P0: AnsiString): Integer;
begin Result := 0; end;
procedure TW00729BF8_2.dep_00729B2C(P0: Integer);
begin end;
procedure TV00729BF8.sub_00729BF8(A: TW00729BF8_0; B: Integer);
begin
  if A = nil then Exit;
  FC := A.dep_00896BAC('Name', FC);
  F10.dep_00729B2C(A.dep_008959F8('CastleBlockSetList'));
end;
end.
