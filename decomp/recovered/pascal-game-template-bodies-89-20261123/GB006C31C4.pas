unit GB006C31C4;
//SYM sub_006C31C4
interface
type
TB = class(TObject) function dep_00863FDC(A: Integer): Single; end;
TA = class(TObject) Pad0: array[0..$50-5] of Byte; F50: TB; end;
function dep_00705944: TA;
function sub_006C31C4(A: Integer): Single; stdcall;
implementation
function TB.dep_00863FDC(A: Integer): Single; begin Result := 0; end;
function dep_00705944: TA; begin Result := nil; end;
function sub_006C31C4(A: Integer): Single; stdcall;
begin
  Result := dep_00705944.F50.dep_00863FDC(A);
end;
end.
