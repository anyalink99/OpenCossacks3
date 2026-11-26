unit GB0056A838;
interface
type
TI = class(TObject)
  procedure dep_00862854(P: Integer);
end;
TIArr = array[0..0] of TI;
PIArr = ^TIArr;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
end;
TX = class(TObject)
  F4: TL;
  function dep_0056A93C(P: Integer): Integer;
  function dep_0056A8BC: Integer;
  function sub_0056A838(P: Integer): TI;
end;
implementation
procedure TI.dep_00862854(P: Integer); begin end;
function TX.dep_0056A93C(P: Integer): Integer; begin Result := 0; end;
function TX.dep_0056A8BC: Integer; begin Result := 0; end;
function TX.sub_0056A838(P: Integer): TI;
var I: Integer;
begin
  I := dep_0056A93C(P);
  if I >= 0 then
    Result := F4.F8^[I]
  else begin
    I := dep_0056A8BC;
    F4.F8^[I].dep_00862854(P);
    Result := F4.F8^[I];
  end;
end;
end.
