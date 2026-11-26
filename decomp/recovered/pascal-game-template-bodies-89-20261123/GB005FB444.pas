unit GB005FB444;
//SYM sub_005FB444
interface
type
TD = class(TObject) Pad0: array[0..$AC-5] of Byte; FAC: Single; end;
TC = class(TObject) Pad0: array[0..$D8-5] of Byte; FD8: TD; end;
TB = class(TObject) function dep_007101F0: TC; end;
TA = class(TObject) Pad0: array[0..$4C-5] of Byte; F4C: TB; end;
function dep_00705944: TA;
function sub_005FB444: Single;
implementation
function TB.dep_007101F0: TC; begin Result := nil; end;
function dep_00705944: TA; begin Result := nil; end;
function sub_005FB444: Single;
begin
  Result := dep_00705944.F4C.dep_007101F0.FD8.FAC;
end;
end.
