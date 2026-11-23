unit GB00753A30;
interface
type
TV00753A30 = class;
TW00753A30_1 = class;
TV00753A30 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..247] of Byte;
  F108: TW00753A30_1;
  F10C: AnsiString;
  procedure sub_00753A30(const A: AnsiString; B: Integer);
end;
TW00753A30_1 = class(TObject)
  procedure dep_005DCB14(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW00753A30_1.dep_005DCB14(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00753A30.sub_00753A30(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  F108.dep_005DCB14(L8);
  F10C := A;
end;
end.
