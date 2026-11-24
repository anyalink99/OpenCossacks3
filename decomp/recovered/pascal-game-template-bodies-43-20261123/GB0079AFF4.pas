unit GB0079AFF4;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TV0079AFF4 = class;
TV0079AFF4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0079AFAC: Integer;
  procedure sub_0079AFF4(A: Integer; B: Integer);
end;
implementation
function TV0079AFF4.dep_0079AFAC: Integer;
begin Result := 0; end;
procedure TV0079AFF4.sub_0079AFF4(A: Integer; B: Integer);
begin
  if A >= dep_0079AFAC then Exit;
  PA4(FC)^[A] := B;
end;
end.
