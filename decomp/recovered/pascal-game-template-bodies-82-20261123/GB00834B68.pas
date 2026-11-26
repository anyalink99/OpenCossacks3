unit GB00834B68;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: set of TE;
  Pad0: array[0..$14-$D-1] of Byte;
  F14: Single;
  procedure sub_00834B68(Value: Single);
end;
implementation
procedure TX.sub_00834B68(Value: Single);
begin
  if Value < 0 then
    Value := 0;
  if F14 <> Value then begin
    FC := FC + [e2];
    F14 := Value;
  end;
end;
end.
