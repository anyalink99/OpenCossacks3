unit GB00753C18;
interface
type
TV00753C18 = class;
TW00753C18_1 = class;
TV00753C18 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..299] of Byte;
  F13C: TW00753C18_1;
  procedure sub_00753C18(const A: AnsiString; B: Integer);
end;
TW00753C18_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  procedure dep_005DE590(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW00753C18_1.dep_005DE590(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00753C18.sub_00753C18(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  F13C.F8 := A;
  dep_0040570C(L8, FC, A);
  F13C.dep_005DE590(L8);
end;
end.
