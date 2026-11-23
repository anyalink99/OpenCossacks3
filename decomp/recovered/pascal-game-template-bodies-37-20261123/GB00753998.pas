unit GB00753998;
interface
type
TV00753998 = class;
TW00753998_1 = class;
TV00753998 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..239] of Byte;
  F100: TW00753998_1;
  F104: AnsiString;
  procedure sub_00753998(const A: AnsiString; B: Integer);
end;
TW00753998_1 = class(TObject)
  procedure dep_005A56C0(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW00753998_1.dep_005A56C0(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00753998.sub_00753998(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  F100.dep_005A56C0(L8);
  F104 := A;
end;
end.
