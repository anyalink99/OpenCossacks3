unit GB004CC5FC;
interface
type
TR = class(TObject)
  function dep_00896BAC(const N, D: AnsiString): AnsiString;
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure V3(const S: AnsiString); virtual; abstract;
  function sub_004CC5FC(P: TObject): Boolean;
end;
implementation
function TR.dep_00896BAC(const N, D: AnsiString): AnsiString; begin end;
function TX.sub_004CC5FC(P: TObject): Boolean;
var S: AnsiString;
begin
  if P <> nil then begin
    S := TR(P).dep_00896BAC('Name', F8);
    V3(S);
    Result := True;
  end else
    Result := False;
end;
end.
