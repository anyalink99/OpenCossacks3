unit GB005FAE00;
interface
type
TPt = record X, Y: Integer; end;
TMouse = class(TObject)
  function dep_00496C34: TPt;
end;
TScreen = class(TObject)
  function dep_0047A1D0: Integer;
  function dep_0047A1C4: Integer;
end;
var dep_008FCC3C: ^TMouse;
var dep_008FCD5C: ^TScreen;
function dep_004A6A5C(X: Single): Integer;
procedure dep_00408EFC(F, X, Y, D, E: Integer); stdcall;
procedure sub_005FAE00(Button, State: Integer); stdcall;
implementation
function TMouse.dep_00496C34: TPt; begin end;
function TScreen.dep_0047A1D0: Integer; begin end;
function TScreen.dep_0047A1C4: Integer; begin end;
function dep_004A6A5C(X: Single): Integer; begin end;
procedure dep_00408EFC(F, X, Y, D, E: Integer); stdcall; begin end;
procedure sub_005FAE00(Button, State: Integer); stdcall;
var
  X, Y: Integer;
begin
  X := dep_004A6A5C(dep_008FCC3C^.dep_00496C34.X * 65535 / dep_008FCD5C^.dep_0047A1D0);
  Y := dep_004A6A5C(dep_008FCC3C^.dep_00496C34.Y * 65535 / dep_008FCD5C^.dep_0047A1C4);
  case Button of
    0:
      begin
        if (State = 0) or (State = 1) then
          dep_00408EFC($8002, X, Y, 0, 0);
        if (State = 0) or (State = 2) then
          dep_00408EFC($8004, X, Y, 0, 0);
      end;
    1:
      begin
        if (State = 0) or (State = 1) then
          dep_00408EFC($8008, X, Y, 0, 0);
        if (State = 0) or (State = 2) then
          dep_00408EFC($8010, X, Y, 0, 0);
      end;
    2:
      begin
        if (State = 0) or (State = 1) then
          dep_00408EFC($8020, X, Y, 0, 0);
        if (State = 0) or (State = 2) then
          dep_00408EFC($8040, X, Y, 0, 0);
      end;
  end;
end;
end.
