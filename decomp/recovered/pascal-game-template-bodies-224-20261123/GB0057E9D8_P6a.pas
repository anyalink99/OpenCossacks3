unit GB0057E9D8_P6a;
//VA 0057E9D8
//SYM TXButton.InternalMouseDown
//BIND GB0057E9D8_P6a.TOSWBaseGuiControl.InternalMouseDown=00869F38
//NOTE hand-written: TXButton.InternalMouseDown override (GLGui port, slot $E8): delegate to the master button, else inherited and the pressed-state/event/focus update; ancestor virtual slots declared from the VMTs at their native VAs
interface
uses Classes;
type
TMouseButton = (mbLeft, mbRight, mbMiddle);  { Controls.TMouseButton; Controls needs resources the probe carrier lacks }
TXButtonState = class(TObject)
end;
TOSWCadenceAbleComponent = class(TComponent)
public
  procedure DoProgress(Sender: TObject); virtual;
end;
TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
public
  procedure NotifyChange(Sender: TObject); virtual;
end;
TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
protected
  procedure dep_004CC3A4; virtual;  { slot $38 }
  procedure dep_004CC3B0; virtual;  { slot $3C }
  procedure dep_004C99A8; virtual;  { slot $40 }
  procedure dep_004CAB0C; virtual;  { slot $44 }
  procedure dep_004C99EC; virtual;  { slot $48 }
  procedure dep_004C9928; virtual;  { slot $4C }
  procedure dep_004CA590; virtual;  { slot $50 }
  procedure dep_004CA690; virtual;  { slot $54 }
  procedure dep_004CA6AC; virtual;  { slot $58 }
  procedure dep_004CA740; virtual;  { slot $5C }
  procedure dep_004CA884; virtual;  { slot $60 }
  procedure dep_004CA8F4; virtual;  { slot $64 }
  procedure dep_004CA980; virtual;  { slot $68 }
  procedure dep_004C9EE4; virtual;  { slot $6C }
  procedure dep_004C9F04; virtual;  { slot $70 }
  procedure dep_004C9E8C; virtual;  { slot $74 }
  procedure dep_004C9A64; virtual;  { slot $78 }
  procedure dep_004CBBA0; virtual;  { slot $7C }
  procedure dep_004CBC20; virtual;  { slot $80 }
  procedure dep_004CB90C; virtual;  { slot $84 }
  procedure dep_004C99F0; virtual;  { slot $88 }
  procedure dep_004C99F4; virtual;  { slot $8C }
  procedure dep_004C9A0C; virtual;  { slot $90 }
  procedure dep_004CBD30; virtual;  { slot $94 }
  procedure dep_004CBF58; virtual;  { slot $98 }
  procedure dep_004CBFB4; virtual;  { slot $9C }
  procedure dep_004CB85C; virtual;  { slot $A0 }
  procedure dep_004CB948; virtual;  { slot $A4 }
  procedure dep_004CB8DC; virtual;  { slot $A8 }
  procedure dep_004CC514; virtual;  { slot $AC }
end;
TOSWBaseGui = class(TOSWBaseSceneObject)
protected
  procedure dep_008687C0; virtual;  { slot $B0 }
  procedure dep_008687C8; virtual;  { slot $B4 }
  procedure dep_008691C0; virtual;  { slot $B8 }
  procedure dep_00869258; virtual;  { slot $BC }
  procedure dep_0086925C; virtual;  { slot $C0 }
  procedure dep_00869260; virtual;  { slot $C4 }
  procedure dep_00869254; virtual;  { slot $C8 }
  procedure dep_008688B8; virtual;  { slot $CC }
  procedure dep_00868D54; virtual;  { slot $D0 }
  procedure dep_008689D0; virtual;  { slot $D4 }
  procedure dep_00868E68; virtual;  { slot $D8 }
  procedure dep_00868580; virtual;  { slot $DC }
  procedure dep_00868674; virtual;  { slot $E0 }
  procedure dep_00869ACC; virtual;  { slot $E4 }
public
  procedure dep_00867DA4(Value: Boolean);
end;
TOSWBaseGuiControl = class(TOSWBaseGui)
protected
  procedure InternalMouseDown(Shift: TShiftState; Button: TMouseButton; X, Y: Integer); virtual;
end;
TOSWBaseGuiTextControl = class(TOSWBaseGuiControl)
end;
TOSWImageGuiControl = class(TOSWBaseGuiTextControl)
end;
TXButton = class(TOSWImageGuiControl)
private
  FFields30: array[$30..$267] of Byte;
  F268: TXButtonState;
  FFields26C: array[$26C..$27B] of Byte;
  F27C: TXButtonState;
  F280: TXButtonState;
  F284: Boolean;
  FFields285: array[$285..$287] of Byte;
  FOnPress: TNotifyEvent;
  FFields290: array[$290..$29F] of Byte;
  FMaster: TXButton;
  F2A4: Boolean;
  F2A5: Byte;
public
  procedure InternalMouseDown(Shift: TShiftState; Button: TMouseButton; X, Y: Integer); override;
end;
implementation
procedure TOSWCadenceAbleComponent.DoProgress(Sender: TObject); begin end;
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); begin end;
procedure TOSWBaseSceneObject.dep_004CC3A4; begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
procedure TOSWBaseSceneObject.dep_004C9928; begin end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
procedure TOSWBaseSceneObject.dep_004CA8F4; begin end;
procedure TOSWBaseSceneObject.dep_004CA980; begin end;
procedure TOSWBaseSceneObject.dep_004C9EE4; begin end;
procedure TOSWBaseSceneObject.dep_004C9F04; begin end;
procedure TOSWBaseSceneObject.dep_004C9E8C; begin end;
procedure TOSWBaseSceneObject.dep_004C9A64; begin end;
procedure TOSWBaseSceneObject.dep_004CBBA0; begin end;
procedure TOSWBaseSceneObject.dep_004CBC20; begin end;
procedure TOSWBaseSceneObject.dep_004CB90C; begin end;
procedure TOSWBaseSceneObject.dep_004C99F0; begin end;
procedure TOSWBaseSceneObject.dep_004C99F4; begin end;
procedure TOSWBaseSceneObject.dep_004C9A0C; begin end;
procedure TOSWBaseSceneObject.dep_004CBD30; begin end;
procedure TOSWBaseSceneObject.dep_004CBF58; begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.dep_004CB85C; begin end;
procedure TOSWBaseSceneObject.dep_004CB948; begin end;
procedure TOSWBaseSceneObject.dep_004CB8DC; begin end;
procedure TOSWBaseSceneObject.dep_004CC514; begin end;
procedure TOSWBaseGui.dep_008687C0; begin end;
procedure TOSWBaseGui.dep_008687C8; begin end;
procedure TOSWBaseGui.dep_008691C0; begin end;
procedure TOSWBaseGui.dep_00869258; begin end;
procedure TOSWBaseGui.dep_0086925C; begin end;
procedure TOSWBaseGui.dep_00869260; begin end;
procedure TOSWBaseGui.dep_00869254; begin end;
procedure TOSWBaseGui.dep_008688B8; begin end;
procedure TOSWBaseGui.dep_00868D54; begin end;
procedure TOSWBaseGui.dep_008689D0; begin end;
procedure TOSWBaseGui.dep_00868E68; begin end;
procedure TOSWBaseGui.dep_00868580; begin end;
procedure TOSWBaseGui.dep_00868674; begin end;
procedure TOSWBaseGui.dep_00869ACC; begin end;
procedure TOSWBaseGui.dep_00867DA4(Value: Boolean); begin end;
procedure TOSWBaseGuiControl.InternalMouseDown(Shift: TShiftState; Button: TMouseButton; X, Y: Integer); begin end;
procedure TXButton.InternalMouseDown(Shift: TShiftState; Button: TMouseButton; X, Y: Integer);
begin
  if FMaster <> nil then
    FMaster.InternalMouseDown(Shift, Button, X, Y)
  else begin
    inherited;
    if F284 then begin
      if F2A5 in [0, 1] then begin
        F27C := F268;
        F280 := F268;
      end;
      if Assigned(FOnPress) then FOnPress(Self);
      dep_00867DA4(True);
    end;
  end;
end;
end.
