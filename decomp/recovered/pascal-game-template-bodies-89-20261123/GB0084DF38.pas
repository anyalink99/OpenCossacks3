//@TS.sub_0084DF38
unit GB0084DF38;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TES = set of TE;
TP = class(TObject)
  F4: Pointer;
end;
TS = class(TObject)
  F4: Integer;
  F8: TP;
  Pad: array[$C..$25] of Byte;
  F26: TES;
  function sub_0084DF38: Boolean;
end;
implementation
function TS.sub_0084DF38: Boolean;
var P: TP;
begin
  P := F8;
  if (P = nil) or (P.F4 = nil) or (F26 = []) then Result := False else Result := True;
end;
end.
