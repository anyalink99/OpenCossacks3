unit GB007D1DAC;
interface
type
TG = class(TObject)
  procedure dep_007CA310(O: TObject);
end;
TS = class(TObject) public
  F4: Integer; F8: TG; FPad: array[0..$37] of Byte; F44: Integer; F48, F4C, F50, F54: Integer; F58: Pointer; F5C: Integer; F60: Pointer;
  function dep_007D1E20: Integer;
  function dep_007D3060: Integer;
  procedure dep_007D223C;
  procedure sub_007D1DAC(I: Integer);
end;
implementation
procedure TG.dep_007CA310(O: TObject); begin end;
function TS.dep_007D1E20: Integer; begin Result := 0; end;
function TS.dep_007D3060: Integer; begin Result := 0; end;
procedure TS.dep_007D223C; begin end;
procedure TS.sub_007D1DAC(I: Integer);
var Old: Integer;
begin
  Old := Old; Old := Old;
  Old := F44;
  if dep_007D1E20 - 1 < I then F44 := dep_007D1E20 - 1
  else if I < 0 then F44 := 0
  else F44 := I;
  I := dep_007D3060;
  F44 := I;
  if Old <> I then begin
    if F58 <> nil then F8.dep_007CA310(TObject(F58));
    if (F60 <> nil) and (F44 = 0) then F8.dep_007CA310(TObject(F60));
    dep_007D223C;
  end;
end;
end.
