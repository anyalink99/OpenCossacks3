unit GB00509AAC;
interface
type
TQ = class(TObject)
  procedure V00(B: Byte); virtual;
  procedure V01(B: Byte); virtual;
  procedure V02(B: Byte); virtual;
  procedure V03(B: Byte); virtual;
  procedure V04(B: Byte); virtual;
  procedure V05(B: Byte); virtual;
  procedure V06(B: Byte); virtual;
  procedure V07(B: Byte); virtual;
  procedure V08(B: Byte); virtual;
  procedure V09(B: Byte); virtual;
  procedure V10(B: Byte); virtual;
  procedure V11(B: Byte); virtual;
end;
TP = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Byte;
  procedure M(O: TQ);
end;
implementation
procedure TQ.V00(B: Byte); begin end;
procedure TQ.V01(B: Byte); begin end;
procedure TQ.V02(B: Byte); begin end;
procedure TQ.V03(B: Byte); begin end;
procedure TQ.V04(B: Byte); begin end;
procedure TQ.V05(B: Byte); begin end;
procedure TQ.V06(B: Byte); begin end;
procedure TQ.V07(B: Byte); begin end;
procedure TQ.V08(B: Byte); begin end;
procedure TQ.V09(B: Byte); begin end;
procedure TQ.V10(B: Byte); begin end;
procedure TQ.V11(B: Byte); begin end;
procedure TP.M(O: TQ);
begin
  O.V11(FA8);
end;
end.
