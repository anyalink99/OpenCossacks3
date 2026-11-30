unit GB008F0068_R2b;
interface
type
TShiftState = set of (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
TQ = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Integer;
end;
TW = class(TObject)
  function dep_00710070: TQ;
  procedure dep_00716A2C(Sender: TObject; Shift: TShiftState; X, Y: Integer);
end;
TMainForm = class(TObject)
  Pad0: array[0..$2FC-5] of Byte;
  F2FC: TW;
  procedure MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
end;
implementation
function TW.dep_00710070: TQ; begin Result := nil; end;
procedure TW.dep_00716A2C(Sender: TObject; Shift: TShiftState; X, Y: Integer); begin end;
procedure TMainForm.MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if Assigned(F2FC) and (F2FC.dep_00710070.F50 <> 0) then
    F2FC.dep_00716A2C(Sender, Shift, X, Y);
end;
end.
