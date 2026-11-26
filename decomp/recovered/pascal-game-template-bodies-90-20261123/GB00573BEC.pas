unit GB00573BEC;
interface
type
TD = class(TObject)
  constructor dep_00846244(A: TObject);
  procedure dep_008460BC(P: Pointer);
end;
TDC = class of TD;
TP = class(TObject)
  constructor Create(A: TObject);
end;
TX = class(TP)
  F4, F8, FC: Integer;
  F10: TD;
  F14: AnsiString;
  function dep_00573BE4: Pointer;
  procedure dep_00573B98(const S: AnsiString);
  constructor Create(A: TObject);
end;
var dep_00838EE8: TDC;
implementation
constructor TD.dep_00846244(A: TObject); begin end;
procedure TD.dep_008460BC(P: Pointer); begin end;
constructor TP.Create(A: TObject); begin end;
function TX.dep_00573BE4: Pointer; begin Result := nil; end;
procedure TX.dep_00573B98(const S: AnsiString); begin end;
function dep_00572B78(P: Pointer): Pointer; begin Result := nil; end;
function dep_00573DB0(A: TObject): AnsiString; begin end;
constructor TX.Create(A: TObject);
var O: TD; S: AnsiString;
begin
  A := A;
  inherited Create(A);
  O := dep_00838EE8.dep_00846244(nil);
  F10 := O;
  O.dep_008460BC(dep_00572B78(dep_00573BE4));
  S := dep_00573DB0(A);
  dep_00573B98(S);
  F14 := '';
  FC := 0;
end;
end.
