unit GB008612D0;
interface
type
TW008612D0_0 = class;
TW008612D0_1 = class;
TV008612D0 = class;
TW008612D0_0 = class(TObject)
  function dep_008469A4: Boolean;
  function dep_004C32FC(P0: Word; P1: Integer): TW008612D0_1;
end;
TW008612D0_1 = class(TObject)

end;
TV008612D0 = class(TObject)
  procedure dep_00861234(P0: TObject);
  procedure sub_008612D0(A: TW008612D0_0; B: Integer);
end;
implementation
function TW008612D0_0.dep_008469A4: Boolean;
begin Result := False; end;
function TW008612D0_0.dep_004C32FC(P0: Word; P1: Integer): TW008612D0_1;
begin Result := nil; end;
procedure TV008612D0.dep_00861234(P0: TObject);
begin end;
procedure TV008612D0.sub_008612D0(A: TW008612D0_0; B: Integer);
var L4: TW008612D0_1;
begin
  if not A.dep_008469A4 then Exit;
  L4 := A.dep_004C32FC(65535, 0);
  try
dep_00861234(L4);
finally
L4.Free;
end;
end;
end.
