unit GB00741C54;
interface
type
TC005A2184 = class(TObject)
  class procedure dep_005A24B4(W: Word);
end;
TQ = class(TObject)
  procedure dep_0076EABC(var P: Word; B: Byte);
  procedure dep_007704C8;
end;
TX = class(TObject)
  function dep_007406D0: TQ;
  procedure sub_00741C54(A: Integer; var P: Word; B: Byte);
end;
implementation
class procedure TC005A2184.dep_005A24B4(W: Word); begin end;
procedure TQ.dep_0076EABC(var P: Word; B: Byte); begin end;
procedure TQ.dep_007704C8; begin end;
function TX.dep_007406D0: TQ; begin Result := nil; end;
procedure TX.sub_00741C54(A: Integer; var P: Word; B: Byte);
begin
  TC005A2184.dep_005A24B4(P);
  dep_007406D0.dep_0076EABC(P, B);
  dep_007406D0.dep_007704C8;
end;
end.
