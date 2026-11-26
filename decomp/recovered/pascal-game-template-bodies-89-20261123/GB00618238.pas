unit GB00618238;
interface
type
TC0086245C = class(TObject) end;
TY = class(TObject)
  procedure dep_006174CC(const Name: AnsiString; Value: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TC0086245C;
  F10: TObject;
  F14: TObject;
  Pad18: array[0..7] of Byte;
  F20: TY;
  procedure sub_00618238(const Name: AnsiString; Value: TObject);
end;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TY.dep_006174CC(const Name: AnsiString; Value: TObject); begin end;
procedure TX.sub_00618238(const Name: AnsiString; Value: TObject);
var O: TObject;
begin
  if dep_0040BE30(Name, 'CustomMachine') or dep_0040BE30(Name, 'StateMachine') then begin
    O := Value;
    if O is TC0086245C then FC := TC0086245C(O) else FC := nil;
  end else if dep_0040BE30(Name, 'StateIndex') then F10 := Value
  else if dep_0040BE30(Name, 'Interval') then F14 := Value
  else F20.dep_006174CC(Name, Value);
end;
end.