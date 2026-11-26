unit GB00839D30;
interface
type
TC00836E34 = class(TObject)
  Pad0: array[0..$9-5] of Byte;
  F9: Boolean;
  Pad1: array[0..1] of Byte;
  FC: Byte;
  FD: Byte;
  function M16(P: TObject): Boolean;
end;
implementation
function TC00836E34.M16(P: TObject): Boolean;
begin
  if not F9 and (P <> Self) and (P is TC00836E34) then begin
    FC := TC00836E34(P).FC;
    FD := TC00836E34(P).FD;
    Result := True;
  end else
    Result := False;
end;
end.
