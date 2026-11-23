unit GB0074D634;
interface
type
TV0074D634 = class;
TV0074D634 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..147] of Byte;
  FA4: AnsiString;
  procedure sub_0074D634(const A: AnsiString; B: Integer);
end;
procedure dep_0040570C(var P0; P1: Integer; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure dep_0040570C(var P0; P1: Integer; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074D634.sub_0074D634(const A: AnsiString; B: Integer);
var L4: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  FA4 := A;
end;
end.
