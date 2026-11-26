unit GB008CC0A4;
interface
type
TPoint = record X, Y: Integer; end;
TMouseButton = (mbLeft, mbRight, mbMiddle);
TShiftState = set of (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
TLB = class(TObject)
  function dep_0046D0D8(const Pos: TPoint; Existing: Boolean): Integer;
end;
TL = class(TObject)
  procedure D1; dynamic;
  procedure D2; dynamic;
  procedure D3; dynamic;
  procedure D4; dynamic;
  procedure D5; dynamic;
  procedure D6; dynamic;
  procedure D7; dynamic;
  procedure D8; dynamic;
  procedure D9; dynamic;
  procedure D10; dynamic;
  procedure D11; dynamic;
  procedure D12; dynamic;
  procedure D13; dynamic;
  procedure D14; dynamic;
  procedure D15; dynamic;
  procedure D16; dynamic;
  procedure D17; dynamic;
end;
TX = class(TObject)
  Pad0: array[0..$33C-$4-1] of Byte;
  F33C: TLB;
  Pad1: array[0..$388-$340-1] of Byte;
  F388: TL;
  procedure sub_008CC0A4(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
end;
function dep_00423680(AX, AY: Integer): TPoint;
implementation
function TLB.dep_0046D0D8(const Pos: TPoint; Existing: Boolean): Integer; begin Result := 0; end;
procedure TL.D1; begin end;
procedure TL.D2; begin end;
procedure TL.D3; begin end;
procedure TL.D4; begin end;
procedure TL.D5; begin end;
procedure TL.D6; begin end;
procedure TL.D7; begin end;
procedure TL.D8; begin end;
procedure TL.D9; begin end;
procedure TL.D10; begin end;
procedure TL.D11; begin end;
procedure TL.D12; begin end;
procedure TL.D13; begin end;
procedure TL.D14; begin end;
procedure TL.D15; begin end;
procedure TL.D16; begin end;
procedure TL.D17; begin end;
function dep_00423680(AX, AY: Integer): TPoint; begin end;
procedure TX.sub_008CC0A4(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if ssDouble in Shift then
    if F33C.dep_0046D0D8(dep_00423680(X, Y), True) = -1 then
      F388.D17;
end;
end.
