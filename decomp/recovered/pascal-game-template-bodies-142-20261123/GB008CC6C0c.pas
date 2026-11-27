unit GB008CC6C0c;
interface
type
TShiftE = (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
TShiftSet = set of TShiftE;
TC008AA640 = class(TObject)
end;
TL = class(TObject)
  procedure V00; virtual;
  procedure V04; virtual;
  procedure V08; virtual;
  procedure V0C; virtual;
  procedure V10; virtual;
  procedure V14; virtual;
  procedure V18; virtual;
  procedure V1C; virtual;
  procedure V20; virtual;
  procedure V24; virtual;
  procedure V28; virtual;
  procedure V2C; virtual;
  procedure V30; virtual;
  procedure V34; virtual;
  procedure V38; virtual;
  procedure V3C(const S: string; O: TObject); virtual;
  procedure V40; virtual;
  procedure V44; virtual;
  procedure V48; virtual;
  procedure V4C; virtual;
  procedure V50; virtual;
  function V54(const S: string): Integer; virtual;
end;
TX = class(TObject)
  Pad: array[4..$3B3] of Byte;
  F3B4: TL;
  procedure dep_008CC3A8(Sender: TObject; var S: string);
  procedure dep_008CAA5C;
  procedure sub_008CC6C0(Sender: TObject; B: Boolean; Shift: TShiftSet; X, Y: Integer);
end;
implementation
procedure TL.V00; begin end; procedure TL.V04; begin end; procedure TL.V08; begin end; procedure TL.V0C; begin end;
procedure TL.V10; begin end; procedure TL.V14; begin end; procedure TL.V18; begin end; procedure TL.V1C; begin end;
procedure TL.V20; begin end; procedure TL.V24; begin end; procedure TL.V28; begin end; procedure TL.V2C; begin end;
procedure TL.V30; begin end; procedure TL.V34; begin end; procedure TL.V38; begin end;
procedure TL.V3C(const S: string; O: TObject); begin end;
procedure TL.V40; begin end; procedure TL.V44; begin end; procedure TL.V48; begin end; procedure TL.V4C; begin end;
procedure TL.V50; begin end;
function TL.V54(const S: string): Integer; begin Result := 0; end;
procedure TX.dep_008CC3A8(Sender: TObject; var S: string); begin end;
procedure TX.dep_008CAA5C; begin end;
procedure TX.sub_008CC6C0(Sender: TObject; B: Boolean; Shift: TShiftSet; X, Y: Integer);
var S: string;
begin
  if B then Exit;
  if (ssCtrl in Shift) and (Sender is TC008AA640) then
  begin
    dep_008CC3A8(Sender, S);
    if S <> '' then
    begin
      if F3B4.V54(S) = -1 then F3B4.V3C(S, nil);
      dep_008CAA5C;
    end;
  end;
end;
end.
