unit GB0053413Cd;
interface
type
TR = record F0, F4: Integer; end;
PR = ^TR;
TX = class(TObject)
  function dep_0052F5A8: Boolean;
  function dep_00530EBC(const S: AnsiString; R: PR; B: Pointer): Boolean;
  function dep_00530EDC(const S: AnsiString; R: PR; B: Pointer): Boolean;
  function sub_0053413C(A: PR; B: Pointer): Boolean;
end;
function dep_0051F254(A: PR): Boolean;
function dep_0051F270(B: Pointer): Boolean;
implementation
function TX.dep_0052F5A8: Boolean; begin Result := False; end;
function TX.dep_00530EBC(const S: AnsiString; R: PR; B: Pointer): Boolean; begin Result := False; end;
function TX.dep_00530EDC(const S: AnsiString; R: PR; B: Pointer): Boolean; begin Result := False; end;
function dep_0051F254(A: PR): Boolean; begin Result := False; end;
function dep_0051F270(B: Pointer): Boolean; begin Result := False; end;
function TX.sub_0053413C(A: PR; B: Pointer): Boolean;
const SB = '[]';
begin
  Result := False;
  if dep_0052F5A8 and dep_0051F254(A) and dep_0051F270(B) and dep_00530EBC(SB, A, B)
    and dep_00530EDC(SB, A, B) then
    Result := True;
end;
end.
