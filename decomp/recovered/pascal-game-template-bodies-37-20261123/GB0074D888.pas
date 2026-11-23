unit GB0074D888;
interface
type
TV0074D888 = class;
TW0074D888_1 = class;
TV0074D888 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..87] of Byte;
  F68: TW0074D888_1;
  F6C: AnsiString;
  procedure sub_0074D888(const A: AnsiString; B: Integer);
end;
TW0074D888_1 = class(TObject)
  procedure dep_0057E910(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW0074D888_1.dep_0057E910(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074D888.sub_0074D888(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  F68.dep_0057E910(L8);
  F6C := A;
end;
end.
