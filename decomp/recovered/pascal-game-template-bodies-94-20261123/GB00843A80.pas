unit GB00843A80;
interface
type
TA = class(TObject)
  procedure v0; virtual;
  procedure m(P: TObject); virtual;
end;
TP = class(TObject)
  function dep_00895430(const S: AnsiString): TP;
end;
TX = class(TObject)
  function dep_008394E8(P: TP): Boolean;
  function dep_00843E5C: Integer;
  function dep_00843E04(I: Integer): TA;
  function sub_00843A80(P: TP): Boolean;
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
procedure TA.v0; begin end;
procedure TA.m(P: TObject); begin end;
function TP.dep_00895430(const S: AnsiString): TP; begin Result := nil; end;
function TX.dep_008394E8(P: TP): Boolean; begin Result := False; end;
function TX.dep_00843E5C: Integer; begin Result := 0; end;
function TX.dep_00843E04(I: Integer): TA; begin Result := nil; end;
function dep_0040C758(V: Integer): AnsiString; begin end;
function TX.sub_00843A80(P: TP): Boolean;
var L: TP; I: Integer;
begin
  Result := False;
  if dep_008394E8(P) then begin
    L := P.dep_00895430('Children');
    for I := 0 to dep_00843E5C - 1 do
      dep_00843E04(I).m(L.dep_00895430(dep_0040C758(I)));
    Result := True;
  end;
end;
end.
