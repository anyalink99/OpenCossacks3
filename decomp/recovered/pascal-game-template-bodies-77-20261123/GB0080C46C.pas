unit GB0080C46C;
interface
type
TA = class(TObject)
  Pad: array[0..$18-4-1] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TAC = class of TA;
TI = class(TObject)
  F4: Integer; F8: Integer; FC: Integer; F10: Boolean; F11: Boolean;
  procedure dep_00546540(V: Single);
  procedure dep_00546568(V: Single);
end;
TL = class(TObject)
  constructor dep_005469DC;
  function dep_00546B28: TI;
  procedure dep_00546C34;
end;
TLC = class of TL;
TXDecalManager = class(TObject)
  F4: TA; F8: Integer; FC: Integer; F10: Integer; F14: TL; F18: TL; F1C: Integer;
  constructor Create;
  procedure dep_0080C164;
end;
var dep_0089D1DC: TAC; dep_005463C0: TLC;
implementation
constructor TA.dep_0089DD0C; begin end;
procedure TI.dep_00546540(V: Single); begin end;
procedure TI.dep_00546568(V: Single); begin end;
constructor TL.dep_005469DC; begin end;
function TL.dep_00546B28: TI; begin Result := nil; end;
procedure TL.dep_00546C34; begin end;
procedure TXDecalManager.dep_0080C164; begin end;
constructor TXDecalManager.Create;
begin
  inherited Create;
  F4 := dep_0089D1DC.dep_0089DD0C;
  F4.F18 := False;
  F1C := 0;
  F10 := 0;
  F14 := dep_005463C0.dep_005469DC;
  with F14.dep_00546B28 do
  begin
    F4 := -5;
    FC := -2;
    F10 := True;
    F11 := True;
    dep_00546540(0);
    dep_00546568(50);
  end;
  F14.dep_00546C34;
  F18 := dep_005463C0.dep_005469DC;
  with F18.dep_00546B28 do
  begin
    F4 := -6;
    FC := -2;
    F10 := True;
    F11 := True;
    dep_00546540(0);
    dep_00546568(50);
  end;
  F18.dep_00546C34;
  dep_0080C164;
end;
end.
