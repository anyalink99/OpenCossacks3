unit GB007712D4;
//SYM sub_007712D4
interface
type
TA = class(TObject) F4: Single; end;
function dep_0077120C(A: Integer): TA;
function sub_007712D4(A: Integer): Single;
implementation
function dep_0077120C(A: Integer): TA; begin Result := nil; end;
function sub_007712D4(A: Integer): Single;
var L: TA;
begin
  L := dep_0077120C(A);
  if L = nil then Result := 0 else Result := L.F4;
end;
end.
