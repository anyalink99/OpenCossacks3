unit GB0052E79C;
interface
type
TP = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Integer;
end;
TX = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  function dep_0052E9A8: TP;
  function sub_0052E79C: Integer;
end;
implementation
function TX.dep_0052E9A8: TP; begin Result := nil; end;
function TX.sub_0052E79C: Integer;
var P: TP;
begin
  Result := 0;
  P := dep_0052E9A8;
  if P <> nil then begin
    F8 := P.F18;
    Result := F8;
  end;
end;
end.
