unit GB0074D418;
interface
type
TV0074D418 = class;
TW0074D418_1 = class;
TV0074D418 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..103] of Byte;
  F78: TW0074D418_1;
  F7C: AnsiString;
  procedure sub_0074D418(const A: AnsiString; B: Integer);
end;
TW0074D418_1 = class(TObject)
  procedure dep_008620C0(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW0074D418_1.dep_008620C0(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074D418.sub_0074D418(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  F78.dep_008620C0(L8);
  F7C := A;
end;
end.
