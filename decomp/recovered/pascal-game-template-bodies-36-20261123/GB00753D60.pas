unit GB00753D60;
interface
type
TV00753D60 = class;
TW00753D60_1 = class;
TV00753D60 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..307] of Byte;
  F144: TW00753D60_1;
  procedure sub_00753D60(const A: AnsiString; B: Integer);
end;
TW00753D60_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  procedure dep_005DF068(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW00753D60_1.dep_005DF068(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV00753D60.sub_00753D60(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  F144.F8 := A;
  dep_0040570C(L8, FC, A);
  F144.dep_005DF068(L8);
end;
end.
