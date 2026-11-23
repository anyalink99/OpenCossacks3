unit GB008620C0;
interface
type
TW008620C0_0 = class;
TW008620C0_1 = class;
TV008620C0 = class;
TW008620C0_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW008620C0_1;
end;
TW008620C0_1 = class(TObject)

end;
TV008620C0 = class(TObject)
  procedure dep_00862120(P0: TObject);
  procedure sub_008620C0(A: TW008620C0_0; B: Integer);
end;
implementation
function TW008620C0_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW008620C0_0.dep_004C32FC(P0: Word; P1: Integer): TW008620C0_1;
begin Result := nil; end;
procedure TV008620C0.dep_00862120(P0: TObject);
begin end;
procedure TV008620C0.sub_008620C0(A: TW008620C0_0; B: Integer);
var L4: TW008620C0_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_00862120(L4);
finally
L4.Free;
end;
end;
end.
