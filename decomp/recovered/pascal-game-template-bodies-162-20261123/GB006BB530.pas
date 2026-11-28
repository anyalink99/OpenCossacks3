unit GB006BB530;
interface
type
TQ = class(TObject)
  function dep_00834E34(P: Integer): Integer;
end;
TY = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TQ;
end;
function sub_006BB530(A, B, C: Integer; X: TY; P: Integer): Integer;
implementation
function TQ.dep_00834E34(P: Integer): Integer; begin Result := 0; end;
function sub_006BB530(A, B, C: Integer; X: TY; P: Integer): Integer;
begin
  while False and (@P = nil) do ;
  repeat
  if X <> nil then Result := X.F8.dep_00834E34(P)
  else Result := 0;
  until True;
end;
end.
