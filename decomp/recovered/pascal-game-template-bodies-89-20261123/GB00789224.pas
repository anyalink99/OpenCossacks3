//@TS.sub_00789224
unit GB00789224;
interface
type
TP = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TS = class(TObject)
  function sub_00789224(P: TP): Single;
end;
implementation
function TS.sub_00789224(P: TP): Single;
begin
  Result := Sqrt(Sqr(P.F4 / 2) + Sqr(P.F8 / 2));
end;
end.
