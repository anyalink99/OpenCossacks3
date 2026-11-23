unit GB0074F8FC;
interface
type
TW0074F8FC_0 = class;
TW0074F8FC_1 = class;
TV0074F8FC = class;
TW0074F8FC_0 = class(TObject)
  function dep_008469A4: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW0074F8FC_1;
end;
TW0074F8FC_1 = class(TObject)

end;
TV0074F8FC = class(TObject)
  procedure dep_0074F95C(P0: TObject);
  procedure sub_0074F8FC(A: TW0074F8FC_0; B: Integer);
end;
implementation
function TW0074F8FC_0.dep_008469A4: Boolean;
begin Result := False; end;
function TW0074F8FC_0.dep_004C32FC(P0: Word; P1: Integer): TW0074F8FC_1;
begin Result := nil; end;
procedure TV0074F8FC.dep_0074F95C(P0: TObject);
begin end;
procedure TV0074F8FC.sub_0074F8FC(A: TW0074F8FC_0; B: Integer);
var L4: TW0074F8FC_1;
begin
  if not A.dep_008469A4 then Exit;
  L4 := A.dep_004C32FC(65535, 0);
  try
dep_0074F95C(L4);
finally
L4.Free;
end;
end;
end.
