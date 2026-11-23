unit GB0074E168;
interface
type
TV0074E168 = class;
TW0074E168_1 = class;
TV0074E168 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..359] of Byte;
  F178: TW0074E168_1;
  F17C: AnsiString;
  procedure sub_0074E168(const A: AnsiString; B: Integer);
end;
TW0074E168_1 = class(TObject)
  procedure dep_005DF6D0(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW0074E168_1.dep_005DF6D0(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074E168.sub_0074E168(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  F178.dep_005DF6D0(L8);
  F17C := A;
end;
end.
