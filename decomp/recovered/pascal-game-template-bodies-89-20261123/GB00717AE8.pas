//@TXProject.SetUseProgressControlThread
unit GB00717AE8;
interface
type
TXProject = class(TObject)
  Pad: array[0..$74-5] of Byte;
  F74: Byte;
  Pad2: array[$75..$1D0] of Byte;
  F1D1: Boolean;
  F1D2: Boolean;
  F1D3: Boolean;
  procedure dep_00717A84(B: Boolean);
  procedure SetUseProgressControlThread(Value: Boolean);
end;
implementation
procedure TXProject.dep_00717A84(B: Boolean); begin end;
procedure TXProject.SetUseProgressControlThread(Value: Boolean);
begin
  F1D3 := Value;
  dep_00717A84(F1D1 and F1D3 and (F74 = 2));
end;
end.
