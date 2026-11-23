unit GB0074E0E4;
interface
type
TV0074E0E4 = class;
TW0074E0E4_1 = class;
TV0074E0E4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..343] of Byte;
  F168: TW0074E0E4_1;
  F16C: AnsiString;
  procedure sub_0074E0E4(const A: AnsiString; B: Integer);
end;
TW0074E0E4_1 = class(TObject)
  procedure dep_0075D1D0(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW0074E0E4_1.dep_0075D1D0(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074E0E4.sub_0074E0E4(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  F168.dep_0075D1D0(L8);
  F16C := A;
end;
end.
