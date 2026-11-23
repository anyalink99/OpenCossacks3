unit GB0074D4A4;
interface
type
TV0074D4A4 = class;
TW0074D4A4_1 = class;
TV0074D4A4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..119] of Byte;
  F88: TW0074D4A4_1;
  F8C: AnsiString;
  procedure sub_0074D4A4(const A: AnsiString; B: Integer);
end;
TW0074D4A4_1 = class(TObject)
  procedure dep_00760CE4(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW0074D4A4_1.dep_00760CE4(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074D4A4.sub_0074D4A4(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  F88.dep_00760CE4(L8);
  F8C := A;
end;
end.
