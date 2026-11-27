unit GB005A87F8;
interface
uses GC005A87F8;
type
  TSS = (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble);
  TShiftState = set of TSS;
  TNotifyEvent = procedure(Sender: TObject) of object;
  TB = class(TObject)
    Pad0: array[0..$A8-5] of Byte;
    FA8, FAC: Integer;
    Pad1: array[0..$B8-$B0-1] of Byte;
    FB8, FBC: Integer;
  end;
  TX = class(TObject)
    Pad0: array[0..$A8-5] of Byte;
    FA8, FAC: Integer;
    Pad1: array[0..$F4-$B0-1] of Byte;
    FF4, FF8: Single;
    Pad2: array[0..$268-$FC-1] of Byte;
    F268, F26C, F270: TB;
    F274: Single;
    Pad3: array[0..$27C-$278-1] of Byte;
    F27C: Integer;
    F280: Single;
    Pad4: array[0..$288-$284-1] of Byte;
    F288: TNotifyEvent;
    F290: Boolean;
    procedure dep_00867DA4(K: Byte);
    procedure sub_005A87F8(Sender: TObject; Shift: TShiftState; X, Y: Integer);
  end;
implementation
procedure TX.dep_00867DA4(K: Byte); begin end;
procedure TX.sub_005A87F8(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if (ssLeft in Shift) and (Sender = F268) then
    if F290 then
    begin
      if FA8 > 0 then
      begin
        F274 := (dep_00900070.dep_00496C34.X - F27C) * FA8 / (FA8 * FF4 - F26C.FA8 - F270.FA8 - F268.FA8 + F26C.FB8 - F270.FB8) + F280;
      end
      else
        F274 := 0;
      if F274 < 0 then F274 := 0;
      if FA8 < F274 then F274 := FA8;
      if Assigned(F288) then F288(Self);
      dep_00867DA4(11);
    end
    else
    begin
      if FAC > 0 then
      begin
        F274 := (dep_00900070.dep_00496C34.Y - F27C) * FAC / (FAC * FF8 - F26C.FAC - F270.FAC - F268.FAC + F26C.FBC - F270.FBC) + F280;
      end
      else
        F274 := 0;
      if F274 < 0 then F274 := 0;
      if FAC < F274 then F274 := FAC;
      if Assigned(F288) then F288(Self);
      dep_00867DA4(11);
    end;
end;

end.
