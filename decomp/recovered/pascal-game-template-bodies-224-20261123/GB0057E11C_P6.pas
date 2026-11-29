unit GB0057E11C_P6;
//VA 0057E11C
//SYM TXButton.DoRender
//BIND GB0057E11C_P6.TOSWImageGuiControl.DoRender=00869330
//NOTE hand-written: TXButton.DoRender override (slot $98): copy layout from the master button, apply the forced/hover/current image state, then inherited DoRender
interface
uses Classes;
type
TRenderContextInfo = record
  Data: array[0..$FF] of Byte;
end;
TXButtonState = class(TObject)
public
  procedure dep_0057DB58;  { applies the state's image to its owner button }
end;
TOSWImageGuiControl = class(TComponent)
private
  FFields30: array[$30..$AF] of Byte;
  FB0: Integer;
  FB4: Boolean;
  FB5: Boolean;
  FFieldsB6: array[$B6..$B7] of Byte;
  FB8: Integer;
  FBC: Integer;
public
  procedure DoRender(var rci: TRenderContextInfo; renderSelf, renderChildren: Boolean); virtual;
end;
TXButton = class(TOSWImageGuiControl)
private
  FFieldsC0: array[$C0..$26F] of Byte;
  F270: TXButtonState;
  F274: TXButtonState;
  F278: TXButtonState;
  F27C: TXButtonState;
  F280: TXButtonState;
  FFields284: array[$284..$29F] of Byte;
  FMaster: TXButton;
  F2A4: Boolean;
public
  procedure DoRender(var rci: TRenderContextInfo; renderSelf, renderChildren: Boolean); override;
end;
function dep_00867F2C: TObject;  { control under the mouse }
implementation
procedure TXButtonState.dep_0057DB58; begin end;
procedure TOSWImageGuiControl.DoRender(var rci: TRenderContextInfo; renderSelf, renderChildren: Boolean); begin end;
function dep_00867F2C: TObject; begin Result := nil; end;
procedure TXButton.DoRender(var rci: TRenderContextInfo; renderSelf, renderChildren: Boolean);
var
  State: TXButtonState;
begin
  if FMaster <> nil then begin
    FB8 := FMaster.FB8;
    FBC := FMaster.FBC;
    FB4 := FMaster.FB4;
    FB5 := FMaster.FB5;
    FB0 := FMaster.FB0;
  end;
  State := F280;
  if State = nil then
    if (F27C = F270) and F2A4 and (dep_00867F2C = Self) then
      State := F278
    else
      State := F27C;
  State.dep_0057DB58;
  F280 := nil;
  inherited DoRender(rci, renderSelf, renderChildren);
end;
end.
