unit GB0074DFDC;
interface
type
TV0074DFDC = class;
TW0074DFDC_1 = class;
TV0074DFDC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..255] of Byte;
  F110: TW0074DFDC_1;
  F114: AnsiString;
  procedure sub_0074DFDC(const A: AnsiString; B: Integer);
end;
TW0074DFDC_1 = class(TObject)
  procedure dep_005DD380(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW0074DFDC_1.dep_005DD380(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074DFDC.sub_0074DFDC(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  F110.dep_005DD380(L8);
  F114 := A;
end;
end.
