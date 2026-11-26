unit GB00741C18;
interface
type
TC = class(TObject)
  class procedure dep_005A2464(W: Word);
end;
TCC = class of TC;
TB = class(TObject)
  procedure dep_007704C8;
end;
TA = class(TObject)
  procedure dep_0076E864(var W: Word; B: Byte);
end;
TX = class(TObject)
  function dep_007406D0: TA;
  procedure sub_00741C18(P: Pointer; var W: Word; B: Byte);
end;
var
  dep_005A2184: TCC;
implementation
class procedure TC.dep_005A2464(W: Word); begin end;
procedure TB.dep_007704C8; begin end;
procedure TA.dep_0076E864(var W: Word; B: Byte); begin end;
function TX.dep_007406D0: TA; begin Result := nil; end;
procedure TX.sub_00741C18(P: Pointer; var W: Word; B: Byte);
begin
  dep_005A2184.dep_005A2464(W);
  dep_007406D0.dep_0076E864(W, B);
  TB(dep_007406D0).dep_007704C8;
end;
end.
