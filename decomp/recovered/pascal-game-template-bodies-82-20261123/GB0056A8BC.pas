unit GB0056A8BC;
interface
type
TD00862740 = class(TObject) constructor dep_00862740; end;
TD00862740C = class of TD00862740;
TD00866154 = class(TObject) constructor dep_00866154(P: Pointer); end;
TD00866154C = class of TD00866154;
TL = class(TObject)
  function dep_0089DD90(O: TObject): Integer;
end;
TX = class(TObject)
  F4: TL;
  F8: TL;
  function sub_0056A8BC: Integer;
end;
var
  dep_0086245C: TD00862740C;
  dep_008623FC: TD00866154C;
implementation
constructor TD00862740.dep_00862740; begin end;
constructor TD00866154.dep_00866154(P: Pointer); begin end;
function TL.dep_0089DD90(O: TObject): Integer; begin Result := 0; end;
function TX.sub_0056A8BC: Integer;
begin
  Result := F4.dep_0089DD90(dep_0086245C.dep_00862740);
  F8.dep_0089DD90(dep_008623FC.dep_00866154(nil));
end;
end.
