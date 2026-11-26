unit GB004A1A70;
interface
type
TP = class(TObject)
  function Write(const Buffer; Count: Integer): Integer;
end;
TOSWMemoryStream = class(TP)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  function dep_00427C64: Integer;
  procedure dep_004284EC(N: Integer);
  function Write(const Buffer; Count: Integer): Integer;
end;
implementation
function TP.Write(const Buffer; Count: Integer): Integer; begin Result := 0; end;
function TOSWMemoryStream.dep_00427C64: Integer; begin Result := 0; end;
procedure TOSWMemoryStream.dep_004284EC(N: Integer); begin end;
function TOSWMemoryStream.Write(const Buffer; Count: Integer): Integer;
var N, D: Integer;
begin
  N := dep_00427C64 + Count;
  if N > F10 then begin
    if N > 64 then D := N div 4
    else if N > 8 then D := 16
    else D := 4;
    dep_004284EC(N + D);
  end;
  Result := inherited Write(Buffer, Count);
end;
end.
