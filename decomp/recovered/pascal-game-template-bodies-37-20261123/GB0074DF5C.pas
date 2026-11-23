unit GB0074DF5C;
interface
type
TV0074DF5C = class;
TW0074DF5C_1 = class;
TV0074DF5C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  Pad1: array[0..7] of Byte;
  F18: TW0074DF5C_1;
  F1C: AnsiString;
  procedure sub_0074DF5C(const A: AnsiString; B: Integer);
end;
TW0074DF5C_1 = class(TObject)
  procedure dep_00572F30(const P0: AnsiString);
end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
function dep_004C3618(const P0: AnsiString): Boolean;
implementation
procedure TW0074DF5C_1.dep_00572F30(const P0: AnsiString);
begin end;
procedure dep_0040570C(var P0; const P1: AnsiString; const P2: AnsiString);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0074DF5C.sub_0074DF5C(const A: AnsiString; B: Integer);
var L4: AnsiString; L8: AnsiString;
begin
  dep_0040570C(L4, FC, A);
  if not dep_004C3618(L4) then Exit;
  dep_0040570C(L8, FC, A);
  F18.dep_00572F30(L8);
  F1C := A;
end;
end.
