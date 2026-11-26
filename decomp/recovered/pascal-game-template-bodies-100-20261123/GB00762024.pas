unit GB00762024;
interface
type
TQ = class(TObject)
  procedure dep_007059F0(const A: array of Pointer);
end;
TP = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TQ;
end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TP;
  F4C: Integer;
  function sub_00762024(P: Pointer): Integer;
end;
implementation
procedure TQ.dep_007059F0(const A: array of Pointer); begin end;
function TX.sub_00762024(P: Pointer): Integer;
var L: array of Pointer;
begin
  if (F48 <> nil) and (F48.F14 <> nil) then begin
    SetLength(L, 2);
    L[0] := @Result;
    L[1] := P;
    F48.F14.dep_007059F0(L);
  end else
    Result := F4C;
end;
end.
