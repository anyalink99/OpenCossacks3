unit GB00600B78;
//SYM sub_00600B78
interface
type
TC = class(TObject) Pad0: array[0..$3D0-5] of Byte; F3D0: Single; end;
TB = class(TObject) function dep_00710280: TC; end;
TA = class(TObject) Pad0: array[0..$4C-5] of Byte; F4C: TB; end;
function dep_00705944: TA;
function sub_00600B78: Single;
implementation
function TB.dep_00710280: TC; begin Result := nil; end;
function dep_00705944: TA; begin Result := nil; end;
function sub_00600B78: Single;
begin
  Result := dep_00705944.F4C.dep_00710280.F3D0;
end;
end.
