unit GB007979E0;
//sym TX.sub_007979E0
interface
type
PPArr = ^TPArr;
TPArr = array[0..1000] of TObject;
TP = class(TObject)
  function dep_007BE8D0(O: TObject): Single;
end;
TX = class(TObject)
  F4: Integer;
  F8: PPArr;
  FC: Integer;
  function sub_007979E0(P: TP; var Best: Single): Integer;
end;
implementation
function TP.dep_007BE8D0(O: TObject): Single; begin Result := 0; end;
function TX.sub_007979E0(P: TP; var Best: Single): Integer;
var SA: Pointer absolute Self; PA: Pointer absolute P; T: Single; I: Integer;
begin
  Result := -1;
  Best := -1;
  for I := 0 to FC - 1 do begin
    T := P.dep_007BE8D0(F8^[I]);
    if Best < 0 then begin
      Best := T;
      Result := I;
    end else if T < Best then begin
      Best := T;
      Result := I;
    end;
  end;
end;
end.
