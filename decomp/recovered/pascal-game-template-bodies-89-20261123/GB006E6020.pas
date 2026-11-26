unit GB006E6020;
{$G+}
interface
uses GC006E6020;
type
TD = class(TObject)
  F4: Integer;
  F8: Byte;
end;
TC = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TD;
end;
TA = class(TObject)
  function dep_00705E48: TC;
end;
function dep_00705944: TA;
function sub_006E6020: AnsiString; stdcall;
implementation
function TA.dep_00705E48: TC; begin Result := nil; end;
function dep_00705944: TA; begin Result := nil; end;
function sub_006E6020: AnsiString; stdcall;
begin
  Result := dep_008F792C[dep_00705944.dep_00705E48.F34.F8];
end;
end.
