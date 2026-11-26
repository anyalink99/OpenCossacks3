unit GB00797A5C;
interface
type
TPArr = array[0..0] of TObject;
PPArr = ^TPArr;
TL = class(TObject)
  F4: Pointer;
  F8: PPArr;
  FC: Integer;
end;
TX = class(TObject)
  procedure dep_007979E0(O: TObject; var D: Single);
  function sub_00797A5C(L: TL; var Best: Single): Integer;
end;
implementation
procedure TX.dep_007979E0(O: TObject; var D: Single); begin end;
function TX.sub_00797A5C(L: TL; var Best: Single): Integer;
var I: Integer; D: Single; SA: Pointer absolute Self; LA: Pointer absolute L;
begin
  Result := -1;
  Best := -1;
  for I := 0 to L.FC - 1 do
  begin
    dep_007979E0(L.F8^[I], D);
    if Best < 0 then
    begin
      Best := D;
      Result := I;
    end
    else if D < Best then
    begin
      Best := D;
      Result := I;
    end;
  end;
end;
end.
