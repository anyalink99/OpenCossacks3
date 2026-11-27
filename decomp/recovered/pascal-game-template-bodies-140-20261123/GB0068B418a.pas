unit GB0068B418a;
interface
type
TE = class(TObject)
  procedure dep_005DD594;
end;
TD = class(TObject)
  Pad: array[4..$117] of Byte;
  F118: TE;
end;
TC = class(TObject)
  function dep_00739C20(S: Single): TD;
end;
TB = class(TObject)
  Pad: array[4..$5B] of Byte;
  F5C: TC;
end;
TA = class(TObject)
  Pad: array[4..$4B] of Byte;
  F4C: TB;
end;
function dep_00705944: TA;
function sub_0068B418(S: Single): Integer;
implementation
procedure TE.dep_005DD594; begin end;
function TC.dep_00739C20(S: Single): TD; begin Result := nil; end;
function dep_00705944: TA; begin Result := nil; end;
function sub_0068B418(S: Single): Integer;
var V: Integer;
begin
  dep_00705944.F4C.F5C.dep_00739C20(S).F118.dep_005DD594;
  Result := V;
end;
end.
