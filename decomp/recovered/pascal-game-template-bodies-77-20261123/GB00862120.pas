unit GB00862120;
interface
type
TN = class(TObject)
  function dep_00895F6C(var V: AnsiString; const Name: AnsiString): Boolean;
  function dep_008959F8(const Name: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TL = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(P: TObject);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TLC = class of TL;
TC = class(TObject)
  procedure dep_00861970(const S: AnsiString);
end;
TS = class(TObject)
  F4: Integer; F8: Integer; FC: TC;
  procedure dep_00861EAC(const S: AnsiString);
  procedure dep_00861EE8(const S: AnsiString);
  function dep_00861ED0: AnsiString;
end;
TX = class(TObject)
  procedure dep_00425D38;
  function dep_00861F94: TS;
  procedure sub_00862120(P: TObject);
end;
var dep_00894E68: TLC;
implementation
function TN.dep_00895F6C(var V: AnsiString; const Name: AnsiString): Boolean; begin Result := False; end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
constructor TL.dep_008986C0; begin end;
procedure TL.dep_0089917C(P: TObject); begin end;
function TL.dep_0089909C: Integer; begin Result := 0; end;
function TL.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TC.dep_00861970(const S: AnsiString); begin end;
procedure TS.dep_00861EAC(const S: AnsiString); begin end;
procedure TS.dep_00861EE8(const S: AnsiString); begin end;
function TS.dep_00861ED0: AnsiString; begin end;
procedure TX.dep_00425D38; begin end;
function TX.dep_00861F94: TS; begin Result := nil; end;
procedure TX.sub_00862120(P: TObject);
var S: AnsiString; I: Integer; L: TL; E: TN; T: TS;
begin
  dep_00425D38;
  L := dep_00894E68.dep_008986C0;
  L.dep_0089917C(P);
  for I := 0 to L.dep_0089909C - 1 do
  begin
    E := L.dep_008990A4(I);
    T := dep_00861F94;
    if E.dep_00895F6C(S, 'NameLibrary') then T.dep_00861EAC(S);
    if E.dep_00895F6C(S, 'FileNameLibrary') then
    begin
      T.dep_00861EE8(S);
      T.FC.dep_00861970(T.dep_00861ED0);
    end;
  end;
  L.Destroy;
end;
end.
