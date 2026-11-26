unit GB00605D20;
interface
type
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0060590C(I: Integer): Pointer;
end;
TOSWMovement = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  procedure dep_00605C44(I: Integer);
  procedure SetActivePath(Value: Pointer);
end;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_0060590C(I: Integer): Pointer; begin Result := nil; end;
procedure TOSWMovement.dep_00605C44(I: Integer); begin end;
procedure TOSWMovement.SetActivePath(Value: Pointer);
var I: Integer;
begin
  dep_00605C44(-1);
  for I := 0 to FC.dep_00425DDC - 1 do
    if FC.dep_0060590C(I) = Value then begin
      dep_00605C44(I);
      Break;
    end;
end;
end.