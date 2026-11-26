unit GB0081F0B8;
interface
type
TA = record A, B, C, D: Integer; end;
TB = record A, B, C, D, E, F: Integer; end;
TQ = class(TObject)
  function dep_0081F87C: TA;
end;
TX = class(TObject)
  function dep_0081F858: TB;
  function sub_0081F0B8(P: TQ): Boolean;
end;
function dep_004C5608(const A: TB; const B: TA): Byte;
implementation
function TQ.dep_0081F87C: TA; begin end;
function TX.dep_0081F858: TB; begin end;
function dep_004C5608(const A: TB; const B: TA): Byte; begin Result := 0; end;
function TX.sub_0081F0B8(P: TQ): Boolean;
begin
  Result := dep_004C5608(dep_0081F858, P.dep_0081F87C) <> 0;
end;
end.
