unit SC006BB530a;
interface
type
TQ = class(TObject)
  function dep_00834E34(P: Integer): TObject;
end;
TY = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TQ;
end;
function sub_006BB530(A, B, C: Integer; X: TY; P: Integer): Integer;
implementation
function TQ.dep_00834E34(P: Integer): TObject; begin Result := nil; end;
function sub_006BB530(A, B, C: Integer; X: TY; P: Integer): Integer;
begin
  if X <> nil then Result := Integer(X.F8.dep_00834E34(P))
  else Result := 0;
end;
end.
