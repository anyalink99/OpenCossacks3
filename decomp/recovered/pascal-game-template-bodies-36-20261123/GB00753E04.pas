unit GB00753E04;
interface
type
TV00753E04 = class;
TW00753E04_1 = class;
TV00753E04 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..303] of Byte;
  F140: TW00753E04_1;
  procedure sub_00753E04(const A: AnsiString; B: Integer);
end;
TW00753E04_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
  procedure dep_005DED1C(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW00753E04_1.dep_005DED1C(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00753E04.sub_00753E04(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  F140.F10 := A;
  dep_0040570C(L8, FC, A);
  F140.dep_005DED1C(L8);
end;
end.
