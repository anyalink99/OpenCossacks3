unit GB004EEC6Ca;
interface
type
TI = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Byte;
  procedure dep_004EE9D0(P: TObject);
end;
TQ = class(TObject)
  Pad0: array[0..$109-5] of Byte;
  F109: set of 0..7;
end;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TQ;
end;
TX = class(TObject)
  function dep_004EEC34(I: Integer): TI;
  function dep_004EEC64: Integer;
  procedure sub_004EEC6C(P: TP);
end;
var dep_008FC6B8: ^Boolean;
implementation
procedure TI.dep_004EE9D0(P: TObject); begin end;
function TX.dep_004EEC34(I: Integer): TI; begin Result := nil; end;
function TX.dep_004EEC64: Integer; begin Result := 0; end;
procedure TX.sub_004EEC6C(P: TP);
var I: Integer;
begin
  if dep_008FC6B8^ then
    for I := 0 to dep_004EEC64 - 1 do
      if dep_004EEC34(I).F10 in P.F64.F109 then
        dep_004EEC34(I).dep_004EE9D0(P);
end;
end.
