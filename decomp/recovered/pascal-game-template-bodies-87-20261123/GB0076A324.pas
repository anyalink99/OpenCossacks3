unit GB0076A324;
interface
type
TR = class(TObject)
  function dep_008959F8(const S: AnsiString): TObject;
end;
TQ = class(TObject)
  procedure dep_00897D88;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TQ;
  procedure dep_0076A030(A: TR);
  procedure M(A: TR);
end;
implementation
function TR.dep_008959F8(const S: AnsiString): TObject; begin Result := nil; end;
procedure TQ.dep_00897D88; begin end;
procedure TX.dep_0076A030(A: TR); begin end;
procedure TX.M(A: TR);
begin
  dep_0076A030(A);
  F14.Free;
  F14 := TQ(A.dep_008959F8('setup'));
  if F14 <> nil then F14.dep_00897D88;
end;
end.
