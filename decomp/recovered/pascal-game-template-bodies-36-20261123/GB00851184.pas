unit GB00851184;
interface
type
TW00851184_0 = class;
TW00851184_2 = class;
TV00851184 = class;
TW00851184_0 = class(TObject)

end;
TW00851184_2 = class(TObject)
  function dep_004C32FC(P0: Integer; P1: Integer): TW00851184_0;
end;
TV00851184 = class(TObject)
  procedure dep_008509EC(P0: TObject);
  procedure sub_00851184(A: TW00851184_2; B: Integer);
end;
implementation
function TW00851184_2.dep_004C32FC(P0: Integer; P1: Integer): TW00851184_0;
begin Result := nil; end;
procedure TV00851184.dep_008509EC(P0: TObject);
begin end;
procedure TV00851184.sub_00851184(A: TW00851184_2; B: Integer);
var L4: TW00851184_0;
begin
  L4 := A.dep_004C32FC(0, 0);
  try
dep_008509EC(L4);
finally
L4.Free;
end;
end;
end.
