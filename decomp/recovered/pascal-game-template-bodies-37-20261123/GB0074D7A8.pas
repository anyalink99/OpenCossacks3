unit GB0074D7A8;
interface
type
TV0074D7A8 = class;
TW0074D7A8_1 = class;
TV0074D7A8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..75] of Byte;
  F5C: TW0074D7A8_1;
  F60: AnsiString;
  procedure sub_0074D7A8(const A: AnsiString; B: Integer);
end;
TW0074D7A8_1 = class(TObject)
  procedure dep_0080C09C(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW0074D7A8_1.dep_0080C09C(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074D7A8.sub_0074D7A8(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  F5C.dep_0080C09C(L8);
  F60 := A;
end;
end.
