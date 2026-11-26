unit GB0076A930;
interface
type
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
  procedure dep_00897D88;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TN;
  procedure dep_0076A030(P: TN);
  procedure sub_0076A930(P: TN);
end;
implementation
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
procedure TN.dep_00897D88; begin end;
procedure TX.dep_0076A030(P: TN); begin end;
procedure TX.sub_0076A930(P: TN);
begin
  dep_0076A030(P);
  F14.Free;
  F14 := P.dep_008959F8('setup');
  if F14 <> nil then F14.dep_00897D88;
end;
end.
