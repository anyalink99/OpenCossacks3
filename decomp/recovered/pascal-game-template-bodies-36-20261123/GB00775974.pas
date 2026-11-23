unit GB00775974;
interface
type
TW00775974_0 = class;
TW00775974_1 = class;
TV00775974 = class;
TW00775974_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW00775974_1;
end;
TW00775974_1 = class(TObject)

end;
TV00775974 = class(TObject)
  procedure dep_007759D4(P0: TObject);
  procedure sub_00775974(A: TW00775974_0; B: Integer);
end;
implementation
function TW00775974_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW00775974_0.dep_004C32FC(P0: Word; P1: Integer): TW00775974_1;
begin Result := nil; end;
procedure TV00775974.dep_007759D4(P0: TObject);
begin end;
procedure TV00775974.sub_00775974(A: TW00775974_0; B: Integer);
var L4: TW00775974_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_007759D4(L4);
finally
L4.Free;
end;
end;
end.
