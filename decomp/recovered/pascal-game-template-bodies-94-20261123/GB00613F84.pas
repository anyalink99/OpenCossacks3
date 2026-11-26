unit GB00613F84;
interface
type
TR = class(TObject)
  function dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString;
  function dep_00896B1C(const N: AnsiString; D: Single): Single;
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Single;
  F10: AnsiString;
  F14: AnsiString;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3(const S: AnsiString); virtual;
  function sub_00613F84(P: TR): Boolean;
end;
implementation
function TR.dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString; begin end;
function TR.dep_00896B1C(const N: AnsiString; D: Single): Single; begin Result := 0; end;
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3(const S: AnsiString); begin end;
function TX.sub_00613F84(P: TR): Boolean;
var RA: Boolean absolute Result;
begin
  Result := False;
  if P <> nil then begin
    V3(P.dep_00896BAC('Name', F8));
    F10 := P.dep_00896BAC('PlayerRace', F10);
    F14 := P.dep_00896BAC('PlayerName', F14);
    FC := P.dep_00896B1C('TimeOut', FC);
    Result := True;
  end;
end;
end.
