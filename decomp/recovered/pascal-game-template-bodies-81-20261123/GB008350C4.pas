unit GB008350C4;
interface
type
TI = class(TObject)
  F4: Boolean;
  procedure dep_0051567C(B: Boolean);
end;
TI1 = class(TI)
  constructor dep_0056D8A4;
end;
TI1C = class of TI1;
TI3 = class(TI)
  constructor dep_00571128;
end;
TI3C = class of TI3;
TX = class(TObject)
  F4: Byte;
  function dep_00835144: Byte;
  procedure sub_008350C4(Value: Byte);
end;
var dep_0056D7B0: TI1C;
var dep_00570B24: TI3C;
function dep_00514920: TObject;
implementation
procedure TI.dep_0051567C(B: Boolean); begin end;
constructor TI1.dep_0056D8A4; begin end;
constructor TI3.dep_00571128; begin end;
function TX.dep_00835144: Byte; begin Result := 0; end;
function dep_00514920: TObject; begin Result := nil; end;
procedure TX.sub_008350C4(Value: Byte);
var O: TI;
begin
  if Value = dep_00835144 then Exit;
  if dep_00514920 <> nil then
    dep_00514920.Free;
  if Value = 1 then
    O := dep_0056D7B0.dep_0056D8A4
  else if Value = 3 then
    O := dep_00570B24.dep_00571128
  else if Value = 2 then
    O := nil
  else
    O := nil;
  if O <> nil then
  begin
    O.dep_0051567C(True);
    if O.F4 then
      F4 := Value
    else
      F4 := 0;
  end
  else
    F4 := 0;
end;
end.
