//va=739054
//size=76
//sym=TX.SetWorldResolution
//keep=@TX.SetWorldResolution
unit GB00739054;
interface
type
TM = class(TObject)
  procedure dep_007D7CCC(A, B: Integer);
end;
TX = class(TObject)
  F4: TM;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Byte;
  procedure SetWorldResolution(Value: Byte);
end;
implementation
procedure TM.dep_007D7CCC(A, B: Integer); begin end;
procedure TX.SetWorldResolution(Value: Byte);
var V: Byte;
begin
  V := Value;
  V := V; V := V; V := V; V := V;
  F14 := V;
  F4.dep_007D7CCC(Round(Sqrt(V) * FC), Round(Sqrt(F14) * F8));
end;
end.
