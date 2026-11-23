unit GB0076FF5C;
interface
type
TV0076FF5C = class;
TW0076FF5C_1 = class;
TW0076FF5C_2 = class;
TV0076FF5C = class(TObject)
  Pad0: array[0..699] of Byte;
  F2C0: TW0076FF5C_1;
  Pad1: array[0..83] of Byte;
  F318: Integer;
  procedure dep_0076C95C;
  procedure sub_0076FF5C(A: TW0076FF5C_2; B: Integer);
end;
TW0076FF5C_1 = class(TObject)
  procedure dep_00863FD0(const P0: AnsiString; const P1: AnsiString);
  procedure dep_00863A38(P0: Integer);
end;
TW0076FF5C_2 = class(TObject)
  function dep_00425A7C: Integer;
end;
function dep_0040C758(P0: Integer): AnsiString;
implementation
procedure TV0076FF5C.dep_0076C95C;
begin end;
procedure TW0076FF5C_1.dep_00863FD0(const P0: AnsiString; const P1: AnsiString);
begin end;
procedure TW0076FF5C_1.dep_00863A38(P0: Integer);
begin end;
function TW0076FF5C_2.dep_00425A7C: Integer;
begin Result := 0; end;
function dep_0040C758(P0: Integer): AnsiString;
begin Result := ''; end;
procedure TV0076FF5C.sub_0076FF5C(A: TW0076FF5C_2; B: Integer);
var L4: AnsiString;
begin
  if F318 = 0 then Exit;
  if F2C0 = nil then Exit;
  L4 := dep_0040C758(A.dep_00425A7C);
  F2C0.dep_00863FD0('tag', L4);
  F2C0.dep_00863A38(F318);
  dep_0076C95C;
end;
end.
