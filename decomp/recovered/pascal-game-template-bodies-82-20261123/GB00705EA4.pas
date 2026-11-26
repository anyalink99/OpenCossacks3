unit GB00705EA4;
interface
type
TC = class(TObject)
  function dep_007C0104(B: Integer): TObject;
end;
TT = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: TC;
end;
TS = class(TObject)
  function dep_0078F90C(A: Integer): TT;
end;
TX = class(TObject)
  function dep_00705DBC: TS;
  function sub_00705EA4(A: Integer; B: Integer): TObject;
end;
implementation
function TC.dep_007C0104(B: Integer): TObject; begin Result := nil; end;
function TS.dep_0078F90C(A: Integer): TT; begin Result := nil; end;
function TX.dep_00705DBC: TS; begin Result := nil; end;
function TX.sub_00705EA4(A: Integer; B: Integer): TObject;
var T: TT;
begin
  if dep_00705DBC <> nil then T := dep_00705DBC.dep_0078F90C(A) else T := nil;
  if T <> nil then Result := T.F30.dep_007C0104(B) else Result := nil;
end;
end.
