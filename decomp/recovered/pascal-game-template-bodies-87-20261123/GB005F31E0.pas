unit GB005F31E0;
interface
type
TY = class(TObject)
  function dep_007B1F4C: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$188-5] of Byte;
  F188: TY;
  F18C: Pointer;
  Pad1: array[0..$1AC-$190-1] of Byte;
  F1AC: Boolean;
  procedure dep_00869674(P: Integer);
  procedure sub_005F31E0(P: Integer);
end;
implementation
function TY.dep_007B1F4C: Integer; begin Result := 0; end;
procedure TX.dep_00869674(P: Integer); begin end;
procedure TX.sub_005F31E0(P: Integer);
begin
  if F1AC and (((F188 <> nil) and (F188.dep_007B1F4C = 0)) or ((F188 = nil) and (F18C = nil))) then
    Destroy
  else
    dep_00869674(P);
end;
end.
