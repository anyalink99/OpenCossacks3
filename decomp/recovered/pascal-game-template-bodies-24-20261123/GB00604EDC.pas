unit GB00604EDC;
interface
type
TV00604EDC = class;
TW00604EDC_1 = class;
TV00604EDC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00604EDC_1;
  F10: Boolean;
  F11: Byte;
  procedure sub_00604EDC(A: Byte);
end;
TW00604EDC_1 = class(TObject)
  procedure dep_00877E8C(P0: Byte);
end;
implementation
procedure TW00604EDC_1.dep_00877E8C(P0: Byte);
begin end;
procedure TV00604EDC.sub_00604EDC(A: Byte);
begin
  if A = F11 then Exit;
  F11 := A;
  if not F10 then Exit;
  FC.dep_00877E8C(F11);
end;
end.
