unit GB00760CE4;
interface
type
TW00760CE4_0 = class;
TW00760CE4_1 = class;
TV00760CE4 = class;
TW00760CE4_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW00760CE4_1;
end;
TW00760CE4_1 = class(TObject)

end;
TV00760CE4 = class(TObject)
  procedure dep_00760D44(P0: TObject);
  procedure sub_00760CE4(A: TW00760CE4_0; B: Integer);
end;
implementation
function TW00760CE4_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW00760CE4_0.dep_004C32FC(P0: Word; P1: Integer): TW00760CE4_1;
begin Result := nil; end;
procedure TV00760CE4.dep_00760D44(P0: TObject);
begin end;
procedure TV00760CE4.sub_00760CE4(A: TW00760CE4_0; B: Integer);
var L4: TW00760CE4_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_00760D44(L4);
finally
L4.Free;
end;
end;
end.
