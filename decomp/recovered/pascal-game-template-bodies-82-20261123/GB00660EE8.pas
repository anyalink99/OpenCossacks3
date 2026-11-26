unit GB00660EE8;
interface
type
TC = class(TObject)
  function dep_007B03C0: Pointer;
end;
TB = class(TObject)
  function dep_007C00F0(A: Integer): TC;
end;
TA = class(TObject)
  Pad: array[0..$30-5] of Byte;
  F30: TB;
end;
TP = class(TObject)
  function dep_0078F90C(A: Integer): TA;
end;
TS = class(TObject)
  function dep_00705DBC: TP;
end;
function dep_00705944: TS;
function sub_00660EE8(A1, A2: Integer): Pointer; stdcall;
implementation
function TC.dep_007B03C0: Pointer; begin Result := nil; end;
function TB.dep_007C00F0(A: Integer): TC; begin Result := nil; end;
function TP.dep_0078F90C(A: Integer): TA; begin Result := nil; end;
function TS.dep_00705DBC: TP; begin Result := nil; end;
function dep_00705944: TS; begin Result := nil; end;
function sub_00660EE8(A1, A2: Integer): Pointer; stdcall;
var T: TA; T2: TC;
begin
  if dep_00705944.dep_00705DBC <> nil then T := dep_00705944.dep_00705DBC.dep_0078F90C(A1)
  else T := nil;
  if T <> nil then T2 := T.F30.dep_007C00F0(A2)
  else T2 := nil;
  if T2 <> nil then Result := T2.dep_007B03C0
  else Result := nil;
end;
end.
