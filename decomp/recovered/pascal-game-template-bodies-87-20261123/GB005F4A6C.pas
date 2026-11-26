unit GB005F4A6C;
interface
type
TQ = class(TObject)
  function dep_005A8C14: Extended;
end;
TX = class(TObject)
  Pad0: array[0..$274-5] of Byte;
  F274: Integer;
  function dep_005F5AE4: Integer;
  procedure dep_005F5674(A: Integer);
  procedure M(A: TQ);
end;
function dep_004A6A5C(S: Single): Integer;
implementation
function TQ.dep_005A8C14: Extended; begin Result := 0; end;
function TX.dep_005F5AE4: Integer; begin Result := 0; end;
procedure TX.dep_005F5674(A: Integer); begin end;
function dep_004A6A5C(S: Single): Integer; begin Result := 0; end;
procedure TX.M(A: TQ);
begin
  dep_005F5674(dep_004A6A5C((dep_005F5AE4 - F274) * A.dep_005A8C14));
end;
end.
