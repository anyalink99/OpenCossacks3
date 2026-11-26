//@TMainForm.MouseWheelUp
unit GB008F0150;
interface
type
TShiftState = set of (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
TPoint = packed record X, Y: Integer; end;
TV = class(TObject)
  procedure dep_00716E2C(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
end;
TMainForm = class(TObject)
  Pad: array[0..$2FC-5] of Byte;
  F2FC: TV;
  procedure MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
end;
implementation
procedure TV.dep_00716E2C(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); begin end;
procedure TMainForm.MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  if F2FC <> nil then
    F2FC.dep_00716E2C(Sender, Shift, MousePos, Handled);
end;
end.
