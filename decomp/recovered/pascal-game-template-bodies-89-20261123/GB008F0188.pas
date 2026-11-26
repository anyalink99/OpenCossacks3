unit GB008F0188;
interface
type
TShiftState = set of (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
TPoint = packed record X, Y: Integer; end;
TH = class(TObject)
  procedure dep_00716F68(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
end;
TX = class(TObject)
  Pad0: array[0..$2FC-5] of Byte;
  F2FC: TH;
  procedure sub_008F0188(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
end;
implementation
procedure TH.dep_00716F68(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); begin end;
procedure TX.sub_008F0188(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  if F2FC <> nil then F2FC.dep_00716F68(Sender, Shift, MousePos, Handled);
end;
end.
