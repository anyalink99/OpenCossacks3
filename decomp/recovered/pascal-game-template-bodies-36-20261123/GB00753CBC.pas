unit GB00753CBC;
interface
type
TV00753CBC = class;
TW00753CBC_1 = class;
TV00753CBC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..295] of Byte;
  F138: TW00753CBC_1;
  procedure sub_00753CBC(const A: AnsiString; B: Integer);
end;
TW00753CBC_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  procedure dep_005DDA5C(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW00753CBC_1.dep_005DDA5C(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00753CBC.sub_00753CBC(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  F138.F8 := A;
  dep_0040570C(L8, FC, A);
  F138.dep_005DDA5C(L8);
end;
end.
