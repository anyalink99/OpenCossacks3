unit GB007A2D88;
interface
type
TQ = class(TObject)
  procedure dep_007AA210(const S: ShortString);
end;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: AnsiString;
  function dep_007A2C08: TQ;
  procedure dep_007A29C4;
  procedure M;
end;
implementation
procedure TQ.dep_007AA210(const S: ShortString); begin end;
function TX.dep_007A2C08: TQ; begin Result := nil; end;
procedure TX.dep_007A29C4; begin end;
procedure TX.M;
begin
  if dep_007A2C08 <> nil then
    dep_007A2C08.dep_007AA210(F18);
  dep_007A29C4;
end;
end.
