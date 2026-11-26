unit GB005B35B8;
interface
type
TP = class(TObject)
  F4: Integer;
end;
TL = class(TObject)
  function dep_0089DF38(I: Integer): Integer;
end;
TX = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TL;
  function dep_005B35D8: TP;
  function sub_005B35B8: Integer;
end;
implementation
function TL.dep_0089DF38(I: Integer): Integer; begin Result := 0; end;
function TX.dep_005B35D8: TP; begin Result := nil; end;
function TX.sub_005B35B8: Integer;
var P: TP;
begin
  P := dep_005B35D8;
  if P = nil then begin Result := -1; Exit; end;
  Result := F8.dep_0089DF38(P.F4);
end;
end.
