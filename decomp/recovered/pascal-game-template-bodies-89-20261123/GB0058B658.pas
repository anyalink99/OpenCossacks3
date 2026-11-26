unit GB0058B658;
interface
type
TI = class(TObject)
  procedure dep_0058B134;
end;
TX = class(TObject)
  Pad0: array[0..$20-5] of Byte;
  F20: Integer;
  function dep_00425DDC: Integer;
  function dep_00425C6C: TI;
  function sub_0058B658: TI;
end;
implementation
procedure TI.dep_0058B134; begin end;
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00425C6C: TI; begin Result := nil; end;
function TX.sub_0058B658: TI;
begin
  if dep_00425DDC < F20 then begin
    Result := dep_00425C6C;
    Result.dep_0058B134;
  end else Result := nil;
end;
end.
