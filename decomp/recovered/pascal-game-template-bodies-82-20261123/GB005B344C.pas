unit GB005B344C;
interface
type
TP = class(TObject)
  F4: Pointer;
end;
TD005B38AC = class(TObject)
  constructor dep_005B38AC;
  procedure dep_005B3994(P: TP);
end;
TD005B38ACC = class of TD005B38AC;
TL = class(TObject)
  procedure dep_0089DD90(P: Pointer);
end;
TX = class(TObject)
  F4: Integer;
  F8: TL;
  procedure dep_005B34BC(P: TP);
  function sub_005B344C(P: TP): TD005B38AC;
end;
var dep_005B3300: TD005B38ACC;
implementation
constructor TD005B38AC.dep_005B38AC; begin end;
procedure TD005B38AC.dep_005B3994(P: TP); begin end;
procedure TL.dep_0089DD90(P: Pointer); begin end;
procedure TX.dep_005B34BC(P: TP); begin end;
function TX.sub_005B344C(P: TP): TD005B38AC;
begin
  if P = nil then Result := nil
  else begin
    if P.F4 <> nil then dep_005B34BC(P);
    Result := dep_005B3300.dep_005B38AC;
    F8.dep_0089DD90(Result);
    Result.dep_005B3994(P);
  end;
end;
end.
