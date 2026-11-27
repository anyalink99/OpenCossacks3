unit GB0076AF20;
interface
type
TE = record P: Pointer; V: Integer; end;
TX = class(TObject)
  Pad: array[4..$28F] of Byte;
  F290: array of TE;
  function sub_0076AF20(AP: Pointer): Integer;
end;
implementation
function TX.sub_0076AF20(AP: Pointer): Integer;
begin
  SetLength(F290, High(F290) + 2);
  with F290[High(F290)] do begin
    P := AP;
    V := 0;
  end;
  Result := High(F290) + 1;
end;
end.
