unit GB008F00FC;
interface
type
TShiftState = set of (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
TPoint = packed record X, Y: Integer; end;
TQ = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Integer;
end;
TW = class(TObject)
  function dep_00710070: TQ;
  procedure dep_007170A4(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
end;
TMainForm = class(TObject)
  Pad0: array[0..$2FC-5] of Byte;
  F2FC: TW;
  procedure MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
end;
implementation
function TW.dep_00710070: TQ; begin Result := nil; end;
procedure TW.dep_007170A4(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); begin end;
procedure TMainForm.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
  if (F2FC <> nil) and (F2FC.dep_00710070.F50 <> 0) then F2FC.dep_007170A4(Sender, Shift, WheelDelta, MousePos, Handled);
end;
end.