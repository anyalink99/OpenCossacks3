unit GB0074D71C;
interface
type
TV0074D71C = class;
TW0074D71C_1 = class;
TV0074D71C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..163] of Byte;
  FB4: TW0074D71C_1;
  FB8: AnsiString;
  procedure sub_0074D71C(const A: AnsiString; B: Integer);
end;
TW0074D71C_1 = class(TObject)
  procedure dep_0076EBE8(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW0074D71C_1.dep_0076EBE8(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074D71C.sub_0074D71C(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, FB8);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, FB8);
  FB4.dep_0076EBE8(L8);
  FB8 := A;
end;
end.
