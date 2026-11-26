unit GB00731388;
interface
type
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  Pad1: array[0..$1C-$10-1] of Byte;
  F1C: Integer;
end;
TI = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TL;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
  function dep_00425DDC: Integer;
  function dep_00731360(I: Integer): TI;
  procedure SetCurrentIndex(Value: Integer);
end;
implementation
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00731360(I: Integer): TI; begin Result := nil; end;
procedure TX.SetCurrentIndex(Value: Integer);
begin
  F1C := Value;
  if (Value > -1) and (Value < dep_00425DDC) then
    if dep_00731360(Value).F1C.FC > 0 then
      dep_00731360(Value).F1C.F1C := 0
    else
      dep_00731360(Value).F1C.F1C := -1;
end;
end.
