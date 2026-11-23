unit GB008462BC;
interface
type
TW008462BC_0 = class;
TW008462BC_1 = class;
TV008462BC = class;
TW008462BC_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW008462BC_1;
end;
TW008462BC_1 = class(TObject)

end;
TV008462BC = class(TObject)
  procedure dep_0084631C(P0: TObject);
  procedure sub_008462BC(A: TW008462BC_0; B: Integer);
end;
implementation
function TW008462BC_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW008462BC_0.dep_004C32FC(P0: Word; P1: Integer): TW008462BC_1;
begin Result := nil; end;
procedure TV008462BC.dep_0084631C(P0: TObject);
begin end;
procedure TV008462BC.sub_008462BC(A: TW008462BC_0; B: Integer);
var L4: TW008462BC_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_0084631C(L4);
finally
L4.Free;
end;
end;
end.
