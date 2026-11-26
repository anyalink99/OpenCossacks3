unit GB0050AE20;
interface
type
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: Byte;
  procedure dep_0050A7A0;
  procedure dep_0050AC78;
  procedure SetMode(Value: Byte);
end;
implementation
procedure TX.dep_0050A7A0; begin end;
procedure TX.dep_0050AC78; begin end;
procedure TX.SetMode(Value: Byte);
begin
  if Value <> F48 then begin
    if F48 <> 0 then dep_0050A7A0;
    F48 := Value;
    dep_0050AC78;
  end;
end;
end.
