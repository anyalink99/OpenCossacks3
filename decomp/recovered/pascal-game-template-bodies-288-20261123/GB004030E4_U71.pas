{$H+,I-,R-,O+,W-}
unit GB004030E4_U71;
interface
threadvar
  RaiseListPtr: pointer;
  InOutRes: Integer;
function IOResult: Integer;
implementation
function IOResult: Integer;
begin
  Result := InOutRes;
  InOutRes := 0;
end;
end.
