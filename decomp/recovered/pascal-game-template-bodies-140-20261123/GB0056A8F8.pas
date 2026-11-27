unit GB0056A8F8;
interface
type
TA = class(TObject) constructor dep_00862740; end; TAC = class of TA;
TB = class(TObject) constructor dep_00866154(P: Pointer); end; TBC = class of TB;
TL = class(TObject) procedure dep_0089DD90(O: TObject); end;
TX = class(TObject)
  F4: TL;
  F8: TL;
  function sub_0056A8F8: TA;
end;
var dep_0086245C: TAC; dep_008623FC: TBC;
implementation
constructor TA.dep_00862740; begin end;
constructor TB.dep_00866154(P: Pointer); begin end;
procedure TL.dep_0089DD90(O: TObject); begin end;
function TX.sub_0056A8F8: TA;
begin
  Result := dep_0086245C.dep_00862740;
  F4.dep_0089DD90(Result);
  F8.dep_0089DD90(dep_008623FC.dep_00866154(nil));
end;
end.
