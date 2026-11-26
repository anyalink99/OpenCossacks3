unit GB006BBEE0;
interface
type
TC = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TObject;
end;
TD = class(TObject)
  Pad0: array[0..$C0-5] of Byte;
  FC0: TC;
end;
TB = class(TObject)
  function dep_007101F0: TD;
end;
TA = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TB;
end;
function dep_00705944: TA;
function sub_006BBEE0: Boolean;
implementation
function TB.dep_007101F0: TD; begin Result := nil; end;
function dep_00705944: TA; begin Result := nil; end;
function sub_006BBEE0: Boolean;
begin
  Result := dep_00705944.F4C.dep_007101F0.FC0.F58 = dep_00705944.F4C.dep_007101F0;
end;
end.
