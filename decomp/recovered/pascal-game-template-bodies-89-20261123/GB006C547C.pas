unit GB006C547C;
//SYM sub_006C547C
interface
type
TA = class(TObject) procedure dep_0070DA80(A: Integer; var L: Integer; B, C: Integer); end;
function dep_00705944: TA;
function sub_006C547C(A: Integer): Integer; stdcall;
implementation
procedure TA.dep_0070DA80(A: Integer; var L: Integer; B, C: Integer); begin end;
function dep_00705944: TA; begin Result := nil; end;
function sub_006C547C(A: Integer): Integer; stdcall;
var L: Integer;
begin
  dep_00705944.dep_0070DA80(A, L, 1, 1);
  Result := L;
end;
end.
