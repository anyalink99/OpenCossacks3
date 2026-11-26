unit GB00600AC4;
//SYM sub_00600AC4
interface
type
TC = class(TObject) Pad0: array[0..$3C4-5] of Byte; F3C4: Single; end;
TB = class(TObject) function dep_00710280: TC; end;
TA = class(TObject) Pad0: array[0..$4C-5] of Byte; F4C: TB; end;
function dep_00705944: TA;
function sub_00600AC4: Single;
implementation
function TB.dep_00710280: TC; begin Result := nil; end;
function dep_00705944: TA; begin Result := nil; end;
function sub_00600AC4: Single;
begin
  Result := dep_00705944.F4C.dep_00710280.F3C4;
end;
end.
