unit GB0074D5C4;
interface
type
TV0074D5C4 = class;
TV0074D5C4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..139] of Byte;
  F9C: AnsiString;
  procedure sub_0074D5C4(const A: AnsiString; B: Integer);
end;
procedure dep_0040570C(var P0; P1: Integer; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure dep_0040570C(var P0; P1: Integer; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074D5C4.sub_0074D5C4(const A: AnsiString; B: Integer);
var L4: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  F9C := A;
end;
end.
