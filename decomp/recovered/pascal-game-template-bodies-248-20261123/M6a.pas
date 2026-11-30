unit M6a;
interface
uses Classes;
type
TOSWImageGuiControl = class(TObject)
  procedure InternalMouseMove(Shift: TShiftState; X, Y: Integer); virtual;
end;
TXGuiListBox = class(TOSWImageGuiControl)
  Pad0: array[0..$294-5] of Byte;
  FHotItem: Integer;
  function dep_005F4BB8(Y: Integer): Integer;
  procedure InternalMouseMove(Shift: TShiftState; X, Y: Integer); override;
end;
implementation
procedure TOSWImageGuiControl.InternalMouseMove(Shift: TShiftState; X, Y: Integer); begin end;
function TXGuiListBox.dep_005F4BB8(Y: Integer): Integer; begin Result := 0; end;
procedure TXGuiListBox.InternalMouseMove(Shift: TShiftState; X, Y: Integer);
begin
  FHotItem := dep_005F4BB8(Y);
  inherited;
end;
end.
