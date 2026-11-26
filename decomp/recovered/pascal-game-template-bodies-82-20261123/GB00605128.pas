unit GB00605128;
interface
type
TL = class(TObject)
  function dep_00425DDC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TL;
  Pad1: array[0..$58-$18-1] of Byte;
  F58: Integer;
  procedure dep_0060500C(I: Integer);
  function sub_00605128: Integer;
end;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
procedure TX.dep_0060500C(I: Integer); begin end;
function TX.sub_00605128: Integer;
begin
  Result := F58;
  if F14.dep_00425DDC <> 0 then begin
    Inc(F58);
    if F58 = F14.dep_00425DDC then Dec(F58) else dep_0060500C(F58);
    Result := F58;
  end;
end;
end.
