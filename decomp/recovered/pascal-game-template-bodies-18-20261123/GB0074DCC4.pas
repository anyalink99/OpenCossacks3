unit GB0074DCC4;
interface
type
TV0074DCC4 = class;
TV0074DCC4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..43] of Byte;
  F3C: AnsiString;
  procedure sub_0074DCC4(const A: AnsiString; B: Integer);
end;
procedure dep_0040570C(var P0; P1: Integer; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure dep_0040570C(var P0; P1: Integer; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074DCC4.sub_0074DCC4(const A: AnsiString; B: Integer);
var L4: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  F3C := A;
end;
end.
