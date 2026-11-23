unit GB00862854;
interface
type
TV00862854 = class;
TW00862854_1 = class;
TV00862854 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: AnsiString;
  procedure dep_00862FD4(P0: TObject);
  procedure sub_00862854(const A: AnsiString; B: Integer);
end;
TW00862854_1 = class(TObject)

end;
function dep_004C3618(const P0: AnsiString): Boolean;
function dep_004C32FC(const P0: AnsiString; P1: Integer; P2: Integer): TW00862854_1;
implementation
procedure TV00862854.dep_00862FD4(P0: TObject);
begin end;
function dep_004C3618(const P0: AnsiString): Boolean;
begin Result := False; end;
function dep_004C32FC(const P0: AnsiString; P1: Integer; P2: Integer): TW00862854_1;
begin Result := nil; end;
procedure TV00862854.sub_00862854(const A: AnsiString; B: Integer);
var L4: TW00862854_1;
begin
  F20 := A;
  if not dep_004C3618(A) then Exit;
  L4 := dep_004C32FC(A, 0, 0);
  try
dep_00862FD4(L4);
finally
L4.Free;
end;
end;
end.
