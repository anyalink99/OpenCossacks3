unit GB0078EF14;
interface
type
TW0078EF14_0 = class;
TW0078EF14_1 = class;
TV0078EF14 = class;
TW0078EF14_0 = class(TObject)
  function dep_004C3618: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW0078EF14_1;
end;
TW0078EF14_1 = class(TObject)

end;
TV0078EF14 = class(TObject)
  procedure dep_0078EF74(P0: TObject);
  procedure sub_0078EF14(A: TW0078EF14_0; B: Integer);
end;
implementation
function TW0078EF14_0.dep_004C3618: Boolean;
begin Result := False; end;
function TW0078EF14_0.dep_004C32FC(P0: Word; P1: Integer): TW0078EF14_1;
begin Result := nil; end;
procedure TV0078EF14.dep_0078EF74(P0: TObject);
begin end;
procedure TV0078EF14.sub_0078EF14(A: TW0078EF14_0; B: Integer);
var L4: TW0078EF14_1;
begin
  if not A.dep_004C3618 then Exit;
  L4 := A.dep_004C32FC(32, 0);
  try
dep_0078EF74(L4);
finally
L4.Free;
end;
end;
end.
