unit GB00892984;
interface
type
TR = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Boolean;
  Pad1: array[0..$1C-$15-1] of Byte;
  F1C: TR;
  function dep_00892978: Integer;
  procedure sub_00892984(V: Boolean);
end;
implementation
function TX.dep_00892978: Integer; begin Result := 0; end;
procedure TX.sub_00892984(V: Boolean);
var B: Boolean;
begin
  if V <> F14 then begin
    B := V;
    F14 := B;
    if F1C <> nil then
      if B then Dec(F1C.F14, dep_00892978)
      else Inc(F1C.F14, dep_00892978);
  end;
end;
end.
