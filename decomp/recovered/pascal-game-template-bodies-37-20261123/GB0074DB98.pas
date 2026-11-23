unit GB0074DB98;
interface
type
TV0074DB98 = class;
TW0074DB98_1 = class;
TV0074DB98 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..27] of Byte;
  F2C: TW0074DB98_1;
  Pad2: array[0..3] of Byte;
  F34: AnsiString;
  procedure sub_0074DB98(const A: AnsiString; B: Integer);
end;
TW0074DB98_1 = class(TObject)
  procedure dep_0085121C(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW0074DB98_1.dep_0085121C(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074DB98.sub_0074DB98(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  F2C.dep_0085121C(L8);
  F34 := A;
end;
end.
