unit GB00514C80;
//SYM TX.SetDataSample
interface
type
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TObject;
  procedure SetDataSample(V: TObject);
end;
implementation
procedure TX.SetDataSample(V: TObject);
begin
  if V <> F14 then begin
    if F14 <> nil then F14.Free;
    F14 := V;
  end;
end;
end.
