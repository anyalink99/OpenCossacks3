unit GB005A2544;
//SYM TX.sub_005A2544
interface
type
TX = class(TObject)
  function sub_005A2544(B: Word): AnsiString;
end;
var dep_009039CC: array[0..255] of AnsiString;
implementation
function TX.sub_005A2544(B: Word): AnsiString;
begin
  Result := dep_009039CC[B and $FF];
end;
end.
